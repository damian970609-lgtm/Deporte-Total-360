# Gráficos móviles, RAM y calidad adaptativa

## Objetivo
Conservar una presentación 3D ambiciosa en teléfonos potentes y reducir automáticamente el coste de renderizado, los elementos visibles y el uso de memoria en dispositivos modestos. Un dispositivo con poca RAM no debe intentar cargar el mismo conjunto de texturas, público y sombras que un dispositivo de gama alta.

## Detección de hardware
El complemento Android v2 `DeviceMemoryPlugin` consulta:
- RAM total del sistema mediante `ActivityManager.MemoryInfo.totalMem`.
- RAM actualmente disponible mediante `ActivityManager.MemoryInfo.availMem`.
- Clase de memoria aproximada para el heap de la aplicación mediante `ActivityManager.getMemoryClass()`.
- Indicador de dispositivo de poca RAM mediante `ActivityManager.isLowRamDevice()`.
- Indicador de presión global de memoria mediante `ActivityManager.MemoryInfo.lowMemory`.

Android documenta estos valores; `totalMem` y `availMem` no son equivalentes al tamaño del heap permitido a la aplicación. La clasificación utiliza todos los valores, no solo la RAM anunciada en la caja. Las primeras pruebas se orientarán también al teléfono Android de 4 GB que se usará como referencia, además de equipos de 3 GB, 6 GB y 8 GB o más.

Si el complemento no está disponible, el juego cae a un perfil conservador estimado por núcleos de CPU y resolución de pantalla. Esa estimación nunca se muestra como una lectura real de RAM.

## Perfiles iniciales propuestos

| Perfil | RAM total orientativa | FPS objetivo | Escala 3D | Público visible | Sombras dinámicas |
|---|---:|---:|---:|---:|---|
| Bajo | 3 GB o menos | 30 | 65 % | 40 | 512 px | No |
| Equilibrado | 4 GB | 45 | 80 % | 140 | 1K | No |
| Alto | 6 GB | 60 | 90 % | 350 | 2K | Sí |
| Ultra | 8 GB o más | 60 | 100 % | 700 | 4K selectivo | Sí |

Estos cortes son parámetros iniciales de ingeniería, no una certificación de que todos los teléfonos con esa RAM soportarán el mismo rendimiento. La GPU, el procesador, la resolución, la temperatura, la memoria disponible y el fabricante afectan el resultado.

## Adaptación durante el partido
- Un monitor de rendimiento revisa el FPS por ventanas y reduce escala 3D si la tasa cae repetidamente por debajo del objetivo.
- Cuando el rendimiento se mantiene estable, la escala se recupera gradualmente hasta el máximo permitido por el perfil.
- Si Android comunica presión de memoria o menos de 550 MB disponibles, el modo automático cae al perfil bajo y reduce todavía más la escala.
- El jugador podrá elegir Auto, Bajo, Equilibrado, Alto o Ultra. Los ajustes manuales no deben desactivar el mecanismo de protección por presión crítica de memoria.

## Presupuesto de contenido y streaming

La calidad alta no significa cargar los 16 estadios y todas las plantillas en RAM al mismo tiempo. Se aplicará carga por partido:
1. El catálogo JSON y las estadísticas usan datos ligeros.
2. Se carga solo el estadio del partido actual.
3. Se carga solo el uniforme de los dos equipos seleccionados.
4. Se usa LOD para jugadores, gradas, luces, césped, edificios y público según distancia y perfil.
5. Texturas de alta resolución se descargan o empaquetan como variantes por perfil; no se mantienen todas las variantes cargadas juntas.
6. El público lejano utiliza instancias simplificadas, sprites o animación compartida; los jugadores activos reciben modelos y animaciones completos.
7. Repeticiones, sombras y postprocesado se limitan según perfil.

## Presupuestos iniciales de memoria de trabajo

Son objetivos de diseño que deben medirse en dispositivos reales, no resultados ya medidos:
- Bajo: reservar la mayor parte de memoria para el motor, partido, dos equipos y estadio; evitar texturas 4K y multitud de personajes únicos.
- Equilibrado: texturas 1K para elementos principales, 512 px para props distantes y LOD agresivo en gradas.
- Alto: texturas 2K en jugadores y estadio principal, más luces y público instanciado.
- Ultra: 2K/4K solo para activos cercanos seleccionados, más detalle de grada y sombras de mayor resolución.

## Seguridad de memoria
- No usar la RAM total como único criterio.
- No cargar una textura 4K sin medir su consumo de VRAM y RAM decodificada.
- Liberar recursos del estadio cuando se cambia de partido.
- Evitar instanciar miles de nodos individuales para el público; usar MultiMeshInstance3D.
- Monitorear memoria, FPS y temperatura durante partidos largos.
- Si el sistema reporta baja memoria, reducir carga visual antes de recibir una terminación del proceso.

## Próxima validación
Probar como mínimo en dispositivos Android de 3/4 GB, 6 GB y 8 GB o más, comparar:
- RAM total / disponible y memoria de aplicación.
- FPS tras 15 y 30 minutos.
- picos de memoria al cambiar estadio y equipos.
- tiempo de carga del partido.
- cierres, recargas de escena y stutter.
- temperatura y estabilidad sostenida.

La configuración final se decidirá con mediciones, no solo con la cantidad nominal de RAM.


## Estado de implementación

El prototipo incluye un script de perfiles adaptativos y un complemento Android v2 basado en `ActivityManager`. El complemento expone los cinco indicadores descritos y se compila como AAR mediante el workflow de GitHub Actions. El selector de calidad está presente en el menú inicial.

La integración aún está pendiente de compilarse y probarse en un dispositivo Android. El público, las sombras y los LOD son políticas preparadas para los grupos del futuro contenido; el prototipo no contiene todavía multitudes o modelos de estadio de alta densidad. No se afirma que los FPS o límites de memoria ya hayan sido medidos.

Se mantienen dos decisiones de arquitectura:
- La versión Android principal usa el renderizador Compatibility para priorizar la cantidad de dispositivos compatibles. Cada perfil expone también `texture_variant`, `texture_max_edge`, `lod_bias` y `max_particles`; el futuro gestor de activos debe elegir la variante de textura antes de cargar cada estadio/uniforme y no conservar variantes de más resolución en RAM.
- Una futura variante de gama alta puede evaluarse con el renderizador Mobile de Godot; requerirá pruebas de GPU/Vulkan y no se activará automáticamente dentro de un mismo APK, porque el renderizador se selecciona al exportar el proyecto.
