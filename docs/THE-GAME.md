# The game

![The title](imagenes/titulo.gif)

A Formula 1 championship on the motorways of Japan. It is seen from above on a split screen, and the road is open to traffic: besides the eight racing cars there are lorries and family cars.

![The start](imagenes/salida.gif)

| Mode | What it is |
|---|---|
| **1P F-1 TESTING** | a single race on any circuit |
| **1P F-1 GP** | the season: 16 races against seven rivals |
| **2P F-1 GP(VS)** | the season for two people at once |

In the one-player season, the other half of the screen follows the car you **marked** before starting. If nobody touches anything on the title, a demonstration begins.

![Two players](imagenes/dos.gif)

## Controls

| | Player 1 | Player 2 |
|---|---|---|
| Steering | left and right | F and G |
| Accelerate | space, or button 1 | X, or button 1 |
| Brake | SHIFT, or button 2 | Z, or button 2 |
| Nitro | up | T |

On the name screen, ESC switches from hiragana to katakana to letters (`cambia_letrero`, b00:5369).

## Setting up

![Setting up](imagenes/ajuste.gif)

Ten points to share out, five at most on each item (`pon_ajuste`, b08:8C5E):

- **SPEED**: the driver's top speed, minus 15 km/h, plus 5 for each point. Three points leave it as it was.
- **Steering**: how far the car moves sideways on each step.
- **Tyres**: each point makes them last longer.
- **Nitro**: each point lengthens the boost.

## The panel

![Pits](imagenes/boxes.gif)

**S** is the speed; **F**, fuel; **B**, bodywork; **E**, **T** and **B**, the wear on engine, tyres and brakes, in green, yellow or red; and **N**, the nitros left, eight at the start.

- Out of fuel, the car rolls to a stop. Out of bodywork, it is out of the race.
- **Engine**: it wears at top speed and with every nitro. Badly worn, it will not pass 255 km/h; nearly broken, 180 (`acelera_tope`, b08:8D23).
- **Tyres**: badly worn, the car starts to wander by itself (`pierde_control`, b0B:7A98).
- **Brakes**: once broken, they respond one time in six (`freno`, b0B:7A53).

To fix any of it, pull into a **service area**: a blue P announces it and it opens on the left. Once in the lane the game takes the wheel and goes through the six jobs in order (`boxes`, b08:9891).

## Nitro

![Nitro](imagenes/nitro.gif)

It adds speed in steps of 10, up to **40 km/h** above whatever you are doing. When it runs out it drops one by one (`nitro_sigue`, b08:8CEA).

## What is on the road

| | |
|---|---|
| ![Traffic](imagenes/trafico.gif) | ![Oil slick](imagenes/charco_aceite.gif) |
| traffic: lorries and four kinds of car | oil slicks... |
| ![Finish](imagenes/meta.gif) | ![Puddle](imagenes/charco_agua.gif) |
| the finish line | ...and puddles |

Some cars change lanes. Every knock takes a point of bodywork and sometimes hurts the brakes (`golpe`, b08:9821).

## Points

9, 6, 4, 3, 2 and 1 for the first six. As in the real 1990 championship, **only the best eleven results count** (`mundial_suma_e6`, b1F:7AB8).

| | | |
|---|---|---|
| ![Result](imagenes/pantallas/gana1.png) | ![Upgrade](imagenes/pantallas/aviso3.png) | ![Warning](imagenes/pantallas/aviso4.png) |
| the race | "From the next race on, the tyre performance will improve" | "In the eight races of the second half, not scoring means game over" |

**Upgrades.** Winning gives four upgrade points, second to sixth place two, and finishing one. Each time you pass a mark something improves, in this order: tyres, steering, speed. The third upgrade is always the same: **the engine stops wearing**. The weaker teams need fewer points than Flora and Kanda.

**From the ninth race on** you must be in the top six of the season. If not:

![Game over](imagenes/gameover.gif)
