# Secretos y restos

## Un shogi en el disquete

El último dibujo del juego acaba en el sector 591. En los sectores 720 a 904, que no lee nadie, está esto:

[![棋太平](../imagenes/shogi_titulo.png)](../imagenes/shogi_titulo.png)

**棋太平** (Kitaihei) es un programa de shogi de la compañía S.P.S. La pantalla mide 640 × 400 puntos a un bit, un formato que ningún MSX puede enseñar. Le faltan las tres últimas líneas, porque encima se escribió otra:

[![El caballo](../imagenes/shogi_caballo.png)](../imagenes/shogi_caballo.png)

El mismo sitio en invierno, con el árbol pelado, el jinete por el suelo y el caballo con gafas de sol, un puro y un sello que dice **禁**, «prohibido». No sabemos cuándo salía.

Con ellas quedaron tablas de puntos y un juego de letras de 8 × 16 que lleva los números en kanji con los que se anotan las jugadas:

![Las letras](../imagenes/shogi_letras.png)

Unos sectores después está el final de un fichero de texto: `S MASTER_DISK`. Lo más probable es que Namcot grabara el juego en un disquete usado. Cómo llegó hasta allí un programa de otra compañía, no lo sabemos.

## Lo dice dos veces

A dos jugadores, cuando ya no queda otra cosa que mejorar, mejora el nitro. La frase debería ser «desde la próxima carrera, **el rendimiento del nitro**, va a mejorar». Lo que sale es esto:

![El fallo](../imagenes/pantallas/dos3.png)

«Desde la próxima carrera **desde la próxima carrera**, va a mejorar». Cada mejora devuelve el número de su mensaje, y la del nitro devuelve 0 en vez de 1 (`mejora_nitro_e8`, b23:7B56). La mejora sí se aplica. El mensaje del nitro está en el disquete, repetido en cuatro módulos, y no sale nunca.

## Taro hace trampas

El jugador de la demostración se llama **たろすけ**, Tarosuke. Es el muñeco que llora cuando se pierde: lleva TARO escrito en el mono. El juego deja repartir diez puntos de ajuste; él sale con **trece**, 5, 5 y 3 (`t_taro_e0`, en 0x7F46 del módulo 13).

## El motor de sonido que nadie carga

El módulo 07 es una versión más nueva del motor: diez voces en vez de siete, efectos aparte, deslizamientos y trémolo. No lo pide nadie, y aunque se pidiera no sonaría bien: los volúmenes, instrumentos y envolventes que busca en 0xD818, 0xD918 y 0xD93A no están en el disquete. En su sitio hay código de otro programa.

## Tramos que ningún circuito usa

![Tramos sin usar](../imagenes/tramos_sin_uso.png)

De los 50 tramos con los que se montan los circuitos, ocho no salen en ninguno: apartaderos y ensanches de una carretera de dos carriles. Para verlos los hemos metido a mano en la lista de un circuito.

## Restos de un PC-98

El sector de arranque, el final de varios módulos y lo que hay detrás de casi todas las estampas llevan **código de 8086**, el procesador de los PC-98, con llamadas a MS-DOS. Son trozos de lo que había en la memoria de la máquina con la que se preparó el disquete. El arranque conserva además una rutina que buscaba RAM y que se dejó de usar con un salto por encima.

## Dos copias de más

El módulo 0E es idéntico al 09, y el principio del 0F es casi igual que su final: cambian cuatro bytes. No los lee nadie.

## El crack que no lo es

Por ahí circulan volcados firmados por un grupo. Solo cambian el rótulo de «1990 NAMCO»: el juego **no tiene protección**.
