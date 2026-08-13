# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

El usuario principal es el operador que entrega alimentos, credenciales, kits u otros materiales en un evento desde una tablet. Trabaja cara a cara con cada receptor, a menudo en entornos concurridos y con conectividad inestable, y necesita registrar cada entrega con rapidez y sin ambigüedad.

Los administradores configuran eventos, servicios, jornadas, turnos y padrones; además pueden anular registros de forma controlada. Los auditores consultan reportes y actas sin modificar la operación.

## Product Purpose

El producto permite controlar entregas persona por persona y turno por turno, con evidencia auditable de quién recibió qué, cuándo, de qué operador y, cuando corresponde, con qué firma. Su éxito consiste en que la operación en piso sea rápida y confiable, que no haya entregas duplicadas y que después sea posible rendir cuentas con registros íntegros.

## Positioning

Combina una operación de kiosko priorizada para tablet con persistencia local inmediata, prevención de duplicados y sincronización diferida. Cada entrega conserva una instantánea de identidad, hora, operador, dispositivo, estado y sello verificable; puede incluir firma vectorial. El modelo configurable `Evento → Días × Servicios = Turnos` permite adaptar la misma herramienta a distintos tipos de entrega sin perder trazabilidad.

## Operating Context

- Eventos de uno o varios días en salones, hoteles u otros espacios donde varias personas reciben alimentos, credenciales, kits, transporte o materiales.
- El operador selecciona un turno, busca a una persona por nombre o documento, verifica su habilitación y registra la entrega mediante firma o confirmación por toque.
- El padrón se importa desde archivos Excel o CSV y puede segmentarse por grupos y jornadas.
- La conectividad puede ser débil, intermitente o estar ausente durante la operación; la tablet debe seguir funcionando y sincronizar al recuperar conexión.
- Los administradores revisan cobertura, pendientes y flujo por persona, generan actas con firmas y exportan reportes o respaldos.
- Puede haber varios puestos operando a la vez sobre el mismo evento, por lo que el sistema debe resolver intentos de doble registro sin sobrescribir la primera entrega válida.

## Capabilities and Constraints

- Interfaz web en español, con uso prioritario en tablet y adaptación a otras pantallas.
- Configuración de eventos, días, servicios, turnos, horarios y grupos habilitados.
- Importación de padrones desde `.xlsx` y `.csv`, con previsualización y detección de duplicados o filas inválidas antes de guardar.
- Búsqueda local tolerante a acentos, mayúsculas y orden de palabras.
- Captura de firma en pantalla o confirmación sin firma según el servicio.
- Persistencia local inmediata mediante IndexedDB y sincronización con Supabase cuando hay conexión.
- Prevención de doble entrega mediante unicidad por persona y turno, tanto localmente como en la base compartida.
- Las entregas no se eliminan: una corrección se realiza mediante anulación autorizada, con motivo y trazabilidad, conservando el registro original.
- Los datos probatorios de una entrega son inmutables frente a cambios posteriores del padrón.
- La aplicación debe minimizar de forma continua el almacenamiento y el egress de Supabase. Debe evitar consultas innecesarias, sincronizar dentro de ventanas operativas, pausar actividad remota fuera de contexto y usar representaciones compactas sin sacrificar evidencia ni recuperación.
- Un fallo de red o guardado no debe hacer perder el trazo ni obligar al receptor a firmar nuevamente.
- Puede operar en modo exclusivamente local si Supabase no está configurado, aunque sin respaldo compartido.
- La autenticación en la instalación conectada usa Supabase Auth y roles `admin`, `operator` y `auditor`, protegidos por RLS. Las credenciales privilegiadas nunca pertenecen al cliente.

## Brand Commitments

- El idioma del producto es español y la voz actual usa voseo claro, directo y operativo.
- `ACTA · Control de entregas` es el nombre de trabajo actual, pero no es una marca fija y puede cambiar en el futuro.
- La interfaz debe favorecer comprensión inmediata, confianza y precisión en un contexto de operación en piso.

## Evidence on Hand

- El repositorio contiene una aplicación funcional con flujos de inicio de sesión, eventos, configuración, padrón, kiosko, reportes y ajustes.
- `README.md` documenta el modelo operativo, el flujo completo, las reglas offline, la prevención de duplicados y la estrategia de sincronización.
- `src/types.ts` define el modelo de dominio y los campos probatorios de eventos, personas, turnos, entregas y firmas.
- `src/lib/actividad.ts` y sus pruebas cubren las ventanas de actividad diseñadas para reducir consultas y transferencia.
- `src/lib/exportar.ts` genera reportes Excel, actas y respaldos con datos reales.
- `supabase/schema.sql` y `supabase/migrations/` contienen el esquema y las políticas de la base compartida.
- No se han confirmado testimonios, clientes públicos, métricas comerciales ni certificaciones; futuras superficies no deben inventarlos.

## Product Principles

1. **La operación nunca espera a la red.** La entrega se registra localmente primero y se sincroniza de forma segura después.
2. **Cada registro debe poder rendir cuentas.** Identidad, momento, operador, estado y evidencia se conservan de forma verificable.
3. **La primera entrega válida prevalece.** Los conflictos y duplicados se explican; nunca se sobreescribe evidencia silenciosamente.
4. **Corregir no significa borrar.** Las anulaciones son explícitas, autorizadas y trazables.
5. **Cada byte remoto debe justificar su costo.** El almacenamiento, las consultas y el egress de Supabase se minimizan sin debilitar la integridad ni la disponibilidad operativa.
