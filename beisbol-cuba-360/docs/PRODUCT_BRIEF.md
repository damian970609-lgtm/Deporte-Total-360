# Product brief — Béisbol Cuba 360°

## Goal
Crear un videojuego de béisbol 3D para Android centrado en la Serie Nacional de Cuba y la selección nacional, con control directo de las acciones principales del partido.

## First playable release
- Partido de exhibición de nueve entradas.
- Control táctil de lanzar y batear.
- Conteo, outs, carreras y corredores en bases.
- Cámara 3D y campo de béisbol.
- Selección inicial entre modo Serie Nacional y modo Cuba, primero con equipos de demostración.
- Guardado local de ajustes y progreso básico.

## Confirmed requirements
- Android como plataforma objetivo.
- Gráficos 3D realistas como objetivo visual.
- Controlar el partido completo.
- Contenido basado en la Serie Nacional y la selección Cuba.

## Assumptions
- Godot 4.x y GDScript para mantener el proyecto ligero y abierto.
- Renderizador Compatibility para dispositivos Android de gama de entrada/media.
- Primero se valida la jugabilidad con recursos provisionales; después se sustituyen por modelos y animaciones de calidad.
- El teléfono de desarrollo/prueba tiene recursos limitados, por lo que habrá perfiles gráficos configurables.

## Non-goals for first release
- Multijugador online.
- Comentarios de narradores en directo.
- Mercado de fichajes o economía compleja.
- Reproducción de transmisiones reales.
- Copias de marcas, escudos, uniformes o retratos sin autorización.

## Acceptance criteria
1. El proyecto abre en Godot sin errores de importación.
2. Se ve un campo 3D con cámara, jugadores y pelota.
3. Los botones táctiles inician el lanzamiento y permiten intentar el bateo.
4. El marcador y el conteo se actualizan después de cada acción.
5. El proyecto queda aislado de la aplicación Flutter existente.
