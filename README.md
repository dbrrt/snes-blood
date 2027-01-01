# snes-blood

A Super Nintendo emulator written in Blood, with no other language in the repository.

It has the 65C816 processor, both picture chips (all eight background modes, sprites, windows, mosaic,
colour math, hi-res and interlace), the SPC700 and its sound chip, DMA and HDMA, two controllers and save memory.

## Screenshots

Super Metroid, running in the emulator.

| | | |
| --- | --- | --- |
| ![Super Metroid title screen](docs/screenshots/super-metroid-title.png) | ![Super Metroid intro story](docs/screenshots/super-metroid-intro.png) | ![Super Metroid after the intro](docs/screenshots/super-metroid-station.png) |
| ![Super Metroid gameplay demo](docs/screenshots/super-metroid-demo-1.png) | ![Super Metroid gameplay demo](docs/screenshots/super-metroid-demo-2.png) | ![Super Metroid gameplay demo](docs/screenshots/super-metroid-demo-3.png) |

Mega Man X3, which uses the Cx4 chip.

| | | |
| --- | --- | --- |
| ![Mega Man X3 title screen](docs/screenshots/mega-man-x3-title.png) | ![Mega Man X3 intro story](docs/screenshots/mega-man-x3-intro.png) | ![Mega Man X3 intro story](docs/screenshots/mega-man-x3-hunters.png) |
| ![Mega Man X3 opening stage](docs/screenshots/mega-man-x3-stage-1.png) | ![Mega Man X3 opening stage](docs/screenshots/mega-man-x3-stage-2.png) | ![Mega Man X3 opening stage](docs/screenshots/mega-man-x3-stage-3.png) |

## Play

Needs macOS, and the Blood toolchain on `PATH` (built with v0.0.28). Bring your own game files.

```sh
just play                    # choose the game in a file dialog
just play path/to/game.sfc
```

| Key | Button | Key | Button |
| --- | --- | --- | --- |
| Arrows | D-pad | Q, W | L, R |
| X, Z | A, B | Enter | Start |
| S, A | X, Y | Backspace | Select |

Save memory is kept in a `.srm` file next to the game. It is written about once a second when it changes,
and when the window closes.

## Without a window

```sh
just run path/to/game.sfc --frames 600 --shot picture.ppm --sound sound.wav --hold start
```

`--hold` presses the buttons during the second half of every second.

## Layout

| Folder | What it does |
| --- | --- |
| `src/cart` | Finds the game header and the memory layout |
| `src/cpu` | 65C816 |
| `src/ppu` | Pictures |
| `src/apu` | SPC700 and sound chip |
| `src/gsu` | Super FX (MARIO / GSU) coprocessor |
| `src/cx4` | Cx4 coprocessor (Mega Man X2 and X3) |
| `src/machine` | Memory map, DMA, interrupts and timing |
| `src/host` | Window, keys and live sound |
| `src/cli` | The two programs |

## Limits

- Games with extra chips other than Super FX and Cx4 (SA-1, DSP-1 and others) are not supported.
- The second controller works in the machine but has no keys.
- There is no reset key, save state or fast forward.
- Live sound uses OpenAL, set up for macOS only.
