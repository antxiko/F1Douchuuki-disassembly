# Por dentro

| | |
|---|---|
| Soporte | disquete de 720 KB, sin ficheros |
| Código | 34.148 bytes |
| Datos | 359.580 bytes |
| Instrucciones | 17.836, con 8.546 comentadas (47,9 %) |
| Rutinas y etiquetas | 2.177 |
| Sin explicar | 0 bytes |

## El disquete

El arranque es doble: el sector 0 lee el 1438, y este se copia encima del primero y lee los 32 KB del programa, desde el sector 16. A partir de ahí todo va por **módulos de 8 KB**: el módulo n empieza en el sector 16 + 16 × n (`lee_modulo`, b02:C0C5). Si una lectura falla, se repite hasta que salga.

| Módulos | Qué son | Dónde |
|---|---|---|
| 00 y 01 | título y menús | 0x4000 |
| 02 | lo que se queda siempre: disco, mandos y nombres | 0xC000 |
| 03 a 07 | motor de sonido y músicas | 0xA000 |
| 08 | la carrera | 0x8000 |
| 09 a 0B | sprites, casillas y rutinas de la pista | 0x4000 y 0x6000 |
| 0C y 0D | los 16 circuitos | a la VRAM |
| 0F | el tráfico, y rutinas comunes que van a 0xD100 | a la VRAM |
| 10 | los coches de perfil | a la VRAM |
| 12 a 23 | las nueve estampas y sus programas | 0x4000 y 0x6000 |

Los menús y la carrera se turnan en la memoria. Al acabar, la carrera vuelve a leer los menús del disquete (`fin_carrera`, b48:D486).

## Cómo se pinta la carretera

Un circuito es una lista de tercetos: **tramo**, **X** y **cuántas veces**. Hay 50 tramos, de 2 a 12 filas; cada fila tiene un tipo, y cada tipo se compone de piezas (`pinta_pista`, b48:D17C). El de Okinawa ocupa 744 bytes, para una carretera de más de 56.000 puntos.

La pantalla es SCREEN 4 con dos páginas. Hay dos ventanas de 12 × 23 casillas y solo se suben a la VRAM los dibujos que hacen falta para lo que se ve (`tercio_dibujos`, b0B:6F0E).

Cuando hay más de 16 sprites dobles, la interrupción enseña la mitad en un cuadro y la otra mitad en el siguiente (`int_carrera`, b08:8833).

## Un salto al medio de una instrucción

En `gp_resultados` (b08:81CD) hay un `jr c` que cae dentro de `ld hl,040Eh`. Los dos últimos bytes de esa instrucción, 0E 04, son `ld c,4`: la estampa que toca. Así se ahorra un salto.

## Rehacerlo

Con el disquete en la carpeta como `f1douchuuki.dsk` (SHA-1 `f892df4f43cfadbff44ea2863d91051fc1a8d51c`), `make` traza el código, genera los listados, los ensambla y comprueba que sale el mismo disquete byte a byte.

El código está en [GitHub](https://github.com/antxiko/F1Douchuuki-disassembly).
