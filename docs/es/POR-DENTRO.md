# Por dentro

## Rehacer el disco

    make verify     # reensambla los 14 módulos con pasmo y rehace el disco entero, comparado por sha1
    make test       # tests/: los decodificadores y las pantallas contra el juego ejecutado en nuestro emulador

Hace falta la imagen del disco, que no se distribuye, en la raíz como `gorby.dsk`, con este sha1:

    b42d7acbf3c7b563eb4b56ab314d59e81438fe83

Es el volcado que las colecciones llaman «Gorby no Pipeline Daisakusen (1991)(Tokuma Shoten)(JP)(en)[a]», de
737.280 bytes. `tools/rehace_dsk.py` monta el disco con los 14 módulos reensamblados y el relleno del formateo
(0xE5): sale idéntico byte a byte.

## Un disco sin ficheros

El disco tiene la FAT de MSX-DOS, pero **el directorio está vacío**: el juego lee sectores por su número. La FAT
solo está para que MSX-DOS no escriba encima del juego: marca como malos los sectores 14-17 y 160-1439.

- **El sector 0, el arranque.** La ROM del disco lo carga en 0xC000 y llama a 0xC01E. Escribe «Loading
  PIPELINE», lee 31 sectores desde el 1408 a 0x0100 y salta allí. Es el de Puyo Puyo salvo el nombre.
- **El programa residente** (0x0100-0x20FF) se queda en memoria toda la partida: la carga de bloques, las rutinas
  que el programa llama en 0xC000 (ram) y el **motor de sonido** (prog2). Hasta 0x1FA8 es byte a byte el de Puyo
  Puyo.
- **Los bloques.** El disco se lee en bloques de 32 sectores (16 KB): el bloque N empieza en el sector 32 x N y
  prog:0478 lo lee a 0x8000. El bloque 1 es el programa, que se copia a 0x4000; el 2 es la música, que se queda en
  0x8000; del 3 al 9 son gráficos, que se descomprimen en la memoria de vídeo. Tras el final de cada bloque, ceros
  hasta el final de su sector, y luego 0xE5.
- Al arrancar, el juego solo lee el sector 0, los 31 sectores del residente y los bloques 1 a 9 (medido). Los
  sectores 14-17 guardan la lista de ficheros del disco de desarrollo ([Curiosidades](CURIOSIDADES.html)); lo demás
  es relleno.

## Los 14 módulos

| módulo | sectores | se ejecuta en | bytes | qué es |
|---|---|---|---|---|
| arr | 0 | 0xC000 | 512 | el arranque |
| sis | 1-31 | | 15.872 | la FAT, el directorio vacío y la lista de ficheros de desarrollo |
| m01 | 32-53 | 0x4000 | 11.264 | **todo el juego** (GOL.COM) |
| d02 | 64-81 | 0x8000 | 9.216 | la música y los efectos (SDDAT.DAT) |
| d03 | 96-114 | 0x8000 | 9.728 | la pantalla de la partida, página 0 (GMM.CND) |
| d04 | 128-156 | 0x8000 | 14.848 | el título, página 1 (TIT.CND) |
| d05 | 160-179 | 0x8000 | 10.240 | el mapa, página 2 (MAP.CND) |
| d06 | 192-214 | 0x8000 | 11.776 | la tabla de récords, página 3 (RE.CND) |
| d07 | 224-248 | 0x8000 | 12.800 | lo de debajo de las páginas 1-3: la chica, letras, trozos de mapa, casillas (GMBG.CND) |
| d08 | 256-260 | 0x8000 | 2.560 | la reserva de patrones de sprites, en 0x6000 (GMOBJA.CND) |
| d09 | 288-292 | 0x8000 | 2.560 | los créditos, página 0 (TIMB.CND) |
| prog | 1408-1410 | 0x0100 | 1.132 | el programa residente |
| ram | 1410-1411 | 0xC000 | 528 | sus rutinas copiadas a 0xC000 |
| prog2 | 1411-1423 | 0x077C | 6.532 | el motor de sonido |

En total, **13.683 bytes de código** y **95.885 de datos** dentro de los módulos, y 627.712 de relleno; **763
rutinas** y **7.035 instrucciones**, con 3.606 comentarios (51,3 %). Ninguna rutina queda sin explicar y ningún
byte sin identificar.

## El programa

m01 es el único módulo de código. Arranca (su propia interrupción en H.KEYI, el sonido, los gráficos), enseña los
créditos y el título, y luego lo lleva todo: la tabla de récords, la partida, el mapa, el final y NAME ENTRY.

Una partida es una lista de **32 objetos de 32 bytes** en 0xD000; cada cuadro el bucle (m01:40D7) espera el
retrazado, atiende STOP, lee las teclas y ejecuta cada objeto según su tipo (tabla m01:51B9, 24 tipos): la pareja
y la pieza suelta en sus cuatro estados, la caja, el agua, las dos chicas, las visitas, las tres piezas especiales
y los fuegos.

## El sonido

El motor es el de Compile, el mismo de Puyo Puyo, y el bloque de la música tiene su cabecera en 0x8000 (24
sonidos). Detecta MSX-MUSIC y MSX-AUDIO (m01:4941) y toca cada música en los chips que encuentra; ver
[la música](LA-MUSICA.html).

## Cómo se ha hecho todo lo de esta web

- **El listado.** `tools/disco.py` trocea el disco en módulos, el trazador sigue el código y `tools/mkasm.py`
  escribe cada listado con sus notas (src/*.mano).
- **El emulador.** `tools/maquina.py`: un Z80 y un V9938 nuestros que arrancan el disco (BIOS atrapada, lecturas
  de sectores por la BDOS, interrupciones, órdenes del chip de vídeo). Ejecuta el juego de verdad: sirve **para
  cotejar** todo y para grabar los GIF.
- **Los dibujos.** `tools/graficos.py` descomprime los bloques; `tools/pantallas.py` y `dibujos.py` repiten las
  órdenes de copia del juego con un V9938 nuestro (`tools/vdp.py`). La tabla de récords y la pantalla de la fase 1
  salen byte a byte iguales a las del emulador.
- **El jugador automático** (`tools/bot.py`) solo decide teclas, mirando el pozo como lo ve un jugador.
- **Los casos forzados** (`tools/secretos.py`, y las fases, visitas y final de `tools/gifs.py`) ponen unos pocos
  bytes de memoria, apuntados en cada script, para que el juego llegue a lo que a una partida del bot le costaría
  horas.
- **El sonido.** `tools/sonido.py` ejecuta el motor del disco; `tools/fmsynth.c` sintetiza los tres chips;
  `tools/coteja_musica.py` lo coteja con el juego.
