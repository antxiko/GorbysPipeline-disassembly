# The music

The resident program carries Compile's **sound engine** (prog2, the same as in Puyo Puyo), which runs every frame
from the game's interrupt, and block 2 carries **all the music and effects** (SDDAT.DAT on the development disk),
loaded at 0x8000 with its header there: 24 sounds. Every tune has **three versions**:

- **PSG**, the sound chip of every MSX;
- **MSX-MUSIC** (the YM2413, FM);
- **MSX-AUDIO** (the Y8950, FM with ADPCM).

At boot m01:4941 looks for the FM chips and the engine plays on what it finds.

## How they were made

Nothing comes from recording an emulator. Our Z80 runs **the disk's engine** with the disk's music block
(tools/sonido.py) and notes what it writes to the chips every frame; a synthesizer of our own for the three chips
(tools/fmsynth.c, the one checked against openMSX for Puyo Puyo) turns that into sound.

And it was checked against the game itself (tools/coteja_musica.py): the whole game runs in our emulator, played
by the bot, and every time it asks for a tune, what it writes to the PSG frame by frame is compared with what the
engine alone writes. The effects are skipped (they would cut the stage tunes every few frames) and each stage is started directly with a trap on the return of m01:4110. **Every tune the game plays is equal frame by frame**: the title (3,044 frames, a whole loop), the nine stages (each a whole loop), STAGE CLEAR (433) and GAME OVER (152). Our emulator has no FM chip, so the check is of the PSG; the MSX-MUSIC and MSX-AUDIO versions come from the same engine with the chip switched on. 0x0B and 0x0E are never asked for, so they could only be run with the engine alone.

Each MP3 has the intro, one whole loop and another one fading out; the ones that do not loop, to the end. The
times are of the intro and one loop.

## The fourteen

Sounds 1 to 0x0E of the engine's table. 0x0F points to the same place as 0x0E, and from 0x10 on they are the
effects (turning, landing, the water, the board rising, the fireworks...), which are not here.

### The title (0:50)

Sound 1: the title, until space or SHIFT is pressed (m01:40B5).

PSG:
<audio controls preload="none" src="audio/sonido_01_psg.mp3?v=5a0fe91c"></audio>

MSX-MUSIC:
<audio controls preload="none" src="audio/sonido_01_music.mp3?v=ae1f7e41"></audio>

MSX-AUDIO:
<audio controls preload="none" src="audio/sonido_01_audio.mp3?v=d8c09b2e"></audio>

### Stage 1 (0:34)

Sound 2: stage 1, after GET READY (m01:41AA: the stage + 1).

PSG:
<audio controls preload="none" src="audio/sonido_02_psg.mp3?v=743fe184"></audio>

MSX-MUSIC:
<audio controls preload="none" src="audio/sonido_02_music.mp3?v=8b48ff84"></audio>

MSX-AUDIO:
<audio controls preload="none" src="audio/sonido_02_audio.mp3?v=f21457f8"></audio>

### Stage 2 (0:46)

Sound 3: stage 2, after GET READY (m01:41AA: the stage + 1).

PSG:
<audio controls preload="none" src="audio/sonido_03_psg.mp3?v=79773446"></audio>

MSX-MUSIC:
<audio controls preload="none" src="audio/sonido_03_music.mp3?v=7d465cb3"></audio>

MSX-AUDIO:
<audio controls preload="none" src="audio/sonido_03_audio.mp3?v=70609aaf"></audio>

### Stage 3 (1:11)

Sound 4: stage 3, after GET READY (m01:41AA: the stage + 1).

PSG:
<audio controls preload="none" src="audio/sonido_04_psg.mp3?v=3beadbe4"></audio>

MSX-MUSIC:
<audio controls preload="none" src="audio/sonido_04_music.mp3?v=5313edd3"></audio>

MSX-AUDIO:
<audio controls preload="none" src="audio/sonido_04_audio.mp3?v=5005bbc1"></audio>

### Stage 4 (0:31)

Sound 5: stage 4, after GET READY (m01:41AA: the stage + 1).

PSG:
<audio controls preload="none" src="audio/sonido_05_psg.mp3?v=cd34e444"></audio>

MSX-MUSIC:
<audio controls preload="none" src="audio/sonido_05_music.mp3?v=a13bd22b"></audio>

MSX-AUDIO:
<audio controls preload="none" src="audio/sonido_05_audio.mp3?v=7c1520c8"></audio>

### Stage 5 (0:33)

Sound 6: stage 5, after GET READY (m01:41AA: the stage + 1).

PSG:
<audio controls preload="none" src="audio/sonido_06_psg.mp3?v=00c0dd89"></audio>

MSX-MUSIC:
<audio controls preload="none" src="audio/sonido_06_music.mp3?v=87554c86"></audio>

MSX-AUDIO:
<audio controls preload="none" src="audio/sonido_06_audio.mp3?v=6cc079f8"></audio>

### Stage 6 (0:22)

Sound 7: stage 6, after GET READY (m01:41AA: the stage + 1).

PSG:
<audio controls preload="none" src="audio/sonido_07_psg.mp3?v=679306fa"></audio>

MSX-MUSIC:
<audio controls preload="none" src="audio/sonido_07_music.mp3?v=8ac886c9"></audio>

MSX-AUDIO:
<audio controls preload="none" src="audio/sonido_07_audio.mp3?v=6d49d1b5"></audio>

### Stage 7 (0:15)

Sound 8: stage 7, after GET READY (m01:41AA: the stage + 1).

PSG:
<audio controls preload="none" src="audio/sonido_08_psg.mp3?v=afb62ebd"></audio>

MSX-MUSIC:
<audio controls preload="none" src="audio/sonido_08_music.mp3?v=e19bfe81"></audio>

MSX-AUDIO:
<audio controls preload="none" src="audio/sonido_08_audio.mp3?v=7769935a"></audio>

### Stage 8 (0:41)

Sound 9: stage 8, after GET READY (m01:41AA: the stage + 1).

PSG:
<audio controls preload="none" src="audio/sonido_09_psg.mp3?v=56b03b78"></audio>

MSX-MUSIC:
<audio controls preload="none" src="audio/sonido_09_music.mp3?v=3fd3668e"></audio>

MSX-AUDIO:
<audio controls preload="none" src="audio/sonido_09_audio.mp3?v=1bdb3dec"></audio>

### Stage 9 (0:24)

Sound 10: stage 9, after GET READY (m01:41AA: the stage + 1).

PSG:
<audio controls preload="none" src="audio/sonido_0a_psg.mp3?v=15de9c54"></audio>

MSX-MUSIC:
<audio controls preload="none" src="audio/sonido_0a_music.mp3?v=f2bae67c"></audio>

MSX-AUDIO:
<audio controls preload="none" src="audio/sonido_0a_audio.mp3?v=99f4c500"></audio>

### Never asked for (0:06)

Sound 0x0B: a tune that no code in the game asks for.

PSG:
<audio controls preload="none" src="audio/sonido_0b_psg.mp3?v=43e6dd25"></audio>

MSX-MUSIC:
<audio controls preload="none" src="audio/sonido_0b_music.mp3?v=5a551099"></audio>

MSX-AUDIO:
<audio controls preload="none" src="audio/sonido_0b_audio.mp3?v=89ae7c34"></audio>

### Stage clear (0:07)

Sound 0x0C: STAGE CLEAR, while the girl dances (m01:5FC8).

PSG:
<audio controls preload="none" src="audio/sonido_0c_psg.mp3?v=991a7a33"></audio>

MSX-MUSIC:
<audio controls preload="none" src="audio/sonido_0c_music.mp3?v=c4e57980"></audio>

MSX-AUDIO:
<audio controls preload="none" src="audio/sonido_0c_audio.mp3?v=350c3f0c"></audio>

### Game over (0:03)

Sound 0x0D: GAME OVER (m01:5EBA).

PSG:
<audio controls preload="none" src="audio/sonido_0d_psg.mp3?v=3dd16967"></audio>

MSX-MUSIC:
<audio controls preload="none" src="audio/sonido_0d_music.mp3?v=70e69d20"></audio>

MSX-AUDIO:
<audio controls preload="none" src="audio/sonido_0d_audio.mp3?v=9e5b64bb"></audio>

### Never asked for, either (0:02)

Sound 0x0E (0x0F points to the same place): nobody asks for it either.

PSG:
<audio controls preload="none" src="audio/sonido_0e_psg.mp3?v=d9e19b9a"></audio>

MSX-MUSIC:
<audio controls preload="none" src="audio/sonido_0e_music.mp3?v=68f6cbe6"></audio>

MSX-AUDIO:
<audio controls preload="none" src="audio/sonido_0e_audio.mp3?v=7ddf6c0b"></audio>
