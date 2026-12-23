# F1 Douchuuki - commented disassembly

*(También [en castellano](README.es.md).)*

The commented disassembly of **F1 Dōchūki** (F1道中記, Namcot, 1990) for the MSX2: a 720 KB floppy disk without files.

- **100%** of the disk explained: 34,148 bytes of code and 359,580 of named data; the rest are empty sectors.
- **47.9%** of the instructions commented, 2,177 routines and labels.
- The 55 modules give back the dump **byte for byte** (`make verify`).
- All 16 circuits in full: [THE CIRCUITS](docs/THE-CIRCUITS.md). The 24 drivers and their joke names: [THE CARS](docs/THE-CARS.md).
- Everything in Japanese, translated: [THE TEXTS](docs/THE-TEXTS.md).
- The screens of a shogi game left on the disk and a sentence said twice: [SECRETS](docs/SECRETS.md).

The website: <https://antxiko.github.io/F1Douchuuki-disassembly/>
(in Spanish: <https://antxiko.github.io/F1Douchuuki-disassembly/es/>).

## Rebuilding it

The disk is not distributed. Put yours in the root as `f1douchuuki.dsk` (sha1 `f892df4f...`) and run `make`. Details in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal notice

The game belongs to Namco (Bandai Namco) and its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation found here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
