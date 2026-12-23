# The sound

Six tunes in four modules, each with its own copy of the same engine. With MSX-MUSIC they play on seven voices; without it, on the PSG's three. Here each one plays twice in full, taken from running the disk's own engine.

| Module | When it plays | MSX-MUSIC | PSG |
|---|---|---|---|
| 03 | The title; and races in the normal colours, with MSX-MUSIC | <audio controls src="audio/sonido_03_0_music.mp3"></audio> | <audio controls src="audio/sonido_03_0_psg.mp3"></audio> |
| 03 | Setting up the car | <audio controls src="audio/sonido_03_1_music.mp3"></audio> | <audio controls src="audio/sonido_03_1_psg.mp3"></audio> |
| 04 | Entering your name; and dark or snowy races, with MSX-MUSIC | <audio controls src="audio/sonido_04_0_music.mp3"></audio> | <audio controls src="audio/sonido_04_0_psg.mp3"></audio> |
| 04 | The list of circuits | <audio controls src="audio/sonido_04_1_music.mp3"></audio> | <audio controls src="audio/sonido_04_1_psg.mp3"></audio> |
| 05 | Choosing a team; the results when you do not reach the finish, and the ending | <audio controls src="audio/sonido_05_0_music.mp3"></audio> | <audio controls src="audio/sonido_05_0_psg.mp3"></audio> |
| 06 | Choosing who to mark; the results when you reach the finish | <audio controls src="audio/sonido_06_0_music.mp3"></audio> | <audio controls src="audio/sonido_06_0_psg.mp3"></audio> |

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
