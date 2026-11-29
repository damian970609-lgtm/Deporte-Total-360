# Investigación de la Serie Nacional cubana

Fecha de corte de esta primera ficha: 28 de noviembre de 2026. La referencia deportiva es la 65.ª Serie Nacional 2026-2027.

## Estructura del torneo
- 16 equipos y dos zonas: occidental y oriental.
- Cuatro grupos de cuatro equipos.
- 44 partidos de clasificación por equipo: 24 contra los otros tres conjuntos de su grupo y 20 contra los cuatro equipos del otro grupo de su zona.
- Clasifican los cuatro primeros de cada zona; se usa sistema Page y la final nacional es al mejor de siete.
- Plantillas de inscripción con límite informado de 32 jugadores.
- En la temporada 2026-2027 se anunció reloj de pitcheo de 20 segundos, también con corredores en bases, y mínimo de tres bateadores para un relevista.

## Grupos
| Grupo | Equipos |
|---|---|
| A | Pinar del Río, Artemisa, Isla de la Juventud, Industriales |
| B | Mayabeque, Matanzas, Cienfuegos, Villa Clara |
| C | Sancti Spíritus, Ciego de Ávila, Camagüey, Las Tunas |
| D | Holguín, Granma, Santiago de Cuba, Guantánamo |

## Equipos y estadios principales
| Equipo (nombre de referencia) | Apodo popular | Estadio |
|---|---|---|
| Pinar del Río | Vegueros | Capitán San Luis |
| Artemisa | Cazadores | 26 de Julio |
| Isla de la Juventud | Piratas | Cristóbal Labra |
| Industriales | Leones / Azules | Latinoamericano |
| Mayabeque | Huracanes | Nelson Fernández |
| Matanzas | Cocodrilos | Victoria de Girón |
| Cienfuegos | Elefantes | 5 de Septiembre |
| Villa Clara | Azucareros / Naranjas | Augusto César Sandino |
| Sancti Spíritus | Gallos | José Antonio Huelga |
| Ciego de Ávila | Tigres | José Ramón Cepero |
| Camagüey | Toros | Cándido González |
| Las Tunas | Leñadores | Julio Antonio Mella |
| Holguín | Cachorros | Calixto García |
| Granma | Alazanes | Mártires de Barbados |
| Santiago de Cuba | Avispas | Guillermón Moncada |
| Guantánamo | Indios | Nguyen Van Troi |

Nota: los nombres de referencia del campeonato son principalmente los provinciales; los apodos son nombres populares ampliamente usados y no necesariamente nombres oficiales inscritos.

## Nóminas
El archivo `data/serie_nacional_2026_27.json` contiene listas de jugadores organizadas por receptores, jugadores de cuadro, jardineros y lanzadores, más la fuente de cada conjunto. Son nóminas iniciales publicadas en septiembre de 2026, no un feed oficial actualizado en tiempo real.

No se deben inventar los espacios vacíos ni presentar automáticamente estos nombres como alineación titular. La lista de inscripción de un equipo es distinta del lineup de nueve jugadores de un encuentro. Confirmar altas, bajas, lesiones, cambios y la nómina final antes de cada actualización del juego.

Hallazgos por verificar manualmente:
- Artemisa: las listas de posiciones localizadas suman 33 nombres, mientras el límite comunicado para la nómina es 32.
- Isla de la Juventud: la publicación localizada contiene 29 nombres; faltan tres para alcanzar el máximo de 32, pero no se completan por inferencia.
- Selección Cuba: aún no se ha importado una convocatoria oficial asociada a una competición concreta. La composición cambia por torneo y fecha.

## Uniformes y licencias
Las paletas almacenadas en el JSON son propuestas visuales inspiradas en combinaciones difundidas por aficionados y en referencias históricas; no certifican el uniforme oficial de la temporada 2026-2027. La fotografía de una camiseta de un año anterior tampoco demuestra que ese sea el uniforme actual.

El juego debe crear uniformes originales inspirados en colores provinciales, sin copiar escudos, marcas, patrocinadores, fotografías, diseños comerciales o retratos protegidos sin autorización. Mantener campos separados para colores de local, visitante y alternativo, y asociar cualquier diseño futuro a una fuente y temporada.

## Fuentes consultadas
1. Cuba Dugout, guía de la temporada 65 y su formato: https://cuba-dugout.com/
2. Beisbol en Cuba, cobertura de la Serie Nacional y nóminas provinciales: https://www.beisbolencuba.com/
3. Baseballdecuba, anuncios de nóminas 2026-2027, entre ellos Matanzas, Artemisa, Ciego de Ávila, Las Tunas, Camagüey, Holguín, Granma, Santiago de Cuba y Guantánamo: https://www.baseballdecuba.com/
4. JIT / publicaciones provinciales reproducidas en los medios deportivos cubanos para nóminas de inicio de temporada.
5. Propuesta de combinaciones cromáticas publicada por un aficionado en 2015, usada solo como inspiración: https://www.beisbolencuba.com/foros/serie-nacional-de-beisbol/serie-nacional-beisbol-toma-forma-propia.html
6. Revista Zunzún, artículo sobre identidades y mascotas de equipos cubanos: https://www.revistazunzún.cu/ (consultar la edición citada en la investigación previa).

## Reglas de calidad de datos
- Conservar URL, fecha de publicación y temporada por cada nómina.
- Registrar estado: confirmado, publicado sin verificación independiente, incompleto o pendiente.
- No confundir apodos históricos con nombres oficiales.
- No asumir que el estadio de entrenamiento o sede alterna sustituye el estadio principal.
- No marcar colores de uniforme como oficiales a partir de fan art.
