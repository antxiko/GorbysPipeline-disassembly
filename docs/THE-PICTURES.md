# The pictures

The game is bitmapped (SCREEN 5: 256 x 192 here, 16 colours out of 512). All its graphics are in **seven data
blocks** on the disk (blocks 3 to 9), packed with a simple RLE (m01:4BAE: 0 ends, 0x80|n repeats the next byte n
times, otherwise n bytes are copied). At boot they are unpacked into the four pages of the video memory, and the
video chip copies each piece from there with its commands.

Every picture on this page comes from **unpacking the disk's blocks with our own code** (tools/graficos.py) and
from repeating the game's copy commands (tools/pantallas.py, dibujos.py), each with the palette the code loads
for that screen (m01:4EAA title, 4ECA map and ending, 4EEA game, 4F0A credits). The record table and GET READY
built this way are byte for byte the screen of the game run in our emulator. The pictures are at their real size,
shown twice as big.

## Credits and title

Block 9, page 0: the credits (Tokuma Shoten Intermedia, Compile and the game idea by Masato Wakabayashi). Block 4,
page 1: the title.

<img src="imagenes/creditos.png" alt="The credits" width="512">
<img src="imagenes/titulo.png" alt="The title" width="512">

## The screens

The empty well and its frame (block 3, page 0) and the record table (block 6, page 3) as they are in memory, and
the record table with the factory records written in by the game's routines.

<img src="imagenes/partida_fondo.png" alt="The game screen, empty" width="512">
<img src="imagenes/records_fondo.png" alt="The record table background" width="512">
<img src="imagenes/records.png" alt="The record table" width="512">
<img src="imagenes/get_ready.png" alt="Stage 1 with GET READY" width="512">

## The map

Block 5, page 2: the map of Asia with the pipeline route already drawn in black. When a game starts, m01:65D1
covers the 40 sections with clean pieces of map (lines 240-255 of page 2), and each stage cleared draws its own
again, one by one, from page 3 (lines 192-207). Below, block 5 as it is on the disk, and the map after the first
and after the ninth stage.

<img src="imagenes/mapa.png" alt="Block 5: the map" width="512">
<img src="imagenes/mapa_1.png" alt="The map after stage 1" width="512">
<img src="imagenes/mapa_9.png" alt="The map after stage 9" width="512">

## The bottom of the pages

Below line 192 of each page, out of sight, block 7 leaves the pieces the game copies from:

Page 1: the girl with the flags in her two postures, her faces and a message box.

<img src="imagenes/bloque7_chica.png" alt="The girl with the flags" width="512">

Page 2: the letters and digits of the signs and the score box, and the clean pieces of map. In between, lines
224-239 hold the sprite patterns of the fireworks.

<img src="imagenes/bloque7_letras.png" alt="The letters and digits" width="512">
<img src="imagenes/bloque7_mapa_limpio.png" alt="Clean pieces of map" width="512">

Page 3: the 40 sections of pipeline, the frames of the small girl at the top right, and the cells of the well,
dry and with water.

<img src="imagenes/bloque7_tramos.png" alt="The pipeline sections" width="512">
<img src="imagenes/bloque7_chica_pequena.png" alt="The small girl" width="512">
<img src="imagenes/bloque7_casillas.png" alt="The cells" width="512">

## The sprites

The sprite patterns live in a store (block 8, at 0x6000) and the game copies the ones it needs into the pattern
table (0x7000) as it goes: the tip of the water for each direction, the special pieces, the visitors, the
fireworks. These are the **55 drawings** of the list m01:4F2A, each one built from its sprites (position, pattern,
colour) with the patterns that are in place when the game shows it.

<a class="amplia" href="imagenes/dibujos.png"><img src="imagenes/dibujos.png" alt="The 55 sprite drawings" width="880"></a>
