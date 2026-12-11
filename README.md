# Gorby no Pipeline Daisakusen - disassembly

*(También [en castellano](README.es.md).)*

The disassembly of **Gorby no Pipeline Daisakusen** (Compile / Tokuma Shoten, 1991) for the MSX2: one 720 KB disk
with no files, read by sectors by the same loader as Compile's Puyo Puyo.

- The **14 modules** reassemble byte for byte, and from them the **whole disk** is rebuilt (`make verify`, sha1).
- **7,035 instructions**, 51.3% commented; 763 routines and none left thin; no byte unidentified.
- Every picture comes from unpacking the disk's graphics with our own code and repeating the game's copy
  commands; the GIFs are games played by our bot in our own emulator (`tools/maquina.py`), which is also used to
  check everything.
- The music, in its three versions (PSG, MSX-MUSIC, MSX-AUDIO), comes from running the disk's own sound engine
  and synthesizing the chips with our own code, and is checked against the game.

## The pages

- [The game](docs/THE-GAME.md) · [The music](docs/THE-MUSIC.md) · [The pictures](docs/THE-PICTURES.md)
- [Curiosities](docs/CURIOSITIES.md)
- [Under the hood](docs/UNDER-THE-HOOD.md)

## Rebuilding it

The disk image is not distributed. Put yours in the root as `gorby.dsk` (sha1
`b42d7acbf3c7b563eb4b56ab314d59e81438fe83`) and run `make`. Details in
[Under the hood](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to Compile, Tokuma Shoten and their rights holders. The licence in `LICENSE` covers only the
tools, comments, analysis and documentation here.
