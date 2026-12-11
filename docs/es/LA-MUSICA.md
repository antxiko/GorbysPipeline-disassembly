# La música

El programa residente lleva el **motor de sonido** de Compile (prog2, el mismo de Puyo Puyo), que corre cada
cuadro desde la interrupción del juego, y el bloque 2 lleva **todas las músicas y los efectos** (SDDAT.DAT en el
disco de desarrollo), cargado en 0x8000 con su cabecera allí: 24 sonidos. Cada música tiene **tres versiones**:

- **PSG**, el chip de sonido de todos los MSX;
- **MSX-MUSIC** (el YM2413, FM);
- **MSX-AUDIO** (el Y8950, FM con ADPCM).

Al arrancar, m01:4941 busca los chips FM y el motor toca en lo que encuentra.

## Cómo se han hecho

Nada sale de grabar un emulador. Nuestro Z80 ejecuta **el motor del disco** con el bloque de música del disco
(tools/sonido.py) y apunta lo que escribe en los chips cada cuadro; un sintetizador nuestro de los tres chips
(tools/fmsynth.c, el que se cotejó con openMSX para Puyo Puyo) lo convierte en sonido.

Y está cotejado con el propio juego (tools/coteja_musica.py): el juego entero corre en nuestro emulador, jugado por
el bot, y cada vez que pide una música, lo que escribe en el PSG cuadro a cuadro se compara con lo que escribe el
motor solo. Los efectos se saltan (cortarían las músicas de fase cada pocos cuadros) y cada fase se empieza directamente con una trampa en la vuelta de m01:4110. **Todas las músicas que toca el juego son iguales cuadro a cuadro**: el título (3.044 cuadros, una vuelta entera), las nueve fases (cada una, una vuelta entera), STAGE CLEAR (433) y GAME OVER (152). Nuestro emulador no tiene chip FM, así que el cotejo es del PSG; las versiones MSX-MUSIC y MSX-AUDIO salen del mismo motor con el chip encendido. La 0x0B y la 0x0E no las pide nunca el juego, así que solo se han podido ejecutar con el motor solo.

Cada MP3 lleva la entrada, una vuelta entera y otra que se funde; las que no dan la vuelta, hasta el final. Los
tiempos son de la entrada y una vuelta.

## Las catorce

Los sonidos 1 a 0x0E de la tabla del motor. El 0x0F apunta al mismo sitio que el 0x0E, y del 0x10 en adelante son
los efectos (girar, posarse, el agua, el tablero que sube, los fuegos...), que no están aquí.

### El título (0:50)

Sonido 1: el título, hasta que se pulsa espacio o SHIFT (m01:40B5).

PSG:
<audio controls preload="none" src="../audio/sonido_01_psg.mp3?v=5a0fe91c"></audio>

MSX-MUSIC:
<audio controls preload="none" src="../audio/sonido_01_music.mp3?v=ae1f7e41"></audio>

MSX-AUDIO:
<audio controls preload="none" src="../audio/sonido_01_audio.mp3?v=d8c09b2e"></audio>

### Fase 1 (0:34)

Sonido 2: la fase 1, tras GET READY (m01:41AA: la fase + 1).

PSG:
<audio controls preload="none" src="../audio/sonido_02_psg.mp3?v=743fe184"></audio>

MSX-MUSIC:
<audio controls preload="none" src="../audio/sonido_02_music.mp3?v=8b48ff84"></audio>

MSX-AUDIO:
<audio controls preload="none" src="../audio/sonido_02_audio.mp3?v=f21457f8"></audio>

### Fase 2 (0:46)

Sonido 3: la fase 2, tras GET READY (m01:41AA: la fase + 1).

PSG:
<audio controls preload="none" src="../audio/sonido_03_psg.mp3?v=79773446"></audio>

MSX-MUSIC:
<audio controls preload="none" src="../audio/sonido_03_music.mp3?v=7d465cb3"></audio>

MSX-AUDIO:
<audio controls preload="none" src="../audio/sonido_03_audio.mp3?v=70609aaf"></audio>

### Fase 3 (1:11)

Sonido 4: la fase 3, tras GET READY (m01:41AA: la fase + 1).

PSG:
<audio controls preload="none" src="../audio/sonido_04_psg.mp3?v=3beadbe4"></audio>

MSX-MUSIC:
<audio controls preload="none" src="../audio/sonido_04_music.mp3?v=5313edd3"></audio>

MSX-AUDIO:
<audio controls preload="none" src="../audio/sonido_04_audio.mp3?v=5005bbc1"></audio>

### Fase 4 (0:31)

Sonido 5: la fase 4, tras GET READY (m01:41AA: la fase + 1).

PSG:
<audio controls preload="none" src="../audio/sonido_05_psg.mp3?v=cd34e444"></audio>

MSX-MUSIC:
<audio controls preload="none" src="../audio/sonido_05_music.mp3?v=a13bd22b"></audio>

MSX-AUDIO:
<audio controls preload="none" src="../audio/sonido_05_audio.mp3?v=7c1520c8"></audio>

### Fase 5 (0:33)

Sonido 6: la fase 5, tras GET READY (m01:41AA: la fase + 1).

PSG:
<audio controls preload="none" src="../audio/sonido_06_psg.mp3?v=00c0dd89"></audio>

MSX-MUSIC:
<audio controls preload="none" src="../audio/sonido_06_music.mp3?v=87554c86"></audio>

MSX-AUDIO:
<audio controls preload="none" src="../audio/sonido_06_audio.mp3?v=6cc079f8"></audio>

### Fase 6 (0:22)

Sonido 7: la fase 6, tras GET READY (m01:41AA: la fase + 1).

PSG:
<audio controls preload="none" src="../audio/sonido_07_psg.mp3?v=679306fa"></audio>

MSX-MUSIC:
<audio controls preload="none" src="../audio/sonido_07_music.mp3?v=8ac886c9"></audio>

MSX-AUDIO:
<audio controls preload="none" src="../audio/sonido_07_audio.mp3?v=6d49d1b5"></audio>

### Fase 7 (0:15)

Sonido 8: la fase 7, tras GET READY (m01:41AA: la fase + 1).

PSG:
<audio controls preload="none" src="../audio/sonido_08_psg.mp3?v=afb62ebd"></audio>

MSX-MUSIC:
<audio controls preload="none" src="../audio/sonido_08_music.mp3?v=e19bfe81"></audio>

MSX-AUDIO:
<audio controls preload="none" src="../audio/sonido_08_audio.mp3?v=7769935a"></audio>

### Fase 8 (0:41)

Sonido 9: la fase 8, tras GET READY (m01:41AA: la fase + 1).

PSG:
<audio controls preload="none" src="../audio/sonido_09_psg.mp3?v=56b03b78"></audio>

MSX-MUSIC:
<audio controls preload="none" src="../audio/sonido_09_music.mp3?v=3fd3668e"></audio>

MSX-AUDIO:
<audio controls preload="none" src="../audio/sonido_09_audio.mp3?v=1bdb3dec"></audio>

### Fase 9 (0:24)

Sonido 10: la fase 9, tras GET READY (m01:41AA: la fase + 1).

PSG:
<audio controls preload="none" src="../audio/sonido_0a_psg.mp3?v=15de9c54"></audio>

MSX-MUSIC:
<audio controls preload="none" src="../audio/sonido_0a_music.mp3?v=f2bae67c"></audio>

MSX-AUDIO:
<audio controls preload="none" src="../audio/sonido_0a_audio.mp3?v=99f4c500"></audio>

### Nunca pedida (0:06)

Sonido 0x0B: una melodía que ningún código del juego pide.

PSG:
<audio controls preload="none" src="../audio/sonido_0b_psg.mp3?v=43e6dd25"></audio>

MSX-MUSIC:
<audio controls preload="none" src="../audio/sonido_0b_music.mp3?v=5a551099"></audio>

MSX-AUDIO:
<audio controls preload="none" src="../audio/sonido_0b_audio.mp3?v=89ae7c34"></audio>

### Fase hecha (0:07)

Sonido 0x0C: STAGE CLEAR, mientras baila la chica (m01:5FC8).

PSG:
<audio controls preload="none" src="../audio/sonido_0c_psg.mp3?v=991a7a33"></audio>

MSX-MUSIC:
<audio controls preload="none" src="../audio/sonido_0c_music.mp3?v=c4e57980"></audio>

MSX-AUDIO:
<audio controls preload="none" src="../audio/sonido_0c_audio.mp3?v=350c3f0c"></audio>

### Fin de la partida (0:03)

Sonido 0x0D: GAME OVER (m01:5EBA).

PSG:
<audio controls preload="none" src="../audio/sonido_0d_psg.mp3?v=3dd16967"></audio>

MSX-MUSIC:
<audio controls preload="none" src="../audio/sonido_0d_music.mp3?v=70e69d20"></audio>

MSX-AUDIO:
<audio controls preload="none" src="../audio/sonido_0d_audio.mp3?v=9e5b64bb"></audio>

### Tampoco pedida (0:02)

Sonido 0x0E (el 0x0F apunta al mismo sitio): tampoco lo pide nadie.

PSG:
<audio controls preload="none" src="../audio/sonido_0e_psg.mp3?v=d9e19b9a"></audio>

MSX-MUSIC:
<audio controls preload="none" src="../audio/sonido_0e_music.mp3?v=68f6cbe6"></audio>

MSX-AUDIO:
<audio controls preload="none" src="../audio/sonido_0e_audio.mp3?v=7ddf6c0b"></audio>
