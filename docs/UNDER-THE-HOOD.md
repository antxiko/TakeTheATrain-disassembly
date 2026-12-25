# Under the hood

## Half the game is in BASIC

The main program is **340 lines of BASIC**, the language that comes with the MSX. They are in [src/atrain.bas](https://github.com/antxiko/TakeTheATrain-disassembly/blob/main/src/atrain.bas), just as they are in the cartridge. For what has to go fast, the BASIC calls machine code routines.

On switching on, the cartridge copies everything to memory and **restarts the computer**. Then the MSX finds the program and starts it as if you had typed it yourself.

## Rebuilding the ROM

The image is not distributed. With yours in the root as `atrain.rom` (131,072 bytes, sha1 `5fd07ed5b7c0492d42ed91a54a0fe80ce6e4e40d`):

    make comprueba    # the sha256 of the dump
    make              # the listings, the byte for byte rebuild and the checks
    make test         # the tests (the ones on the game need gcc and the ROM of an MSX2)
    make web          # the pages, with Jekyll

`python tools/partida.py repite` plays the winning game in front of you.

## The figures

| | |
|---|---|
| bytes | 131,072 |
| of them, machine code | 17,761 |
| and data, with the BASIC | 113,311 |
| unidentified bytes | 0 |
| instructions | 7,840 |
| commented instructions | 3,937 (50.2%) |
| routines and labels | 984 |

**The map, compared** with the one the cartridge paints on the 249 rows that can be seen: 0 dots differ. Everything is measured on our emulator, not on a real MSX. The prices of track and stations were read in the program.

## The battery

It keeps a single game, with **Q**. Of the map it only saves the 3,143 squares that can change. **There are nine bytes to spare.**

## Who made it

The title says **Artdink**, and below it, **Pony Canyon**. Not one person, nor the year: 1989 is the one in the openMSX database.

According to the [Japanese Wikipedia](https://ja.wikipedia.org/wiki/A%E5%88%97%E8%BB%8A%E3%81%A7%E8%A1%8C%E3%81%93%E3%81%86_%281985%E5%B9%B4%E3%81%AE%E3%82%B3%E3%83%B3%E3%83%94%E3%83%A5%E3%83%BC%E3%82%BF%E3%82%B2%E3%83%BC%E3%83%A0%29), the original game is from **1985**, by Artdink. It was directed and programmed by **Tatsuro Nagahama** (永浜達郎; the reading of the name is ours). "The residence" and "the country house" also come from there: the cartridge does not name them.

## The other copies

There are **two English translations** by an amateur, "Django". They only change the texts, and one of them a few letters. The ones here are ours.
