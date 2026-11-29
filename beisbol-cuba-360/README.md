# BÉISBOL CUBA 360°

Videojuego Android de béisbol 3D inspirado en la Serie Nacional cubana y la selección de Cuba.

## Estado actual
Prototipo inicial en Godot 4.4. Incluye un diamante 3D generado por código, jugadores provisionales, pelota, cámara, marcador y controles táctiles de LANZAR y BATEAR. La mecánica de contacto es una primera simulación para validar el ciclo del turno al bate; no representa todavía un motor físico o reglas completas.

## Abrir el proyecto
1. Instala Godot 4.4 o una versión 4.x compatible.
2. Abre el gestor de proyectos y selecciona esta carpeta.
3. Ejecuta la escena scenes/main.tscn.

## Dirección del producto
- Modo Serie Nacional: equipos provinciales, calendario, clasificación y playoffs.
- Modo Cuba: selección nacional y partidos internacionales.
- Partido completo: nueve entradas, conteo de bolas/strikes, outs, corredores, bateo, pitcheo y defensa.
- Controles táctiles adaptados a Android.
- Calidad visual 3D progresiva, con modelos, animaciones, estadios, iluminación y público optimizados para móviles.

## Limitaciones del prototipo
Los jugadores son cápsulas de prueba y el estadio usa geometría básica. No hay todavía plantillas oficiales, licencias, nombres/rostros reales, audio, IA defensiva ni exportación Android configurada. Los datos de equipos y jugadores se incorporarán desde fuentes autorizadas o contenido original.

## Objetivo técnico
Godot 4.x + GDScript, renderizador Compatibility para ampliar compatibilidad móvil. El juego se mantiene en esta carpeta para no alterar la aplicación Flutter Deporte Total 360° que vive en la raíz del repositorio.
