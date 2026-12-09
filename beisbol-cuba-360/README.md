# BÉISBOL CUBA 360°

Videojuego Android de béisbol 3D con jugabilidad clásica, inspirado en la Serie Nacional cubana y la selección nacional.

## Estado actual

El videojuego está aislado en esta carpeta; la aplicación Flutter Deporte Total 360° de la raíz no se modifica.

### Datos y referencias
- Catálogo de 16 equipos de la 65.ª Serie Nacional 2026-2027.
- Enlaces a las páginas de estadio y perfil de cada uno de los 16 equipos.
- Nóminas iniciales publicadas, con fuentes, fecha y discrepancias registradas.
- Convocatoria histórica de Cuba de 24 jugadores para Santo Domingo 2026.
- Ficha histórica preliminar de capacidades y dimensiones de estadios.
- Catálogo visual de 16 galerías de estadios, perfiles de club, fotos de jugadores y uniformes, y licencias individuales.
- Siete referencias fotográficas de estadios con dominio público, CC0 o CC BY-SA identificadas individualmente. Las fotos editoriales y de aficionados son solo referencia hasta obtener permiso.

### Juego
- Proyecto Godot 4.4 con renderizador Compatibility para mayor alcance en dispositivos Android.
- Selector para Serie Nacional o selección Cuba, equipo local/visitante y calidad gráfica.
- Escena de partido 3D provisional con terreno, jugadores temporales, pelota, marcador y controles de lanzamiento/bateo.
- Motor de reglas aislado para bolas, strikes, fouls, walks, hit by pitch, hits básicos, jonrón, outs, entradas y walk-off.
- Pruebas automatizadas escritas para reglas y clasificación de perfiles gráficos.

### Rendimiento Android
- Complemento Android v2 que consulta RAM total, RAM disponible, clase de memoria de aplicación y señales de poca memoria de Android.
- Perfiles Auto, Bajo, Equilibrado, Alto y Ultra.
- Escala de renderizado 3D adaptable, límite de FPS, control de sombras y límite de público por perfil.
- Regla de seguridad: bajar calidad ante presión crítica de memoria; no cargar los 16 estadios simultáneamente.
- Perfil guardado localmente en la configuración del juego.

## Abrir el proyecto

1. Instala Godot 4.4.x.
2. Abre la carpeta `beisbol-cuba-360` desde el gestor de proyectos.
3. Ejecuta el proyecto. La escena inicial permite elegir competición, equipos y perfil de calidad.

## Documentación

- `docs/CLASSIC_GAMEPLAY.md`: diseño de controles clásicos.
- `docs/RESEARCH_SOURCES.md`: investigación de Serie Nacional, equipos, estadios, nóminas y selección Cuba.
- `docs/VISUAL_ASSET_PIPELINE.md`: referencias visuales y proceso de creación de activos 3D.
- `docs/ASSET_LICENSES.md`: créditos y restricciones de uso de fotografías.
- `docs/MOBILE_GRAPHICS_AND_MEMORY.md`: perfiles y adaptación de memoria.
- `docs/ARCHITECTURE.md`: arquitectura y flujo de datos.
- `docs/ROADMAP.md`: hitos de desarrollo.

Datos principales:
- `data/serie_nacional_2026_27.json`
- `data/stadium_reference_2017.json`
- `data/visual_reference_catalog.json`

## Importante: estado de validación

Se añadió un workflow para compilar el complemento Android, importar y abrir el proyecto Godot en modo headless y ejecutar pruebas de reglas y RAM. La ejecución exitosa del workflow todavía no se ha confirmado. No existe todavía un APK de este videojuego.

El campo y los jugadores aún utilizan geometría provisional. El motor de reglas no está conectado a todas las animaciones del partido. No hay todavía modelos humanos realistas, uniformes 3D, estadios detallados, animaciones completas, IA defensiva, audio, guardado de temporada ni exportación Android final.

## Derechos de imagen

Las fotografías del catálogo sirven como referencia. Solo las imágenes individuales con licencia explícita pueden reutilizarse conforme a sus condiciones. Fotos de jugadores, noticias, uniformes comerciales, escudos y patrocinadores requieren permiso o licencia. Para los activos 3D se priorizan modelos, emblemas y uniformes originales.

## Próximos hitos

1. Pasar el análisis y las pruebas de GitHub Actions.
2. Integrar el motor de reglas en el juego 3D.
3. Desarrollar los controles completos de bateo, pitcheo, fildeo y corrido.
4. Crear modelos humanos, animaciones, uniformes y 16 parques originales/auténticos.
5. Conectar las alineaciones de nueve jugadores, rotación, bullpen y sustituciones.
6. Exportar APK y medir rendimiento en móviles de 3/4 GB, 6 GB y 8 GB o más.
