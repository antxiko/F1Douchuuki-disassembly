"""La prosa de la web en ingles."""
EN = {}
EN["THE-GAME"] = """# The game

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
"""

EN["THE-CIRCUITS"] = """# The circuits

![The list](imagenes/lista.gif)

The 16 circuits are real roads, from island to island and from one end of Japan to the other. The stops on each one are its service areas.

The pictures on this page were drawn by the game's own routine, running through each whole circuit without cars or panel. Read them **from bottom to top and from left to right**: the start is at the bottom left. **Click to open them at full size.**

## The calendar

{{CALENDARIO}}

The table is `calendario`, at 0x89FD in module 08.

{{CIRCUITOS}}
"""

EN["THE-CARS"] = """# The cars

![Choosing a team](imagenes/equipos.gif)

Twelve teams, two drivers each. You do not choose the driver: it is a coin toss (`equipo_ya`, b00:5AAB).

{{COCHES}}

**GAS.C** is how long the fuel lasts, **PIT.T** how fast repairs are and **B.D** how many knocks the bodywork takes. All three count in the race (`ficha_piloto7`, b08:95DB).

**SPEED is for show.** It is displayed on the screen and nothing else uses it: the top speed depends on the driver, not the car, and sits in another table (`maximas`, at 0x9611 in module 08).

## From above

![All twelve, from above](imagenes/coches_arriba.png)

## The drivers

The names are everyday words that sound like the drivers of 1990. The matching is ours: the game does not spell it out.

{{PILOTOS}}

The "Shift" column is the speed up to which they accelerate harder.

## The teams

{{EQUIPOS}}

## A push for the rivals

After each race the game looks up a list for that race and raises by **5 km/h the top speed** of any rival on it (`empuje_e6`, b1F:7AE5). The raise lasts for the rest of the season.
"""

EN["THE-GRAPHICS"] = """# The graphics

## The nine full-screen pictures

Each one is 256 × 192 pixels in 16 colours, compressed into two modules. In the same modules, after the drawing, sits the program that runs that screen.

| | |
|---|---|
| ![The cars](imagenes/estampa0.png) | ![The podium](imagenes/estampa1.png) |
| 0: while the races load | 1: the podium, after the last race |
| ![Testing](imagenes/estampa2.png) | ![Taro](imagenes/estampa3.png) |
| 2: TESTING completed | 3: Taro, when you lose |
| ![Points](imagenes/estampa4.png) | ![Leader](imagenes/estampa5.png) |
| 4: second to sixth in the season | 5: first in the season |
| ![Results](imagenes/estampa6.png) | ![Final](imagenes/estampa7.png) |
| 6: the results | 7: the final standings |
| ![Two players](imagenes/estampa8.png) | |
| 8: the awards, with two players | |

## The title

![The logo](imagenes/logotipo.png)

道中記 (dōchūki) is a travel diary.

## Traffic and slicks

![Traffic](imagenes/trafico.png)

The lorry comes in two halves; then the four cars, and the slicks of oil and water.

## The scenery

| | |
|---|---|
| ![Country](imagenes/pantallas/campo.png) | ![Sea](imagenes/pantallas/mar.png) |
| ![Dark](imagenes/pantallas/oscuro.png) | ![Snow](imagenes/pantallas/nieve.png) |

The drawings are always the same; the palette changes. There are three: the normal one, a darker one and one with snow, used by the three northern circuits (`pista_paleta`, at 0x7790 in module 0B).

## The letters

![The letters](imagenes/letras_menus.png)

The race carries its own copy in module 09.
"""

EN["THE-TEXTS"] = """# The texts

Everything the game says in Japanese, read from the disk. The women's lines are stored with katakana and hiragana swapped; here they appear as they do on screen.

## The menus

{{MENUS}}

![The name](imagenes/pantallas/nombre.png) ![Katakana](imagenes/pantallas/nombre_katakana.png) ![Letters](imagenes/pantallas/nombre_letras.png)

## After testing

{{PRUEBA}}

![Testing](imagenes/pantallas/prueba1.png)

## Between races

The advice is random, and not very kind. **Final Lap** is Namco's own Formula 1 arcade game.

{{CHICA}}

| | |
|---|---|
| ![Congratulations](imagenes/pantallas/gana2.png) | ![Too bad](imagenes/pantallas/pierde3.png) |

## At the end of the season

{{FINAL}}

![Champion](imagenes/pantallas/final2.png)

## The towns

{{POBLACIONES}}

"GOAL", "PIT IN" and the panel labels are in English. In the list of pit jobs, the brakes are spelled **BREAK**.
"""

EN["THE-SOUND"] = """# The sound

Six tunes in four modules, each with its own copy of the same engine. With MSX-MUSIC they play on seven voices; without it, on the PSG's three. Here each one plays twice in full, taken from running the disk's own engine.

{{MUSICAS}}

## During the race

With MSX-MUSIC there is music and, on the PSG, the engines. **Without it there is no music during the race**: only engines (`s_toca_fm`, b03:A012).

<audio controls src="audio/motores.mp3"></audio>

The pitch of the engine is the speed: the period sent to the PSG is 1,200 minus four times the km/h. Player 1 sounds on channel A and the other car on B (`motor`, b03:A015).

| Red light | Green light |
|---|---|
| <audio controls src="audio/sonido_rojo_psg.mp3"></audio> | <audio controls src="audio/sonido_verde_psg.mp3"></audio> |

## The one that never plays

Module 07 carries another version of the tune in 06, with 159 different bytes. Nobody loads it. This is that score played on the engine from 06:

| MSX-MUSIC | PSG |
|---|---|
| <audio controls src="audio/sonido_07_0_music.mp3"></audio> | <audio controls src="audio/sonido_07_0_psg.mp3"></audio> |
"""

EN["SECRETS"] = """# Secrets and leftovers

## A shogi game on the disk

The game's last picture ends on sector 591. On sectors 720 to 904, which nobody reads, there is this:

[![棋太平](imagenes/shogi_titulo.png)](imagenes/shogi_titulo.png)

**棋太平** (Kitaihei) is a shogi program by the company S.P.S. The screen measures 640 × 400 pixels at one bit each, a format no MSX can show. The last three lines are missing, because another one was written on top:

[![The horse](imagenes/shogi_caballo.png)](imagenes/shogi_caballo.png)

The same place in winter, with the tree bare, the rider on the ground and the horse wearing sunglasses, with a cigar and a seal reading **禁**, "forbidden". We do not know when it appeared.

With them came some dot tables and an 8 × 16 font that includes the kanji numbers used to write down shogi moves:

![The letters](imagenes/shogi_letras.png)

A few sectors later there is the end of a text file: `S MASTER_DISK`. The likeliest explanation is that Namcot recorded the game on a used disk. How another company's program got there, we do not know.

## Said twice

With two players, once there is nothing else left to improve, the nitro improves. The sentence should be "from the next race on, **the nitro performance**, will improve". What comes out is this:

![The bug](imagenes/pantallas/dos3.png)

"From the next race on **from the next race on**, will improve". Each upgrade returns the number of its message, and the nitro one returns 0 instead of 1 (`mejora_nitro_e8`, b23:7B56). The upgrade itself does work. The nitro message is on the disk, repeated in four modules, and never appears.

## Taro cheats

The player in the demonstration is called **たろすけ**, Tarosuke. He is the doll who cries when you lose: his overalls say TARO. The game lets you share out ten set-up points; he starts with **thirteen**, 5, 5 and 3 (`t_taro_e0`, at 0x7F46 in module 13).

## The sound engine nobody loads

Module 07 is a newer version of the engine: ten voices instead of seven, separate effects, slides and tremolo. Nothing asks for it, and if something did it would not sound right: the volumes, instruments and envelopes it looks for at 0xD818, 0xD918 and 0xD93A are not on the disk. Code from another program sits in their place.

## Road pieces no circuit uses

![Unused pieces](imagenes/tramos_sin_uso.png)

Of the 50 pieces the circuits are built from, eight appear in none of them: lay-bys and widenings on a two-lane road. To see them, we put them by hand into a circuit's list.

## Leftovers from a PC-98

The boot sector, the end of several modules and the space behind almost every full-screen picture hold **8086 code**, the processor in the PC-98, with calls to MS-DOS. They are pieces of whatever was in the memory of the machine used to prepare the disk. The boot sector also keeps a routine that searched for RAM and was retired by jumping over it.

## Two spare copies

Module 0E is identical to 09, and the start of 0F is almost the same as its end: four bytes differ. Nobody reads them.

## The crack that is not one

There are dumps around signed by a group. All they change is the "1990 NAMCO" line: the game **has no protection**.
"""

EN["UNDER-THE-HOOD"] = """# Under the hood

| | |
|---|---|
| Medium | 720 KB floppy disk, without files |
| Code | %CODIGO% bytes |
| Data | %DATOS% bytes |
| Instructions | %INSTRUCCIONES%, %COMENTARIOS% of them commented (%DENSIDAD%%) |
| Routines and labels | %RUTINAS% |
| Unexplained | 0 bytes |

## The disk

It boots twice: sector 0 reads sector 1438, which copies itself over the first one and reads the program's 32 KB, from sector 16. From then on everything goes by **8 KB modules**: module n starts at sector 16 + 16 × n (`lee_modulo`, b02:C0C5). If a read fails, it is repeated until it works.

| Modules | What they are | Where |
|---|---|---|
| 00 and 01 | title and menus | 0x4000 |
| 02 | what always stays: disk, controls and names | 0xC000 |
| 03 to 07 | sound engine and music | 0xA000 |
| 08 | the race | 0x8000 |
| 09 to 0B | sprites, tiles and road routines | 0x4000 and 0x6000 |
| 0C and 0D | the 16 circuits | to VRAM |
| 0F | the traffic, and shared routines that go to 0xD100 | to VRAM |
| 10 | the cars from the side | to VRAM |
| 12 to 23 | the nine full-screen pictures and their programs | 0x4000 and 0x6000 |

The menus and the race take turns in memory. When it ends, the race reads the menus back from the disk (`fin_carrera`, b48:D486).

## How the road is drawn

A circuit is a list of triplets: **piece**, **X** and **how many times**. There are 50 pieces, of 2 to 12 rows; each row has a type, and each type is made of parts (`pinta_pista`, b48:D17C). The Okinawa one takes 744 bytes, for a road of more than 56,000 pixels.

The screen is SCREEN 4 with two pages. There are two windows of 12 × 23 tiles, and only the drawings needed for what is in view are sent to VRAM (`tercio_dibujos`, b0B:6F0E).

When there are more than 16 double sprites, the interrupt shows half of them on one frame and the other half on the next (`int_carrera`, b08:8833).

## A jump into the middle of an instruction

In `gp_resultados` (b08:81CD) there is a `jr c` that lands inside `ld hl,040Eh`. The last two bytes of that instruction, 0E 04, are `ld c,4`: the picture to show. It saves a jump.

## Rebuilding it

With the disk in the folder as `f1douchuuki.dsk` (SHA-1 `f892df4f43cfadbff44ea2863d91051fc1a8d51c`), `make` traces the code, writes the listings, assembles them and checks that the same disk comes out byte for byte.

The code is on [GitHub](https://github.com/antxiko/F1Douchuuki-disassembly).
"""
