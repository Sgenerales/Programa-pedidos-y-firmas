---
name: "Control de entregas"
description: "Una mesa de control técnica para registrar, verificar y auditar entregas en eventos."
colors:
  ink-deep: "#080d14"
  ink-shell: "#0d141e"
  surface: "#111a26"
  surface-raised: "#162231"
  surface-strong: "#1d2b3d"
  text-primary: "#f2f5f9"
  text-secondary: "#b7c2d0"
  text-muted: "#8997a9"
  text-disabled: "#647286"
  cobalt-technical: "#3b67c5"
  blue-verification: "#8bb1f4"
  white: "#ffffff"
  success: "#46b981"
  warning: "#d99a3e"
  danger: "#e66772"
  info: "#79a7ff"
  paper: "#f7f4ee"
  paper-ink: "#1c1a16"
  paper-line: "#d8d2c6"
typography:
  display:
    fontFamily: "Inter, system-ui, -apple-system, Segoe UI, sans-serif"
    fontSize: "28px"
    fontWeight: 650
    lineHeight: 1.1
    letterSpacing: "-0.02em"
  headline:
    fontFamily: "Inter, system-ui, -apple-system, Segoe UI, sans-serif"
    fontSize: "23px"
    fontWeight: 600
    lineHeight: 1.15
    letterSpacing: "-0.015em"
  title:
    fontFamily: "Inter, system-ui, -apple-system, Segoe UI, sans-serif"
    fontSize: "17px"
    fontWeight: 650
    lineHeight: 1.25
    letterSpacing: "-0.02em"
  body:
    fontFamily: "Inter, system-ui, -apple-system, Segoe UI, sans-serif"
    fontSize: "14px"
    fontWeight: 400
    lineHeight: 1.5
    letterSpacing: "normal"
  label:
    fontFamily: "Inter, system-ui, -apple-system, Segoe UI, sans-serif"
    fontSize: "11px"
    fontWeight: 700
    lineHeight: 1.2
    letterSpacing: "0.1em"
  mono:
    fontFamily: "JetBrains Mono, ui-monospace, SFMono-Regular, Menlo, monospace"
    fontSize: "12px"
    fontWeight: 500
    lineHeight: 1.4
    letterSpacing: "0.02em"
rounded:
  xs: "4px"
  sm: "6px"
  md: "8px"
  lg: "10px"
  xl: "12px"
  pill: "999px"
spacing:
  xs: "4px"
  sm: "8px"
  md: "12px"
  lg: "16px"
  xl: "20px"
  2xl: "24px"
  3xl: "32px"
components:
  button-primary:
    backgroundColor: "{colors.cobalt-technical}"
    textColor: "{colors.white}"
    typography: "{typography.body}"
    rounded: "{rounded.sm}"
    padding: "0 14px"
    height: "44px"
  button-primary-hover:
    backgroundColor: "#4772cf"
    textColor: "{colors.white}"
    rounded: "{rounded.sm}"
    padding: "0 14px"
    height: "44px"
  button-ghost:
    backgroundColor: "transparent"
    textColor: "{colors.text-secondary}"
    typography: "{typography.body}"
    rounded: "{rounded.sm}"
    padding: "0 14px"
    height: "44px"
  button-danger:
    backgroundColor: "transparent"
    textColor: "{colors.danger}"
    typography: "{typography.body}"
    rounded: "{rounded.sm}"
    padding: "0 14px"
    height: "44px"
  input:
    backgroundColor: "#0c131d"
    textColor: "{colors.text-primary}"
    typography: "{typography.body}"
    rounded: "{rounded.sm}"
    padding: "0 12px"
    height: "44px"
  card:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.text-primary}"
    rounded: "{rounded.md}"
    padding: "20px 22px"
  chip:
    backgroundColor: "{colors.surface}"
    textColor: "{colors.text-secondary}"
    typography: "{typography.body}"
    rounded: "{rounded.sm}"
    padding: "0 12px"
    height: "44px"
  navigation-active:
    backgroundColor: "rgba(59, 103, 197, 0.16)"
    textColor: "{colors.text-primary}"
    typography: "{typography.body}"
    rounded: "{rounded.sm}"
    padding: "9px 10px"
    height: "44px"
---

# Design System: Control de entregas

## Overview

**Creative North Star: "La Mesa de Control"**

La interfaz se comporta como una mesa de control operativa: oscura, concentrada y siempre legible, con instrumentos que muestran estado y permiten actuar sin distracciones. Su carácter es técnico, operativo y confiable. La identidad no depende del nombre actual del producto, sino de una relación constante entre tinta azul-negra, capas de grafito azulado, cobalto técnico y superficies de papel reservadas para evidencia.

La administración admite densidad compacta porque el usuario compara, configura e inspecciona. El kiosko abre el ritmo, agranda objetivos táctiles y concentra la atención en búsqueda, identidad y confirmación. La interfaz evita tanto la austeridad inerte como la elevación indiscriminada: organiza con capas, líneas y jerarquía antes de recurrir a sombras.

No debe parecer una demostración genérica generada por IA. Se rechazan el exceso de tarjetas y píldoras, los títulos desproporcionados, el espacio vacío teatral, los gradientes decorativos, el morado como identidad dominante, el copy de relleno, los emojis y cualquier ornamento que parezca barato o no ayude a operar.

**Key Characteristics:**

- Oscuridad técnica con contraste frío y acento cobalto medido.
- Administración compacta; kiosko espacioso y táctil.
- Jerarquía basada en estructura, no en decoración.
- Papel claro reservado para firma, acta y evidencia documental.
- Movimiento breve que confirma estado, foco o causalidad.
- Arquitectura de acciones explícita y consistente.

## Colors

La paleta es una familia de azules negros y grafitos fríos, interrumpida por un cobalto técnico para acciones y un azul de verificación para énfasis secundario; los colores funcionales comunican estado y no decoran.

### Primary

- **Cobalto técnico:** identifica la acción primaria, el foco, el estado activo y la selección actual. Debe conservar rareza suficiente para seguir indicando “actuá aquí”.
- **Azul de verificación:** acompaña texto o trazos de énfasis asociados con selección, validación y lectura; no sustituye al color primario en grandes superficies.

### Secondary

- **Verde de entrega:** confirma operaciones completadas y cobertura alcanzada.
- **Ámbar de atención:** indica espera, advertencia o sincronización pendiente.
- **Rojo de anulación:** se reserva para error, riesgo y acciones destructivas.
- **Azul informativo:** explica estados neutrales de sistema sin competir con la acción primaria.

Los colores propios de cada servicio pueden ampliar esta paleta —incluido el morado— en íconos, celdas y marcadores pequeños. No deben convertirse en el color dominante de una pantalla ni en la identidad de superficies grandes.

### Neutral

- **Tinta profunda:** fondo raíz y entorno de máximo contraste.
- **Tinta de estructura:** lienzo principal de la aplicación y del kiosko.
- **Grafito de superficie:** base de controles, tarjetas justificadas y filas operativas.
- **Grafito elevado:** encabezados, paneles internos y estados de interacción.
- **Grafito fuerte:** selección tonal, avatares y controles presionados.
- **Texto principal:** información necesaria para actuar o verificar.
- **Texto secundario:** metadatos útiles que todavía forman parte de la lectura normal.
- **Texto atenuado:** ayuda, subtítulos y contexto no prioritario.
- **Texto deshabilitado:** contenido fuera de disponibilidad o de mínima prioridad.
- **Papel de evidencia:** firma, vista previa y acta imprimible; invierte el sistema a tinta oscura sobre papel cálido.

### Named Rules

**The Instrument, Not Atmosphere Rule.** El color debe identificar acción, servicio o estado; nunca se agrega solo para “dar vida” a una pantalla.

**The No Purple Identity Rule.** El morado puede distinguir un servicio pequeño, pero nunca domina el shell, un fondo, un encabezado ni una acción primaria.

**The Functional Gradient Rule.** Los gradientes sutiles son válidos cuando producen profundidad material o legibilidad —por ejemplo, papel, login o alerta crítica—; se prohíben los gradientes coloridos usados como decoración.

## Typography

**Display Font:** Inter (con `system-ui`, `Segoe UI` y sans-serif como respaldo)  
**Body Font:** Inter (con `system-ui`, `Segoe UI` y sans-serif como respaldo)  
**Label/Mono Font:** JetBrains Mono para horas, sellos y referencias técnicas

**Character:** La familia única mantiene continuidad y velocidad de lectura; el sistema crea jerarquía con peso, tamaño, espaciado y numerales tabulares. La monoespaciada aparece únicamente donde la alineación o la naturaleza probatoria del dato la justifican.

### Hierarchy

- **Display** (650, 28px, 1.1): confirmaciones, métricas dominantes y nombres en momentos de cierre; nunca se usa como título ornamental de página.
- **Headline** (600, 23px, 1.15): acceso, identidad destacada y encabezados documentales principales.
- **Title** (650, 17px, 1.25): barra superior, secciones, modales y nombres de filas importantes.
- **Body** (400, 14px, 1.5): controles, formularios y explicación operativa; las descripciones suelen limitarse a unas 46–62 letras por línea visual.
- **Label** (700, 11px, 0.1em, mayúsculas): métricas, estados cortos y encabezados de tabla.
- **Mono** (500, 12px, 1.4): horas, sellos, proyecto y códigos; usa numerales tabulares cuando se comparan cantidades.

### Named Rules

**The Operational Scale Rule.** Ningún título crece para llenar espacio: su tamaño responde a una decisión, identidad o cifra que el usuario debe reconocer.

**The Evidence Type Rule.** Horas, sellos y códigos usan monoespaciada; nombres, instrucciones y navegación permanecen en Inter.

## Layout

El shell principal utiliza un rail lateral fijo y una barra superior estable. En escritorio, el rail mide 244px y la barra 72px; el contenido se limita normalmente a 1180px, con una variante amplia de 1500px para matrices y reportes. Las páginas usan 30–32px de margen exterior y secciones separadas por 32px, mientras controles y grupos internos se organizan sobre pasos recurrentes de 4, 8, 12, 16, 20, 24 y 32px.

La densidad cambia por tarea. Las vistas de administración concentran tablas, matrices y formularios sin perder objetivos táctiles de 44px. El kiosko elimina el shell lateral, limita la lista operativa y la búsqueda a 860px, eleva la búsqueda a 66px y usa filas de al menos 74px. La firma dispone de una superficie amplia y aislada del resto de los controles.

A 1024px o menos, el rail se contrae a íconos y la página reduce márgenes; a 820px, las grillas pasan a una columna y se ocultan metadatos secundarios del kiosko; a 560px se compactan shell, cabeceras y modales. La versión impresa elimina navegación, fondos oscuros, sombras y controles para convertir el acta en un documento A4.

**The Task Density Rule.** Compactá donde el usuario compara o configura; abrí el espacio donde busca, firma o confirma.

**The 44px Floor Rule.** Toda acción táctil habitual conserva al menos 44px de altura o ancho efectivo.

## Elevation & Depth

La profundidad es híbrida. El estado normal se estructura con capas tonales y bordes fríos de baja opacidad; las tarjetas comunes permanecen planas. La elevación marcada aparece solo cuando comunica una capa temporal, una decisión bloqueante o un objeto material: modales, toasts, login y papel de firma. Esto permite una interfaz elevada cuando hace falta sin fragmentar toda la pantalla en paneles flotantes.

### Shadow Vocabulary

- **Contacto mínimo** (`0 1px 2px rgba(0, 0, 0, 0.22)`): selección interna de controles segmentados.
- **Elevación operativa** (`0 10px 28px rgba(0, 0, 0, 0.34)`): avisos flotantes y papel de firma.
- **Capa modal** (`0 24px 64px rgba(0, 0, 0, 0.52)`): modales y acceso; la sombra sustituye al borde y siempre está acompañada de overlay o separación funcional.

### Named Rules

**The Earned Elevation Rule.** Una sombra debe explicar qué está por encima y por qué; nunca se usa para hacer que una tarjeta común parezca más importante.

## Shapes

La geometría usa rectángulos compactos con esquinas suavemente redondeadas. Los radios de 4–8px dominan controles, filas y tarjetas; 10–12px se reservan para contenedores grandes y modales. Los círculos aparecen solo donde la semántica ya es circular —estado, progreso, sello o interruptor—. Las píldoras completas se limitan a estados breves y contadores, no a navegación general ni a cada etiqueta.

Los bordes finos y fríos delimitan superficies; los bordes discontinuos representan espacios todavía no configurados, como turnos inactivos o zonas de importación. La superficie de papel rompe deliberadamente la geometría oscura para señalar evidencia y firma.

**The Few Pills Rule.** Usá una píldora solo para un estado compacto o valor breve; no conviertas botones, filtros, navegación y tarjetas en la misma silueta.

## Components

### Buttons

- **Shape:** rectángulo táctil compacto con radio de 6px y altura base de 44px.
- **Primary:** cobalto técnico, texto blanco, peso 600 y padding horizontal de 14px; las variantes grandes aumentan altura y padding, no ornamentación.
- **Hover / Focus / Press:** cambio tonal directo en 180ms, foco visible de 2px y descenso táctil de 1px al presionar; sin rebotes ni movimiento ornamental.
- **Secondary / Ghost:** borde frío y texto secundario; gana contraste al pasar el puntero.
- **Quiet:** texto atenuado sobre fondo transparente; solo recibe superficie tonal en hover.
- **Success:** confirma la entrega con verde funcional, especialmente en el flujo de firma.
- **Danger:** rojo y borde rojo tenue; nunca adopta el color primario ni se coloca como acción por defecto.

**The Action Architecture Rule.** Cada región de decisión tiene una acción primaria; las secundarias son contorneadas o silenciosas, y el rojo queda reservado para acciones destructivas.

### Chips

- **Style:** rectángulos de 44px de alto con radio de 6px, superficie grafito, borde frío y texto secundario.
- **State:** la selección usa un baño cobalto tenue y borde de verificación. Las insignias de solo lectura pueden ser más pequeñas; la píldora completa queda reservada al estado de sincronización.

### Cards / Containers

- **Corner Style:** 8px como base; 12px para modales y acceso.
- **Background:** grafito de superficie sobre tinta de estructura.
- **Shadow Strategy:** planas por defecto; la elevación sigue la regla de profundidad ganada.
- **Border:** línea fría de baja opacidad para separar sin crear cajas pesadas.
- **Internal Padding:** 20–22px en tarjetas de contenido; encabezado, cuerpo y pie pueden dividirse con líneas internas.

No todo bloque debe ser una tarjeta. Si el orden, el espaciado o una línea de sección bastan, no se agrega otro contenedor.

### Inputs / Fields

- **Style:** fondo más oscuro que la tarjeta, borde medio, radio de 6px y altura de 44px.
- **Focus:** borde azul de verificación y halo cobalto contenido; no cambia el tamaño del control.
- **Date / Time / Select:** cifras tabulares, indicador nativo visible y cursor explícito; los menús conservan una flecha propia que gana contraste con el foco.
- **Error / Disabled:** borde y halo rojo acompañan al error textual; los controles no disponibles reducen contraste y muestran cursor bloqueado.
- **Labels:** 12px y peso 600; ganan contraste cuando el campo contiene foco. La ayuda baja a 11.5px y nunca compite con el valor.
- **Selection controls:** interruptores, casillas, colores, íconos y tarjetas elegibles mantienen un objetivo efectivo de 44px y exponen su estado seleccionado.
- **File drop:** toda la superficie permite clic, teclado y arrastre; el borde discontinuo responde a hover, foco y archivo suspendido.

### Navigation

El rail usa filas de 44px, ícono más etiqueta y un indicador vertical cobalto para la vista activa. El estado activo combina fondo cobalto tenue, texto principal e ícono cobalto; el hover solo aclara la superficie. En tablet el rail conserva íconos y objetivos táctiles, pero oculta etiquetas y metadatos antes de comprimirlos hasta volverlos ilegibles.

### Person Row

La fila de persona es el componente operativo central. Presenta identidad primero, metadatos después, recorrido del día y acción al extremo derecho. La fila completada se tiñe de verde; la bloqueada pierde énfasis; la accionable responde con borde de verificación. Su altura mínima de 74px y el nombre a 17px priorizan la lectura a distancia en tablet.

### Signature Surface

La firma utiliza papel cálido, línea base, tinta oscura y una sombra que la separa físicamente del shell. La textura tonal puede usar gradiente porque simula material y mejora la comprensión de “firmar aquí”. El trazo, la identidad y la acción de confirmar deben dominar; notas y texto legal permanecen secundarios.

### Modals and Feedback

Los modales se centran sobre overlay oscuro con desenfoque, se separan mediante sombra sin sumar un borde redundante, dividen cabecera, cuerpo y pie y mantienen las acciones alineadas al final. Los toasts aparecen en la esquina inferior derecha y los avisos en flujo usan colores funcionales. La confirmación de entrega puede ser más expresiva que el resto mediante un sello y una animación breve, porque cierra una acción crítica.

## Do's and Don'ts

### Do:

- **Do** organizá primero con alineación, espacio, contraste tonal y líneas; agregá un contenedor solo si establece una región funcional real.
- **Do** mantené una acción primaria por región de decisión y un objetivo táctil mínimo de 44px.
- **Do** reservá cobalto, verde, ámbar y rojo para acción o estado reconocible.
- **Do** usá más aire en búsqueda, firma y confirmación que en configuración y reportes.
- **Do** permití gradientes tonales discretos cuando mejoran materialidad, legibilidad o jerarquía funcional.
- **Do** mantené las animaciones breves, causales y compatibles con `prefers-reduced-motion`.
- **Do** escribí en español directo, concreto y operativo; cada línea debe ayudar a decidir, actuar o verificar.

### Don't:

- **Don't** conviertas cada bloque, métrica, filtro o explicación en una tarjeta o píldora.
- **Don't** uses títulos enormes, espacio vacío teatral o composición de landing page dentro de una herramienta operativa.
- **Don't** uses gradientes coloridos, brillos, glassmorphism o morado dominante como identidad.
- **Don't** agregues copy genérico, explicaciones redundantes, slogans, testimonios o contenido de relleno.
- **Don't** uses emojis, ilustraciones decorativas o adornos que no comuniquen función, estado o evidencia.
- **Don't** repitas componentes idénticos sin jerarquía ni mezcles varias acciones primarias en la misma región.
- **Don't** uses sombras, bordes gruesos o animaciones para encarecer superficialmente un componente; el resultado debe sentirse preciso, no barato.
- **Don't** reemplaces los íconos lineales existentes por emojis, íconos de estilos mezclados o símbolos con peso visual inconsistente.
