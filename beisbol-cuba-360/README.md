# BÉISBOL CUBA 360°

Videojuego Android de béisbol con jugabilidad clásica, inspirado en la Serie Nacional cubana y la selección nacional.

## Estado actual del repositorio

El videojuego está aislado en esta carpeta; la app Flutter Deporte Total 360° de la raíz no se modifica.

Incluye:
- Proyecto Godot 4.4 con renderizador Compatibility.
- Catálogo de 16 equipos de la 65.ª Serie Nacional 2026-2027.
- Estadios principales y ficha histórica preliminar de capacidad/dimensiones.
- Nóminas iniciales publicadas para los 16 equipos, con incidencias de verificación señaladas.
- Convocatoria histórica de 24 jugadores de Cuba para Santo Domingo 2026.
- Pantalla inicial para escoger Serie Nacional o selección Cuba y equipo local/visitante.
- Motor de reglas aislado para bolas, strikes, fouls, walks, golpes, hits, outs, bases, entradas extras y walk-off; incluye pruebas automatizadas.
- Prototipo 3D básico con campo provisional, jugadores temporales, pelota, marcador y botones de LANZAR/BATEAR.
- Documentación del modelo de jugabilidad clásica y hoja de ruta.

## Abrir el proyecto

1. Instala Godot 4.x (la base se configuró para Godot 4.4).
2. Abre el gestor de proyectos y selecciona la carpeta `beisbol-cuba-360`.
3. Ejecuta el proyecto. La entrada actual es la pantalla de selección de competencia y equipos.

## Diseño de jugabilidad

La especificación de controles clásicos está en `docs/CLASSIC_GAMEPLAY.md`: bateo manual por tiempo y dirección, selección y apuntado de lanzamientos, fildeo manual, tiros a bases, corrido, alineaciones, bullpen, sustituciones y cámaras.

## Datos y fuentes

- `data/serie_nacional_2026_27.json`: equipos, grupos, fuentes de nómina, jugadores y paletas de uniforme conceptuales.
- `data/stadium_reference_2017.json`: medidas y capacidades históricas preliminares.
- `docs/RESEARCH_SOURCES.md`: fuentes, fechas de corte, límites y notas de derechos.

Los datos no son un feed oficial en tiempo real. Nóminas y uniformes deben actualizarse por temporada. Las camisetas y escudos se crearán de manera original o con autorización.

## Limitaciones actuales

El flujo de GitHub Actions importa el proyecto, ejecuta pruebas de reglas y arranca la escena en modo headless cuando se activa. No se ha confirmado una ejecución de CI para esta revisión.\n\nNo es todavía un juego completo ni un APK instalable. El estadio y los jugadores usan geometría provisional; el motor actual no tiene reglas completas, IA defensiva, animaciones, estadística completa, modelos de uniformes, audio, guardado ni exportación Android configurada. La convocatoria de Cuba se conserva como roster histórico de Santo Domingo 2026; no se presenta como selección permanente.

## Próximos hitos

1. Importación y validación en Godot 4.4.
2. Motor de reglas independiente y pruebas de béisbol.
3. Lineup de nueve y alineaciones de pitcheo; conectar rosters.
4. Bateo/pitcheo/fildeo clásicos con movimiento físico real.
5. Modelos 3D, animaciones, estadios y uniformes.
6. Exportación Android y pruebas de rendimiento en teléfonos reales.
