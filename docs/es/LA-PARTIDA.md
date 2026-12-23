# La partida

![El título](../imagenes/titulo.gif)

Un campeonato de Fórmula 1 por las autopistas de Japón. Se ve desde arriba y a pantalla partida, y la carretera está abierta al tráfico: además de los ocho coches de la carrera hay camiones y turismos.

![La salida](../imagenes/salida.gif)

| Modo | Qué es |
|---|---|
| **1P F-1 TESTING** | una carrera suelta en el circuito que se quiera |
| **1P F-1 GP** | el Mundial: 16 carreras, contra siete rivales |
| **2P F-1 GP(VS)** | el Mundial para dos personas a la vez |

En el Mundial para uno, la otra mitad de la pantalla sigue al coche que se haya **marcado** antes de empezar. Si nadie toca nada en el título, arranca una demostración.

![A dos](../imagenes/dos.gif)

## Los mandos

| | Jugador 1 | Jugador 2 |
|---|---|---|
| Volante | izquierda y derecha | F y G |
| Acelerar | espacio, o botón 1 | X, o botón 1 |
| Frenar | SHIFT, o botón 2 | Z, o botón 2 |
| Nitro | arriba | T |

En la pantalla del nombre, ESC cambia de hiragana a katakana y a letras (`cambia_letrero`, b00:5369).

## El ajuste

![El ajuste](../imagenes/ajuste.gif)

Diez puntos a repartir, cinco como mucho en cada cosa (`pon_ajuste`, b08:8C5E):

- **SPEED**: la velocidad máxima del piloto, menos 15 km/h, más 5 por cada punto. Con tres se queda igual.
- **Dirección**: lo que se desplaza el coche en cada paso.
- **Neumáticos**: cada punto los hace durar más.
- **Nitro**: cada punto alarga el empujón.

## El panel

![Boxes](../imagenes/boxes.gif)

**S** es la velocidad; **F**, la gasolina; **B**, la carrocería; **E**, **T** y **B**, el desgaste de motor, neumáticos y frenos, en verde, amarillo o rojo; y **N**, los nitros que quedan, ocho al salir.

- Sin gasolina el coche se va parando. Sin carrocería se queda fuera.
- **Motor**: se gasta al ir a tope y con cada nitro. Muy gastado, no pasa de 255 km/h; casi roto, de 180 (`acelera_tope`, b08:8D23).
- **Neumáticos**: muy gastados, el coche empieza a irse solo a los lados (`pierde_control`, b0B:7A98).
- **Frenos**: rotos, responden una de cada seis veces (`freno`, b0B:7A53).

Para arreglarlo hay que entrar en un **área de servicio**: se anuncia con la P azul y se abre por la izquierda. Al meterse en el carril conduce el juego, que repasa los seis trabajos por orden (`boxes`, b08:9891).

## El nitro

![Nitro](../imagenes/nitro.gif)

Suma velocidad de 10 en 10, hasta **40 km/h** por encima de lo que se lleve. Cuando se acaba, baja de uno en uno (`nitro_sigue`, b08:8CEA).

## Lo que hay en la carretera

| | |
|---|---|
| ![Tráfico](../imagenes/trafico.gif) | ![Charco de aceite](../imagenes/charco_aceite.gif) |
| tráfico: camiones y cuatro turismos distintos | charcos de aceite... |
| ![Meta](../imagenes/meta.gif) | ![Charco de agua](../imagenes/charco_agua.gif) |
| la meta | ...y de agua |

Hay turismos que cambian de carril. Cada golpe quita un punto de carrocería y, a veces, castiga los frenos (`golpe`, b08:9821).

## Los puntos

9, 6, 4, 3, 2 y 1 para los seis primeros. Como en el Mundial de verdad de 1990, **solo cuentan los once mejores resultados** (`mundial_suma_e6`, b1F:7AB8).

| | | |
|---|---|---|
| ![Resultado](../imagenes/pantallas/gana1.png) | ![Mejora](../imagenes/pantallas/aviso3.png) | ![Aviso](../imagenes/pantallas/aviso4.png) |
| la carrera | «Desde la próxima carrera, el rendimiento de los neumáticos va a mejorar» | «En las ocho carreras de la segunda mitad, si no puntúas se acaba la partida» |

**Las mejoras.** Ganar da cuatro puntos de mejora, quedar del segundo al sexto dos, y acabar uno. Al pasar cada listón mejora algo, por este orden: neumáticos, dirección, velocidad. La tercera mejora es siempre la misma: **el motor deja de gastarse**. A los equipos flojos les hacen falta menos puntos que a Flora y a Kanda.

**Desde la novena carrera** hay que ir entre los seis primeros del Mundial. Si no:

![Fin de la partida](../imagenes/gameover.gif)
