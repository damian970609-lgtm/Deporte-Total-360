# Referencias visuales y pipeline de activos

Fecha de revisión: 28 de noviembre de 2026.

## Fuentes principales

### Béisbol en Cuba
- Directorio fotográfico de los 16 estadios: https://www.beisbolencuba.com/estadios
- Galería de imágenes, 18 páginas de fotos de jugadores, partidos y estadios: https://www.beisbolencuba.com/imagenes
- Mapa del sitio con fotos de jugadores, jugadas, equipos y provincias: https://www.beisbolencuba.com/sitemap.html
- Perfil dinámico de los 16 equipos de la 65.ª Serie: https://www.beisbolencuba.com/series/serie-nacional-beisbol-2026-2027
- Perfil histórico de Industriales que muestra uniforme y logotipos de años anteriores: https://www.beisbolencuba.com/equipos/industriales.html

### Otras referencias
- Swing Completo: fotografías recientes de partidos, uniformes y jugadores; son imágenes editoriales con derechos reservados salvo autorización.
- Wikimedia Commons: fotografías concretas de estadios con licencia de dominio público, CC0 o CC BY-SA, registradas individualmente.
- Revista Zunzún: historia de identidades, colores y mascotas de la pelota cubana; se utiliza para orientación artística, no para copiar logotipos.

## Cobertura de estadios
El catálogo `data/visual_reference_catalog.json` contiene enlaces a una página de galería para cada una de las 16 sedes de la Serie Nacional y perfiles dinámicos para los 16 equipos.

### Fotografías concretas con licencia revisada
El catálogo identifica las siguientes referencias individuales:
- Estadio Julio Antonio Mella (Las Tunas): dominio público por dedicación del autor.
- Estadio Guillermón Moncada (Santiago de Cuba): dominio público por dedicación del autor.
- Estadio Calixto García (Holguín): dominio público por dedicación del autor.
- Estadio 5 de Septiembre (Cienfuegos): dominio público por dedicación del autor.
- Estadio Nguyen Van Troi (Guantánamo): dominio público por dedicación del autor.
- Panorámica del Victoria de Girón (Matanzas): CC0 1.0.
- Estadio Latinoamericano (Industriales): CC BY-SA 2.0 Alemania; se requiere atribución y el análisis de compartir la adaptación bajo licencia compatible.

La ficha de cada archivo guarda la página de origen, el autor, la licencia y la dirección directa. Antes de incorporar un archivo al APK, comprobar otra vez el estado de la licencia en la página individual; las licencias y páginas pueden cambiar.

## Fotos de jugadores y uniformes
Las galerías de Béisbol en Cuba y las fotografías editoriales recientes son excelentes para estudiar:
- costuras y cortes de camisetas;
- distribución de colores, cuello y mangas;
- gorras, cascos, medias, guantes y protectores;
- posiciones defensivas, postura de bateo y mecánica de lanzamiento;
- dogouts, bullpen, gradas, pizarras, banderas y publicidad del parque.

No se empaquetan fotos de jugadores, logos, sponsors o uniformes editoriales sin permiso. Las plantillas de jugadores se construyen con atributos y modelos originales. Crear logos, tipografías y uniformes de juego originales inspirados en las provincias o adquirir licencias.

## Pipeline de creación 3D

1. **Referencia y medidas:** registrar imágenes, fecha, autor, licencia y rasgos del estadio. Separar hechos medidos de impresiones visuales.
2. **Blockout:** crear un estadio de baja complejidad con dimensiones del terreno, bases, montículo, foul territory, dugouts, gradas y pizarrón.
3. **Modelo de temporada:** aplicar los colores y rótulos originales del equipo local; no copiar marcas ni logotipos protegidos.
4. **LOD:** generar LOD0 para jugadores cercanos, LOD1 para distancia media y LOD2/sprite/instancias para gradas y público lejano.
5. **Texturas:** usar mapas PBR optimizados; 2K solo para activos cercanos en calidad alta, 1K para el perfil equilibrado y 512 px o texturas compartidas para elementos secundarios en bajo.
6. **Animación:** ciclo de bateo, pitcheo, fildeo, carrera, tiro, deslizamiento y gestos de umpire.
7. **Empaquetado por partido:** cargar solo el parque, uniformes y equipos del juego seleccionado. Descargar de memoria el estadio al cambiar de sede.
8. **Validación:** comparar el blockout con fotografías de referencia y perfilar consumo de RAM, VRAM, FPS y temperatura en dispositivos reales.

## Principios de fidelidad

- Las fotos de un parque son referencias de su aspecto y distribución; no prueban las dimensiones oficiales actuales.
- Las fotos históricas no se presentan como uniforme de 2026-2027.
- Un logotipo antiguo no debe presentarse como escudo actual.
- La lista de jugadores participantes en una página de temporada es dinámica y no sustituye la nómina legal ni el lineup inicial de un encuentro.
- Cuando falta una imagen con licencia, el activo 3D se crea desde cero; no se extrae de una foto protegida.
