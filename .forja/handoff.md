# HANDOFF GORBY (2026-12-11, tarde) - mision en .forja/mission.md (final fijado, 8 puntos; NO subir sin OK)

## Estado (commits locales cf8877d, e1374b5, b22fcde, 9c0bf92)
- PUNTO 1 HECHO: todo el disco con dueno, 0 "sin identificar", m01 40,6 %, 0 flojas, make verify sha1 igual, 9 tests, gate verde.
- PUNTO 2 HECHO: RLE (graficos.py) cotejado: la VRAM del juego en el cuadro 300 = decodificador (tests/test_formatos.py);
  musica recorrida con tools/partitura.py (24 sonidos, 607 B que nadie pide, nombrados en src/d02.mano).
- Hallazgos: sectores 14-17 = lista de ficheros de desarrollo (GOL.COM=m01, SDDAT.DAT=musica, GMM/TIT/MAP/RE/GMBG/GMOBJA/
  TIMB.CND = bloques 3-9, DMTINY.SYS = residente) con tamanos exactos y sellos unix de 1991 (Puyo decia "no son fechas":
  son segundos desde 1970 -> avisar al usuario, NO tocar Puyo sin permiso). Patrones de sprites en 0x7000 (R6=0x0E) se
  rehacen por YMMM desde la reserva del bloque 8 (0x6000): m01:65EF, 5A53 (grifo), 56DB (especial), 5F14 (visita).
- Sonidos: 1 titulo, 2-0x0A fases 1-9, 0x0C fase hecha, 0x0D game over, 0x10-0x17 efectos; 0x0B, 0x0E/0x0F sin pedir.

## Pendiente (en orden)
3. Graficos TODOS desde el disco (reducida + 1:1): 4 paginas, reserva de sprites, dibujos de 0x4F2A montados, piezas.
   Cotejar con nuestro emulador. Interpretaciones de m01 aun sin cotejar: visitas 5EF1/5F3A, luz 5F7D, chica 5D16,
   fuegos 660D, especiales 0x0C/0x0F/0x13, puntos.
4. GIF con tools/maquina.py (demo? partida, fase hecha/mapa, final). 5. MP3 (PUYOPUYO_DISAM/tools musica.py, sonido.py,
   fmsynth.c) cotejados. 6. Secretos/fallos. 7. Web. 8. Preguntar antes de publicar.

## (anterior)

## Hecho-verificado
- Taller GORBY_DISAM (git init local, sin commits aun). gorby.dsk = FERPECT, sha1 b42d7acb... (make comprueba OK).
- tools/disco.py: arr, sis (1-31), m01 (bloque 1, codigo en 0x4000, 0x2C00 B), d02-d09 (datos, LARGO medido: tras
  ello 0xE5), prog/ram/prog2 (residente 1408-1423, 0x0100-0x20FF). `make verify`: 14 modulos byte a byte y
  rehecho.dsk sha1 IGUAL AL DISCO.
- Residente = el de Puyo byte a byte en 0x0100-0x1FA8 (medido): notas de prog/ram/prog2 copiadas de PUYOPUYO_DISAM
  y limpias de referencias a Puyo (grep). 0x1FA9-0x20FF: ceros (Puyo ahi tiene x86).
- m01 comparte con Puyo solo 6 rutinas cortas (tools/parejas.py -> work/parejas_m01.txt): codigo propio.
- tools/maquina.py (arnes generico desde puyo_run.py, zonas en disco.ZONAS_RAM) ARRANCA EL JUEGO: creditos (bloque 9),
  titulo (4), tabla de records + elegir nivel 1/3/5/7, partida (STAGE/LEVEL/PIPES/SCORE). tools/foto.py
  `foto.py 650 900 --tecla 300:8:0 600:8:0` (espacio = fila 8 bit 0). R9 = 0: 192 lineas.
- Bloques: 9 creditos->p0, 4 titulo->p1, 5 partida->p2, 6->p3 (piezas, letras, chica), 8->0x6000, 7 sprites
  (m01:4B85), 3->p0 (tras el titulo), 2 = MUSICA en 0x8000 (m01:4BD1/4A48; motor = prog2 de Puyo -> sus
  herramientas de musica valen). Compresion: m01:4BAE RLE (0 fin; bit7: repite n&7F; si no n literales).
- m01: entradas (src/m01.entries) con la tabla de 24 objetos (0x51B9), la interrupcion 0x441A y la biblioteca sin
  uso (comprobado: sus direcciones no salen en el disco salvo datos o codigo muerto; 449B y 4A83 SI se usan).
  src/m01.mano escrito con nombre para cada rutina; m01 74 % codigo; 0x6A40-0x6BFF x86.

## Pendiente (en orden)
1. Densidad m01 >= 40 % (ahora 1 %): comentarios C linea a linea; 0 flojas. Cotejar en el emulador lo que el
   .mano da por interpretado: "visitas" (5EF1/5F3A), "luz" (5F7D), "chica" (5D16), "fuegos" (660D), paletas
   4EAA/4ECA/4EEA/4F0A (cual es cual), las tres especiales (0x0C/0x0F/0x13) y sube_tablero (69C3), puntos.
2. Datos d02-d09 y sis: dueno y formato de cada byte (d02 musica; resto RLE a VRAM: decodificador propio + test).
3. Graficos desde el disco (decodificador RLE -> paginas), cotejo con nuestro emulador. 4 GIF. 5 musica MP3
   (herramientas de PUYOPUYO_DISAM/tools: musica.py, partitura.py, sonido.py, fmsynth.c). 6 secretos. 7 web.
- Gate: copiar .forja/gate.json de Puyo (tests + make verify) cuando haya tests; luego commit local.
