# Under the hood

## Rebuilding the disk

    make verify     # reassembles the 14 modules with pasmo and rebuilds the whole disk, compared by sha1
    make test       # tests/: the decoders and the screens against the game run in our emulator

You need the disk image, which is not distributed, in the root as `gorby.dsk`, with this sha1:

    b42d7acbf3c7b563eb4b56ab314d59e81438fe83

It is the dump that collections name «Gorby no Pipeline Daisakusen (1991)(Tokuma Shoten)(JP)(en)[a]», 737,280
bytes. `tools/rehace_dsk.py` puts the disk together from the 14 reassembled modules and the formatting filler
(0xE5): it comes out identical byte for byte.

## A disk without files

The disk has the MSX-DOS FAT, but **the directory is empty**: the game reads sectors by number. The FAT is only
there so that MSX-DOS does not write over the game: it marks sectors 14-17 and 160-1439 as bad.

- **Sector 0, the boot.** The disk ROM loads it at 0xC000 and calls 0xC01E. It writes «Loading PIPELINE», reads
  31 sectors from sector 1408 to 0x0100 and jumps there. It is the same as Puyo Puyo's except for the name.
- **The resident program** (0x0100-0x20FF) stays in memory the whole game: block loading, the routines the
  program calls at 0xC000 (ram) and the **sound engine** (prog2). Up to 0x1FA8 it is byte for byte Puyo Puyo's.
- **The blocks.** The disk is read in blocks of 32 sectors (16 KB): block N starts at sector 32 x N and prog:0478
  reads it to 0x8000. Block 1 is the program, copied to 0x4000; block 2 is the music, which stays at 0x8000;
  blocks 3 to 9 are graphics, unpacked into video memory. After the end of each block, zeros to the end of its
  sector, and then 0xE5.
- At boot the game reads only sector 0, the 31 resident sectors and blocks 1 to 9 (measured). Sectors 14-17 keep
  the file list of the development disk ([Curiosities](CURIOSITIES.html)); the rest is filler.

## The 14 modules

| module | sectors | runs at | bytes | what it is |
|---|---|---|---|---|
| arr | 0 | 0xC000 | 512 | the boot |
| sis | 1-31 | | 15,872 | the FAT, the empty directory and the development file list |
| m01 | 32-53 | 0x4000 | 11,264 | **the whole game** (GOL.COM) |
| d02 | 64-81 | 0x8000 | 9,216 | the music and effects (SDDAT.DAT) |
| d03 | 96-114 | 0x8000 | 9,728 | the game screen, page 0 (GMM.CND) |
| d04 | 128-156 | 0x8000 | 14,848 | the title, page 1 (TIT.CND) |
| d05 | 160-179 | 0x8000 | 10,240 | the map, page 2 (MAP.CND) |
| d06 | 192-214 | 0x8000 | 11,776 | the record table, page 3 (RE.CND) |
| d07 | 224-248 | 0x8000 | 12,800 | the bottom of pages 1-3: the girl, letters, map pieces, cells (GMBG.CND) |
| d08 | 256-260 | 0x8000 | 2,560 | the store of sprite patterns, at 0x6000 (GMOBJA.CND) |
| d09 | 288-292 | 0x8000 | 2,560 | the credits, page 0 (TIMB.CND) |
| prog | 1408-1410 | 0x0100 | 1,132 | the resident program |
| ram | 1410-1411 | 0xC000 | 528 | its routines copied to 0xC000 |
| prog2 | 1411-1423 | 0x077C | 6,532 | the sound engine |

In all, **13,683 bytes of code** and **95,885 of data** inside the modules, and 627,712 of filler; **763
routines** and **7,035 instructions**, with 3,606 comments (51.3%). No routine is left unexplained and no byte
unidentified.

## The program

m01 is the only code module. It boots (its own interrupt in H.KEYI, the sound, the graphics), shows the credits and
the title, and then runs everything: the record table, the game, the map, the ending and NAME ENTRY.

A game is a list of **32 objects of 32 bytes** at 0xD000; every frame the loop (m01:40D7) waits for the retrace,
handles STOP, reads the keys and runs each object by its type (table m01:51B9, 24 types): the pair and the single
piece in their four states, the box, the water, the two girls, the visitors, the three special pieces and the
fireworks.

## The sound

The engine is Compile's, the same as in Puyo Puyo, and the music block has its header at 0x8000 (24 sounds). It
detects MSX-MUSIC and MSX-AUDIO (m01:4941) and plays every tune on the chips it finds; see [the music](THE-MUSIC.html).

## How everything on this site was made

- **The listing.** `tools/disco.py` cuts the disk into modules, the tracer follows the code, and `tools/mkasm.py`
  writes each listing with its notes (src/*.mano).
- **The emulator.** `tools/maquina.py`: our own Z80 and V9938 that boot the disk (trapped BIOS, BDOS sector reads,
  interrupts, video chip commands). It runs the real game: it is used **to check** everything and to record the
  GIFs.
- **The pictures.** `tools/graficos.py` unpacks the blocks; `tools/pantallas.py` and `dibujos.py` repeat the
  game's copy commands with a V9938 of our own (`tools/vdp.py`). The record table and the screen of stage 1 come
  out byte for byte equal to the emulator's.
- **The automatic player** (`tools/bot.py`) only decides keys, looking at the well as a player sees it.
- **The forced cases** (`tools/secretos.py`, and the stages, visitors and ending in `tools/gifs.py`) set a few bytes
  of memory, documented in each script, so that the game reaches what a bot game would take hours to reach.
- **The sound.** `tools/sonido.py` runs the disk's engine; `tools/fmsynth.c` synthesizes the three chips;
  `tools/coteja_musica.py` checks it against the game.
