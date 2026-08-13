-- Un evento cerrado es un documento, no un formulario.
--
-- Hasta acá el cierre era una convención de la interfaz: la aplicación se
-- negaba a registrar entregas nuevas, pero el padrón, los servicios, los
-- turnos y las jornadas seguían siendo editables, y la base no objetaba
-- nada. Un acta firmada cuyo padrón puede cambiar después no prueba nada.
--
-- Acá el candado pasa a Postgres, que es el único lugar donde no se puede
-- esquivar: ni desde otra pestaña, ni desde una tablet con la app vieja,
-- ni desde el editor SQL del panel.

-- ── Estado del evento ──────────────────────────────────────────────
-- `exists` y no `estado = 'cerrado'` a propósito: durante el borrado en
-- cascada de un evento la fila padre ya no está cuando caen las hijas, y
-- ahí el candado tiene que dejar pasar. Archivar un evento cerrado sigue
-- siendo posible; lo que no se puede es editarlo.
create or replace function public.acta_evento_bloqueado(p_event_id text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1
    from public.acta_events
    where id = p_event_id
      and estado = 'cerrado'
  )
$$;

revoke all on function public.acta_evento_bloqueado(text) from public, anon;
grant execute on function public.acta_evento_bloqueado(text) to authenticated;

-- ── Candado sobre el contenido del evento ──────────────────────────
create or replace function public.acta_bloquear_si_cerrado()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_event_id text;
begin
  v_event_id := case tg_op when 'DELETE' then old.event_id else new.event_id end;

  if public.acta_evento_bloqueado(v_event_id) then
    raise exception
      'El evento está cerrado: su acta ya no admite cambios. Reabrilo si necesitás editarlo.'
      using errcode = '42501';
  end if;

  -- Mover una fila desde un evento cerrado hacia uno abierto también es
  -- editar el cerrado. El candado vale para el origen y para el destino.
  if tg_op = 'UPDATE'
     and new.event_id is distinct from old.event_id
     and public.acta_evento_bloqueado(old.event_id) then
    raise exception
      'El evento de origen está cerrado: sus registros no pueden moverse.'
      using errcode = '42501';
  end if;

  if tg_op = 'DELETE' then
    return old;
  end if;
  return new;
end
$$;

revoke all on function public.acta_bloquear_si_cerrado() from public, anon, authenticated;

-- El prefijo `aa_` no es decorativo, igual que el `zz_` de
-- acta_touch_delivery: los BEFORE se disparan en orden alfabético y el
-- candado tiene que ser el primero en hablar. Si corriera después de
-- acta_deliveries_protect_update, el mensaje de error que ve el operador
-- sería el equivocado.
do $$
declare
  t text;
begin
  foreach t in array array[
    'acta_days',
    'acta_services',
    'acta_slots',
    'acta_people',
    'acta_deliveries'
  ] loop
    execute format('drop trigger if exists aa_%I_bloqueo_cerrado on public.%I', t, t);
    execute format(
      'create trigger aa_%I_bloqueo_cerrado
         before insert or update or delete on public.%I
         for each row execute function public.acta_bloquear_si_cerrado()',
      t, t
    );
  end loop;
end $$;

-- ── Candado sobre la cabecera del evento ───────────────────────────
-- Estando cerrado, lo único que se admite es reabrirlo, y solo un
-- administrador. Sin esto, cualquier operador podría renombrar el evento
-- o correrle las fechas a un acta ya firmada.
create or replace function public.acta_bloquear_evento_cerrado()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  -- Archivar el evento completo sigue siendo potestad del administrador,
  -- gobernada por su política de RLS. El candado cuida el contenido, no
  -- impide dar de baja.
  if tg_op = 'DELETE' then
    return old;
  end if;

  if old.estado is distinct from 'cerrado' then
    return new;
  end if;

  -- Un upsert idéntico —los que manda la sincronización— no es un cambio.
  if new is not distinct from old then
    return new;
  end if;

  if new.estado = 'cerrado' then
    raise exception
      'El evento está cerrado: solo puede reabrirse, no editarse.'
      using errcode = '42501';
  end if;

  if not public.acta_is_admin() then
    raise exception
      'Solo una cuenta administradora puede reabrir un evento cerrado.'
      using errcode = '42501';
  end if;

  return new;
end
$$;

revoke all on function public.acta_bloquear_evento_cerrado() from public, anon, authenticated;

-- Antes que acta_events_prevent_resurrection por el mismo motivo de orden.
drop trigger if exists aa_acta_events_bloqueo_cerrado on public.acta_events;
create trigger aa_acta_events_bloqueo_cerrado
before update or delete on public.acta_events
for each row execute function public.acta_bloquear_evento_cerrado();

-- ── La anulación también queda alcanzada ───────────────────────────
-- Anular es cambiar el acta. En un evento cerrado deja de ser posible:
-- primero se reabre, se corrige y se vuelve a cerrar, y esa secuencia
-- queda registrada en `actualizado_en`.
create or replace function public.acta_anular_entrega(
  p_delivery_id text,
  p_motivo text
)
returns table (
  fecha timestamptz,
  responsable text
)
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_fecha timestamptz;
  v_responsable text;
  v_event_id text;
begin
  if not public.acta_is_admin() then
    raise exception 'Solo una cuenta administradora puede anular una firma.'
      using errcode = '42501';
  end if;

  if length(trim(coalesce(p_motivo, ''))) < 3 then
    raise exception 'El motivo de la anulación debe tener al menos 3 caracteres.'
      using errcode = '22023';
  end if;

  select d.event_id into v_event_id
  from public.acta_deliveries d
  where d.id = p_delivery_id;

  if v_event_id is not null and public.acta_evento_bloqueado(v_event_id) then
    raise exception
      'El evento está cerrado: reabrilo para poder anular una firma.'
      using errcode = '42501';
  end if;

  select coalesce(nullif(trim(m.nombre), ''), nullif(trim(m.email), ''), 'Administrador')
  into v_responsable
  from public.acta_members m
  where m.user_id = auth.uid()
    and m.activo
    and m.role = 'admin';

  if v_responsable is null then
    raise exception 'La cuenta administradora no está activa.'
      using errcode = '42501';
  end if;

  update public.acta_deliveries d
  set
    estado = 'anulado',
    anulado_en = now(),
    anulado_por = v_responsable,
    motivo_anulacion = trim(p_motivo)
  where d.id = p_delivery_id
    and d.estado = 'entregado'
  returning d.anulado_en into v_fecha;

  if v_fecha is null then
    raise exception 'La entrega no existe o ya fue anulada.'
      using errcode = 'P0002';
  end if;

  return query select v_fecha, v_responsable;
end
$$;

revoke all on function public.acta_anular_entrega(text, text) from public, anon;
grant execute on function public.acta_anular_entrega(text, text) to authenticated;
