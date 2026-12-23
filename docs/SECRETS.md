# Secrets and leftovers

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
