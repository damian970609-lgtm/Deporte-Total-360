# Investigación de la Serie Nacional cubana

Fecha de corte: 28 de noviembre de 2026. La referencia del campeonato local es la 65.ª Serie Nacional 2026-2027.

## Estructura del torneo

- 16 equipos en dos zonas, cada una con dos grupos de cuatro.
- 44 partidos de clasificación por equipo: 24 contra los otros tres equipos del mismo grupo (dos subseries de cuatro por rival) y 20 contra los cuatro equipos del otro grupo de la misma zona (una subserie de cinco por rival).
- Clasifican los cuatro primeros de cada zona. Se utiliza sistema Page en cada zona y la final nacional es al mejor de siete.
- Nóminas anunciadas con límite de 32 jugadores.
- La regla publicada para 2026-2027 establece reloj de lanzamiento de 20 segundos incluso con corredores en base y mínimo de tres bateadores para un relevista.

## Grupos

| Grupo | Equipos |
|---|---|
| A, Zona Occidental | Pinar del Río, Artemisa, Isla de la Juventud, Industriales |
| B, Zona Occidental | Mayabeque, Matanzas, Cienfuegos, Villa Clara |
| C, Zona Oriental | Sancti Spíritus, Ciego de Ávila, Camagüey, Las Tunas |
| D, Zona Oriental | Holguín, Granma, Santiago de Cuba, Guantánamo |

## Equipos y estadios principales

| Equipo | Apodo popular | Estadio |
|---|---|---|
| Pinar del Río | Vegueros | Capitán San Luis |
| Artemisa | Cazadores | 26 de Julio |
| Isla de la Juventud | Piratas | Cristóbal Labra |
| Industriales | Leones / Azules | Latinoamericano |
| Mayabeque | Huracanes | Nelson Fernández |
| Matanzas | Cocodrilos | Victoria de Girón |
| Cienfuegos | Elefantes | 5 de Septiembre |
| Villa Clara | Naranjas | Augusto César Sandino |
| Sancti Spíritus | Gallos | José Antonio Huelga |
| Ciego de Ávila | Tigres | José Ramón Cepero |
| Camagüey | Toros (uso popular) | Cándido González |
| Las Tunas | Leñadores | Julio Antonio Mella |
| Holguín | Cachorros | Calixto García |
| Granma | Alazanes | Mártires de Barbados |
| Santiago de Cuba | Avispas | Guillermón Moncada |
| Guantánamo | Indios | Nguyen Van Troi |

Nota: el nombre deportivo de referencia usado en la competición es principalmente el nombre provincial. Los apodos son nombres populares, no siempre denominaciones legales o registradas. El directorio de Cuba Dugout lista los 16 clubes y sus estadios sede.

## Nóminas de equipos

El archivo `data/serie_nacional_2026_27.json` contiene las nóminas publicadas, divididas por receptores, jugadores de cuadro, jardineros y lanzadores, además de la fuente correspondiente por equipo. Las listas fueron anunciadas en septiembre de 2026; no son un feed oficial en tiempo real.

Las nóminas de inscripción no son la alineación titular de un partido. El sistema de gestión del juego tendrá que separar:
- Nómina registrada de hasta 32 jugadores.
- Lineup de nueve posiciones y orden de bateo.
- Abridores y bullpen disponibles para cada encuentro.
- Sustituciones, inhabilitaciones y cambios durante una temporada.

Incidencias de los datos que se conservan expresamente:
- Artemisa: el anuncio consultado declara 3 receptores, 9 jugadores de cuadro, 7 jardineros y 14 lanzadores (la suma es 33). El catálogo lo marca para conciliación, no elimina jugadores por intuición.
- Isla de la Juventud: el anuncio consultado declara una lista inicial de 29 y dice que faltaban tres para completar 32. El catálogo no inventa esos tres nombres.
- Industriales y Villa Clara: se agregaron las actualizaciones publicadas de 32 jugadores; aún deben seguirse cambios durante el campeonato.
- Todas las listas requieren reconciliar movimientos posteriores, sustituciones y jugadores que efectivamente participaron.

## Selección Cuba

Se incorporó una plantilla histórica de la selección absoluta para los Juegos Centroamericanos y del Caribe de Santo Domingo 2026:
- 24 jugadores: 11 lanzadores, 3 receptores, 6 jugadores de cuadro y 4 jardineros.
- Director: Germán Mesa.
- El roster incluye la sustitución previa al torneo de Brander Guevara por Geonel Gutiérrez.
- La competición se jugó a siete entradas, por lo que el parámetro de entradas pertenece a ese torneo y no al modo Serie Nacional, cuyo partido estándar se modela a nueve.

La selección de Cuba no tiene una nómina universal fija: el videojuego guardará convocatorias por torneo y fecha, en lugar de mezclar jugadores de plantillas distintas.

## Uniformes e identidad visual

El catálogo contiene paletas conceptuales inspiradas en combinaciones históricas y una propuesta de aficionado publicada en 2015. No son prueba de los uniformes oficiales de 2026-2027. Una fotografía de un uniforme antiguo tampoco certifica el uniforme actual.

La Revista Zunzún documentó tradiciones de colores y mascotas: Industriales vinculó el azul con el león; Cienfuegos, verde y elefante; Matanzas, rojo y cocodrilo; y Ciego de Ávila adoptó el tigre. El juego creará prendas originales con esas referencias generales y no copiará escudos, patrocinadores, tipografías, fotografías ni equipaciones protegidas sin autorización.

## Estadios y dimensiones

El archivo `data/stadium_reference_2017.json` guarda una ficha histórica de capacidad y distancias al jardín derecho, central e izquierdo publicada en 2017. Es una referencia preliminar para ajustar la geometría y la distancia de los batazos, no un levantamiento técnico actual. Se deja indicada la falta de datos de dimensiones para el 26 de Julio.

La nota de 2017 atribuye por error el Latinoamericano a Cienfuegos; el directorio de equipos consultado en 2026 lo identifica como estadio de Industriales. En consecuencia, se usa el directorio 2026 para la asignación de sedes y el artículo histórico solo como referencia de medidas/capacidad.

## Fuentes principales

- Formato oficial anunciado para la 65.ª Serie, grupos, 44 partidos, playoffs, reloj de 20 segundos y mínimo de tres bateadores para relevistas: https://cubadugout.com/2026/08/29/65-serie-nacional-de-beisbol-formato-grupos-fechas/
- Directorio de clubes, apodos y estadios sede: https://cubadugout.com/cuban-baseball-teams/
- Portal de estadísticas de la temporada y páginas de equipos: https://www.beisbolencuba.com/series/serie-nacional-beisbol-2026-2027
- Ejemplos de nóminas provinciales confirmadas:
  - Pinar del Río: https://www.baseballdecuba.com/pinar-del-rio-anuncia-su-nomina-oficial-para-la-65-serie-nacional-de-beisbol/
  - Artemisa: https://www.baseballdecuba.com/artemisa-presenta-su-nomina-para-la-65-serie-nacional-con-el-reto-de-mantenerse-entre-los-cuatro-mejores/
  - Isla de la Juventud: https://www.baseballdecuba.com/isla-de-la-juventud-apuesta-por-una-profunda-renovacion-para-la-65-serie-nacional/
  - Mayabeque: https://www.baseballdecuba.com/mayabeque-apuesta-por-un-regreso-a-la-postemporada-despues-de-su-historica-64-serie-nacional/
  - Matanzas: https://www.baseballdecuba.com/matanzas-presenta-su-nomina-para-la-65-serie-nacional-con-el-reto-de-defender-la-corona/
  - Cienfuegos: https://www.baseballdecuba.com/cienfuegos-anuncia-su-nomina-para-la-65-serie-nacional-con-el-regreso-de-figuras-consagradas/
  - Villa Clara: https://www.baseballdecuba.com/villa-clara-anuncia-su-nomina-para-la-65-serie-nacional/
  - Sancti Spíritus: https://www.baseballdecuba.com/frederich-cepeda-encabeza-a-sancti-spiritus-para-la-65-serie-nacional-nuevamente-compartira-equipo-con-su-hijo/
  - Ciego de Ávila: https://www.baseballdecuba.com/ciego-de-avila-anuncia-su-equipo-para-la-65-serie-nacional/
  - Camagüey: https://www.baseballdecuba.com/camaguey-anuncia-su-nomina-para-la-65-serie-nacional-con-miguel-borroto-de-regreso/
  - Las Tunas: https://www.baseballdecuba.com/las-tunas-apuesta-por-velocidad-y-juventud-para-la-65-serie-nacional/
  - Holguín: https://www.baseballdecuba.com/holguin-presenta-su-nomina-para-la-65-serie-nacional-con-la-mira-puesta-en-los-playoffs/
  - Industriales (actualización final 4 oct 2026): https://radiococooficial.blogspot.com/2026/10/65-serie-nacional-aqui-el-roster.html
  - Granma: https://www.baseballdecuba.com/granma-presenta-su-nomina-para-la-65-serie-nacional-con-la-mirada-puesta-en-recuperar-protagonismo/
  - Santiago de Cuba: https://www.baseballdecuba.com/santiago-de-cuba-anuncia-su-nomina-para-la-65-serie-nacional-con-la-mira-puesta-en-el-noveno-titulo/
  - Guantánamo: https://www.baseballdecuba.com/guantanamo-apuesta-por-nueva-direccion-para-dejar-atras-el-sotano-en-la-65-serie-nacional/
- Convocatoria Cuba de 24 jugadores para Santo Domingo 2026: https://www.baseballdecuba.com/xxv-juegos-centroamericanos-y-del-caribe-cuba-anuncia-su-equipo-para-santo-domingo-2026-con-la-mira-puesta-en-recuperar-el-trono/
- Identidad histórica de logos, colores y mascotas: https://medium.com/revista-zunz%C3%BAn/logos-y-mascotas-del-b%C3%A9isbol-cubano-4a48a3949804
- Propuesta de paletas de uniformes publicada por un aficionado (solo inspiración, no uniforme oficial): https://www.beisbolencuba.com/noticias/propuesta-regino-para-serie-nacional-beisbol-1.html
- Referencia histórica de capacidad y distancias de los estadios (publicada en 2017): https://www.todocuba.org/conozca-los-16-estadios-baseball-se-juega-la-serie-nacional-cuba/

## Disciplina de datos y derechos

- Guardar URL, fecha y temporada con cada roster.
- Marcar si cada registro está confirmado, publicado pero no reconciliado, incompleto o pendiente.
- No inferir nombres ausentes ni titulares.
- No presentar paletas de aficionados como equipaciones oficiales.
- Crear modelos, uniformes, emblemas de juego y música originales o con licencia.
