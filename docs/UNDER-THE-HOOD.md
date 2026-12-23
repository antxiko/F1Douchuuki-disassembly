# Under the hood

| | |
|---|---|
| Medium | 720 KB floppy disk, without files |
| Code | 34,148 bytes |
| Data | 359,580 bytes |
| Instructions | 17,836, 8,546 of them commented (47.9%) |
| Routines and labels | 2,177 |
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
