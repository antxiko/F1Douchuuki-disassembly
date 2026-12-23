# El sonido

Seis músicas en cuatro módulos, cada uno con su copia del mismo motor. Si hay MSX-MUSIC suenan con siete voces; si no, con las tres del PSG. Aquí se oye cada una entera dos veces, sacada de ejecutar el motor del disquete.

| Módulo | Cuándo suena | MSX-MUSIC | PSG |
|---|---|---|---|
| 03 | El título; y las carreras con los colores normales, con MSX-MUSIC | <audio controls src="../audio/sonido_03_0_music.mp3"></audio> | <audio controls src="../audio/sonido_03_0_psg.mp3"></audio> |
| 03 | El ajuste del coche | <audio controls src="../audio/sonido_03_1_music.mp3"></audio> | <audio controls src="../audio/sonido_03_1_psg.mp3"></audio> |
| 04 | El nombre; y las carreras oscuras y las de nieve, con MSX-MUSIC | <audio controls src="../audio/sonido_04_0_music.mp3"></audio> | <audio controls src="../audio/sonido_04_0_psg.mp3"></audio> |
| 04 | La lista de circuitos | <audio controls src="../audio/sonido_04_1_music.mp3"></audio> | <audio controls src="../audio/sonido_04_1_psg.mp3"></audio> |
| 05 | Elegir equipo; los resultados cuando no se llega a la meta, y el final | <audio controls src="../audio/sonido_05_0_music.mp3"></audio> | <audio controls src="../audio/sonido_05_0_psg.mp3"></audio> |
| 06 | Elegir a quién marcar; los resultados cuando se llega a la meta | <audio controls src="../audio/sonido_06_0_music.mp3"></audio> | <audio controls src="../audio/sonido_06_0_psg.mp3"></audio> |

## En la carrera

Con MSX-MUSIC hay música y, por el PSG, los motores. **Sin él no hay música durante la carrera**: solo motores (`s_toca_fm`, b03:A012).

<audio controls src="../audio/motores.mp3"></audio>

El tono del motor es la velocidad: el periodo que se manda al PSG es 1.200 menos cuatro veces los km/h. El jugador 1 suena por el canal A y el otro por el B (`motor`, b03:A015).

| Semáforo en rojo | Semáforo en verde |
|---|---|
| <audio controls src="../audio/sonido_rojo_psg.mp3"></audio> | <audio controls src="../audio/sonido_verde_psg.mp3"></audio> |

## La que no suena

El módulo 07 trae otra versión de la música del 06, con 159 bytes distintos. No la carga nadie. Esto es esa partitura con el motor del 06:

| MSX-MUSIC | PSG |
|---|---|
| <audio controls src="../audio/sonido_07_0_music.mp3"></audio> | <audio controls src="../audio/sonido_07_0_psg.mp3"></audio> |
