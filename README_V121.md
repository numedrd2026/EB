# V0.17 · NUMED DERM (evento "Todo va a estar bien")
- Look NUMED DERM: azul marino y champagne, logo NUMED DERM en bienvenida, encabezado, revelación, resultado, acceso, PDF, photo booth y muro.
- WhatsApp del evento: +1 (829) 752-5479 (NUMED DERM).
- Piel + nutrición: la pregunta 8 ahora pregunta agua, bebidas con azúcar, protector solar y cuidado diario de la piel; "comer por emoción" pasó a la pregunta de estrés. No cambian el cálculo.
- Plan con consejos de piel (protector solar, rutina) junto a los de alimentación; datos curiosos de piel y nutrición.
- Vitrina, celular y PDF invitan a una cita en NUMED DERM.

# V0.16 · "Todo va a estar bien" más presente
- Bienvenida: el titular ahora es "Descubre tu Edad Biológica. **Todo va a estar bien.**"
- Revelación: empieza con "Respira. Todo va a estar bien." y termina con "Todo va a estar bien."
- Resultado del participante: kicker "TODO VA A ESTAR BIEN" y mensaje "cada número es un punto de partida".
- Plan: el titular es "<Nombre>, todo va a estar bien."
- Photo booth "Mi edad": cuando la edad biológica sale mayor, el sello dice "Todo va a estar bien" (antes no salía sello).
- Celular y PDF (encabezado, pie y "Tu próximo paso") con el lema.

# NUMED Experience 360° — V0.15 · "Todo va a estar bien" (Casa de Teatro, 10 y 11 de diciembre)

## Novedades V0.15
- **Tema del evento:** bienvenida, encabezado, datos curiosos (ahora de nutrición), pantalla de revelación y textos del resultado con el lema "Todo va a estar bien". Si la edad biológica sale mayor, el mensaje es positivo y dice por dónde empezar.
- **WhatsApp del evento:** +1 (809) 481-1132 (línea 18 de `index.html`). Los mensajes listos mencionan el evento.
- **3 preguntas de alimentación** dentro de la pregunta 8 (aparecen con cualquier respuesta): vasos de agua, bebidas con azúcar y comer por emoción. **No cambian el cálculo de la edad biológica**; se guardan como detalle (`agua_dia`, `bebidas_azucar`, `comer_emocional`) y personalizan el plan (consejos, fortalezas y "primer paso").
- **Vitrina de nutrición** en lugar de NUMED CARE: pantalla, celular y PDF invitan a agendar la consulta de nutrición por WhatsApp. Los textos se editan en un solo lugar: la constante `NUMED_CARE` en `index.html`.
- **Photo booth:** el marco "Cuídate y Vive" ahora dice "Todo va a estar bien".
- **Muro "Todo va a estar bien":**
  - En el plan aparece "¿Cuál es tu pequeño cambio?": la persona elige una sugerencia (según sus respuestas) o lo escribe, y toca **Enviar al muro**.
  - Pantalla grande: abrir **`index.html?muro=1`** en una segunda ventana del mismo navegador (TV conectada como segunda pantalla) y ponerla en pantalla completa (F11). Cada compromiso nuevo aparece en grande unos segundos y luego queda como luz; los más viejos quedan como estrellitas.
  - Moderación: doble clic sobre una luz la oculta en esa pantalla.
  - En la bienvenida de la estación también flotan los compromisos recientes.
  - **Opcional, para usar otra computadora como pantalla grande:** ejecuta `muro_todo_va_a_estar_bien.sql` en Supabase → SQL Editor. El muro muestra los compromisos del día; para otro rango usa `index.html?muro=1&desde=2026-12-10`.

# NUMED Experience 360° — V0.14

## Novedades V0.14
- **NUMED CARE** (con los mismos colores de la app): nueva vitrina de bienestar empresarial al final del plan personalizado (pantalla), una tarjeta en la página del celular y un bloque en el PDF. Cada una lleva un WhatsApp con el mensaje "quiero llevar NUMED CARE a mi empresa".
- Los textos de NUMED CARE se editan en un solo lugar: la constante `NUMED_CARE` en `index.html`.
- **Rendimiento en pantalla**: la cuadrícula de la bienvenida y el fondo ahora se animan con la GPU, se quitaron los desenfoques animados, las partículas van a 30 fps y resolución 1x, y el borde de "Si solo eliges una cosa" quedó fijo. Si el equipo sigue lento, la app pasa sola a **modo ligero**; también se puede forzar abriendo `index.html?lite=1`.
- **Photo booth**: los 3 marcos se pulieron con los mismos conceptos y colores: el texto va sobre la foto con un degradado suave (sin tarjetas grandes), bordes finos con esquinas lima, y el marco tipo polaroid tiene más foto y un pie más delgado.
- **Marco "Mi edad"**: nuevo diseño de tarjeta blanca NUMED (logo arriba, foto con esquinas redondeadas, tarjeta con edad cronológica y biológica, y el sello "X años más joven" o "Edad en equilibrio", que no aparece si la edad biológica es mayor).
- **Marco "Edad Biológica"**: nueva tarjeta tipo polaroid (foto a todo el ancho con arcos blancos en dos esquinas, esquina y curvas lima, y pie con logo NUMED, "Cuídate y Vive" y la fecha).
- **Marco "¿Ya sabes tu edad biológica?"**: reemplaza al de "¿Y tú ya te la tomaste?"; usa la misma tarjeta blanca que "Mi edad" (comparten la función `cardBase`).
- **WhatsApp de la jornada configurado:** 809-893-2009 (línea 10 de `index.html`).
- **Fotos del photo booth guardadas por paciente:**
  - Cada foto queda ligada al paciente y a su evaluación: las de la estación siempre, y las del celular también (si marca el permiso, además va a la carpeta de Instagram).
  - Para verlas: en el historial, botón **📸 Fotos del photo booth** (fotos recientes y buscador por nombre) o botón **📸 Ver** en la fila de cada paciente. Cada foto se puede ampliar y descargar.
  - El texto del permiso ahora avisa que NUMED guarda una copia en el expediente.

## ⚠️ Paso obligatorio en Supabase (una sola vez)
Abre Supabase → **SQL Editor**, pega el archivo **`photobooth_paciente.sql`** y pulsa **Run**. Sin este paso, las fotos se siguen guardando pero no quedan ligadas al paciente y la galería mostrará un aviso. Se puede ejecutar más de una vez sin problema.
Las fotos tomadas antes de este cambio aparecen en **Recientes** como "Sin paciente asignado".

# Historial V0.13

## Qué cambió
- Se sustituyeron los largos textos de revisión técnica por textos breves y más claros.
- **En sesión de administrador**, tras guardar con éxito una evaluación, el resultado principal puede mostrar la estimación aritmética **experimental** (si la edad, referencias y diez respuestas son compatibles con el motor). Se muestra junto con la indicación visible de que el modelo no tiene validación clínica.
- La pantalla destinada a participantes sigue mostrando únicamente indicadores. Nunca comparte la cifra experimental mediante QR, PDF, CSV ni Supabase.
- Si falta una referencia o una respuesta válida, no se inventa un número; aparece el motivo en el panel de revisión médica.

## Importante
La fórmula NUMED (edad cronológica + puntuación) NO está científicamente validada como reloj biológico. Mostrarla en pantalla es únicamente una prueba de investigación para personal autorizado; su cifra **no debe usarse como resultado clínico**. `biological_age_years` permanece NULL. No compartir resultados experimentales con participantes del evento.

## Instalación
1. Descomprimir el ZIP completo.
2. Copiar la configuración existente como `supabase-config.js` según el archivo de ejemplo; no poner claves secretas/service_role en cliente.
3. Servir la carpeta por HTTPS o servidor local. Iniciar sesión con usuario `admin` de NUMED.
4. Para probar el número: completar datos de investigación compatibles (edades 20–64 con rangos disponibles), responder los diez campos, guardar la evaluación, revisar el panel principal y el panel de revisión médica.
5. Si las mediciones son ficticias, que el entorno de Supabase sea de pruebas; no ensuciar historiales clínicos con datos inventados.

## Pruebas
Se verificó sintaxis de JavaScript y pruebas del motor y de UI de investigación. **No** se ejecutaron pruebas E2E conectadas a Supabase ni se validó el modelo clínicamente.
