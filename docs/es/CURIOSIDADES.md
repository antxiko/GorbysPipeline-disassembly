# Curiosidades

Todo lo de esta página se ha leído en el código y luego se ha provocado en nuestro emulador (tools/maquina.py,
tools/secretos.py), o se ha medido en el disco.

## El agua que desaparece al bajar

La punta del agua es un sprite, y su dibujo depende de hacia dónde va el agua: m01:5A53 copia una línea de la
reserva de sprites (el bloque 8) a los patrones 24-27, una línea distinta por dirección (tabla m01:5A65: 0xDB
arriba, 0xDA derecha, **0xDF abajo**, 0xD9 izquierda). **La línea 0xDF está vacía en el disco.** Así que mientras
el agua baja, su punta no se ve.

Para verlo, nuestro emulador pone tres piezas junto al grifo más bajo de la fase 1: una que gira el agua hacia
arriba, otra a la izquierda y otra hacia abajo. El primer segundo la punta está ahí, junto al grifo; en cuanto el
agua gira hacia abajo, ya no está (los patrones 0x7300-0x737F, todos a cero).

<img src="../imagenes/grifo_abajo.gif" alt="La punta del agua desaparece cuando el agua baja" width="512">

## Después del nivel 9 y después del 10

Al acabar cada nivel, m01:6525 suma 1 al nivel, sin tope y en binario. Pero LEVEL se pinta como dos cifras BCD
(m01:6279): **el nivel 10 (0x0A) sale con dos dibujos que no son cifras**, los que siguen al 9 en la fuente. Al
nivel 10 se puede llegar: se empieza en el 7 y se pasan tres niveles.

Y la tabla de niveles (m01:41D6) tiene 10 entradas. **El nivel 11 lee el código que va detrás**: la velocidad
sale 213 y cada fase pide **150 tuberías**; el 12, velocidad 135 y 50 tuberías. Abajo, los niveles 9, 10, 11 y 12,
cada uno puesto justo antes de que el juego lea la tabla:

<a class="amplia" href="../imagenes/niveles.png"><img src="../imagenes/niveles.png" alt="LEVEL y PIPES en los niveles 9 a 12" width="1024"></a>

## Un dibujo del globo que nadie ve

La segunda visita, el globo, tiene dos dibujos (0x2B y 0x2C) para su animación. Los dos usan el sprite 0xEA, y en
el modo de 16 x 16 el chip de vídeo no mira los dos bits bajos: pinta el 0xE8. El patrón 0xEC, que el juego copia
con los demás del globo y que tiene 13 puntos pintados, no se ve nunca.

## La letra Z

Los carteles del centro del pozo (GET READY, COFFEE BREAK, GAME OVER, STAGE CLEAR) se pintan con una tabla que
pasa cada carácter a una letra de la fuente (m01:4DA7). La fuente tiene Z (la letra 0x19), pero la tabla manda la
Z a 0xFF, un espacio. Ningún cartel lleva Z, así que no se nota.

## F1

La rutina del teclado (m01:4886) lee F1 y lo guarda en el bit 6, junto a espacio, SHIFT y STOP. Nadie lo mira:
todo lo que lee las teclas usa las máscaras 0x0F, 0x30, 0x80, 0x02 y 0x0C. F1 solo entra en el generador de azar
(m01:4935), como todas las demás teclas.

## Los récords de fábrica

La tabla que el juego copia a 0xC81F al arrancar (m01:43DE): 500.000, 400.000, 300.000, 200.000 y 100.000
puntos, de **AKB, TAK, MUU, MOO y NOP**. La tabla de fase-nivel tiene los mismos cinco al revés. MOO es como firma
el productor de Compile, Moo Niitani, en los créditos de Puyo Puyo.

## El disco de desarrollo

El disco no tiene sistema de ficheros, pero en los sectores 14-17 sigue estando **la lista de ficheros del disco
del que se hizo**, una entrada de 32 bytes por bloque (sis:1A20): GOL.COM (el programa), SDDAT.DAT (la música),
GMM.CND, TIT.CND, MAP.CND, RE.CND, GMBG.CND, GMOBJA.CND y TIMB.CND (los siete bloques de gráficos). El tamaño de
cada entrada es justo lo que ocupa su bloque. Cada entrada tiene además dos números de 32 bits que, leídos como
segundos desde 1970, son **fechas de 1991**: el primero, del 28 de febrero (TIT y MAP) al 29 de marzo (GOL.COM);
el segundo, el 12 de marzo de 1991 entre las 14:14:15 y las 14:14:44 para los bloques 2 a 9, unos cuatro segundos
cada uno, y el 29 de marzo para GOL.COM.

Al final del bloque del programa, 0x6A40-0x6BFF, hay 448 bytes de **código de PC (x86)** que nadie lee: lo que
hubiera en esa memoria cuando se grabó el bloque.

## Lo que no se usa nunca

- Tres sonidos que el juego no pide: **0x0B** (una melodía), **0x0E** y **0x0F** (que apunta al 0x0E): 607 bytes
  de música. Se pueden oír en [la página de la música](LA-MUSICA.html).
- La tabla de instrumentos de los chips en 0x8014-0x80DB: el motor no la lee nunca.
- Dos rutinas de las piezas especiales que no están en la tabla de tipos de objeto (m01:672C y m01:6876): ningún
  puntero a ellas en todo el módulo. Dejaban mover un rato una especial ya posada, como una pareja.
- Cuatro rutinas del motor de sonido que nadie llama: pausa, seguir, subir el volumen y arrancar sin percusión
  (m01:4A65, 4AD2, 4AE7, 4AFD).

## Lo compartido con Puyo Puyo

Los dos juegos son de Compile, de 1991, y se nota en el disco. El sector de arranque es el mismo salvo el nombre
de 8 bytes (PIPELINE). El programa residente, el cargador que lee el disco por sectores y el motor de sonido, es
**byte a byte el de Puyo Puyo** en 7.849 bytes (0x0100-0x1FA8). El juego en sí no: de sus rutinas solo seis
cortas están también en Puyo Puyo.
