# Modelo de jugabilidad clásica

## Principio de diseño
La meta no es un juego de toques automáticos. El jugador debe tomar decisiones de béisbol y ejecutar manualmente las acciones importantes. La simulación se divide entre control directo, asistencia configurable y resolución de reglas.

## Bucle de un partido
1. Seleccionar competencia, equipos, estadio, alineación y lanzador abridor.
2. Presentación de estadio, alineaciones y primer lanzamiento.
3. Alternar ofensiva y defensa en cada mitad de entrada.
4. Registrar outs, bolas, strikes, corredores y carreras con reglas separadas de la animación.
5. Completar nueve entradas; jugar entradas extras si el marcador está empatado.
6. Mostrar box score, estadísticas y guardar el resultado.

## Bateo
- Cámara por defecto detrás del bateador, con zoom y encuadre ajustable.
- Retícula o zona de impacto para elegir altura y zona del plato.
- Stick izquierdo para orientar el bate; botón de swing para decidir el momento.
- Tipos de swing: contacto, normal, poder y toque de bola.
- La calidad del contacto depende de tiempo, ubicación del lanzamiento, atributos del bateador, cansancio y tipo de swing.
- Opción avanzada de apuntar a bandas del terreno; asistencia opcional para principiantes.
- Bola mala, foul, foul tip, strike cantado, swing fallido, hit by pitch y walk deben resolverse por el motor de reglas.

## Pitcheo
- Selección de repertorio por lanzador: recta, sinker, curva, slider, cambio y otros lanzamientos solo cuando estén asignados en la ficha del jugador.
- Apuntar a una zona del home mediante retícula/stick derecho.
- Potencia y precisión mediante pulsación y liberación temporizada; no depender de una selección automática del resultado.
- Fatiga, confianza, control, movimiento, velocidad y repertorio afectan la ejecución.
- El receptor propone señal; el usuario confirma o cambia el lanzamiento.
- Interfaz de bolas, strikes, outs, corredores y reloj de pitcheo.

## Fildeo y corrido de bases
- Al batearse la pelota, cámara de seguimiento con indicador de trayectoria y posible punto de caída.
- Cambiar al defensor más adecuado o seleccionarlo manualmente.
- Mover al jugador con stick izquierdo; botones para fildear, lanzarse, saltar y recoger.
- Una vez controlada la pelota, botones contextuales para tirar a home, primera, segunda o tercera.
- Corte y relevo, doble play, toque de bola, pisa y corre, robo, regreso a base y corrida con riesgo.
- Asistencia ajustable para cambiar al defensor o elegir la base de tiro, sin eliminar el control manual.

## Alineaciones, estrategia y sustituciones
- Nómina del campeonato separada del lineup de cada partido.
- Lineup de nueve posiciones defensivas y orden de bateo de nueve; el bateador designado se habilita solo cuando corresponda al reglamento elegido.
- Cambiar abridor, relevista, cerrador, bateador emergente, corredor emergente y receptor.
- Administrar mano del bateador/lanzador, estadísticas, cansancio, lesiones simuladas y disponibilidad del bullpen.
- Las sustituciones deben actualizar el roster activo y no permitir reingresar a un jugador sustituido cuando las reglas no lo permitan.

## Cámaras
- Bateo: detrás del bateador, con opción broadcast.
- Pitcheo: detrás del lanzador o detrás del receptor.
- Fildeo: seguimiento de la bola y cámara de contexto.
- Repetición: cámara libre, cámara lateral y cámara de transmisión.
- No bloquear la trayectoria de la bola con controles táctiles.

## Controles táctiles y mando
- Stick virtual izquierdo para movimiento y orientación.
- Stick derecho o arrastre para apuntar y ajustar la zona.
- Botones contextuales para lanzar, batear, fildear, correr y seleccionar base.
- Diseños configurables para zurdos/destros y mando Bluetooth.
- Todos los controles principales deben poder reasignarse y tener zona táctil suficiente.

## Modos y dificultad
- Partido rápido, Serie Nacional, playoffs, temporada y Selección Cuba.
- Dificultad ajusta reacción de defensores, precisión de pitcheo, ventana de contacto y asistencia de corrido; no debe manipular resultados sin indicarlo.
- Estadísticas de partido y de temporada persistentes.

## Reglas cubanas configurables
La temporada 2026-2027 publicada para la 65.ª Serie Nacional indica reloj de 20 segundos para el lanzador, incluso con corredores, y mínimo de tres bateadores para un relevista. Estos parámetros deben formar parte del perfil de competición y ser configurables por temporada, no quedar codificados como reglas universales.

## Criterios de aceptación del modo clásico
- Reproducir bolas, strikes, fouls, walks, ponches, hits, outs y carreras con reglas probadas.
- Los corredores avanzan una vez y en el orden correcto; no pueden ocupar dos bases ni anotar dos veces en la misma jugada.
- Un batazo en juego nunca se declara hit/jonrón por sorteo: trayectoria, distancia, velocidad y fildeo determinan la jugada.
- El box score coincide con el estado real del partido.
- El usuario puede completar una entrada ofensiva y defensiva sin depender de automatismos.
