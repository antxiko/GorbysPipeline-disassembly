# HANDOFF GORBY (2026-12-11, noche) - mision en .forja/mission.md (final fijado, 8 puntos; NO subir sin OK)

## Estado (ultimo commit local 2cc3a6c; SIN COMMIT: bot, gifs, sonido/musica, coteja_musica, renombres nino->chica, fallos)
- PUNTOS 1 y 2 HECHOS (mapa 100 %, verify sha1, tests en tests/test_formatos.py, 13 tests ~48 s).
- PUNTO 3 graficos: tools/pantallas.py (records, get_ready, mapa_1..9, hojas, bloque7_*, casillas) y tools/dibujos.py
  (dibujos.png). Records y GET READY iguales byte a byte al juego. bloque7_letras.png es VIEJO (24 lineas): volver a
  correr pantallas.py (el codigo ya recorta 192-224).
- PUNTO 4 GIF HECHOS en work/gifs/ (tools/gifs.py, bot tools/bot.py): arranque, pausa, partida, fase_hecha, game_over,
  final, visita_1..3. Mirados a ojo: bien.
- PUNTO 5 musica: tools/sonido.py + musica.py portados de Puyo (ORG 0x8000). tools/coteja_musica.py 20000 corriendo ->
  work/coteja_musica.txt (ultima linea "salida N"). Luego MP3: musicas 0x01-0x0D (0x0B/0x0E/0x0F sin pedir: aparte)
  con musica.py (fmsynth con C:/msys64/mingw64/bin/gcc.exe; lameenc OK). Solo musicas, sin efectos.
- PUNTO 6 secretos/fallos YA MEDIDOS (anotados en src/m01.mano; prueba en work/secretos/):
  * FALLO grifo abajo: lineas_grifo 5A65 usa 0xDF, vacia en el disco: con el agua bajando no se ve su cabeza
    (forzado: piezas 1,3,2 en C7DA/C7CA/C7C9, giro 2 en cuadro 918, VRAM 0x7300-0x737F a cero).
  * FALLO nivel: 6525 inc sin tope y binario; LEVEL se pinta BCD: nivel 10 = dos dibujos raros; nivel 11 lee codigo
    (velocidad 213, 150 tuberias). work/secretos/niveles_9_a_12.png + nivel_forzado.py. Nivel 10 alcanzable (7+3 vueltas).
  * FALLO globo: dibujos 0x2B/0x2C con sprite 0xEA -> patron 0xEC nunca se ve (test lo afirma).
  * Z del cartel: la fuente la tiene (0x19), letras_cartel la manda a 0xFF (latente, ningun cartel la usa).
  * F1: se lee (bit 6) y nadie lo mira salvo el azar de 4935.
  * Casilla marcada SY: 0x20+0xE0 desborda -> pagina 3 linea 0; NO se pinta nunca en 12000 cuadros: descartado.
  * Pendiente de redactar: records de fabrica AKB/TAK/MUU/MOO/NOP, lista de ficheros con sellos de 1991, restos x86,
    sonidos sin pedir (0x0B, 0x0E, 0x0F; 607 B), tabla de instrumentos del chip sin leer.
  * Avisar al usuario: Puyo sis.mano dice "no son fechas validas" y SI son sellos unix (no tocar Puyo sin permiso).
- Commit: `make listado` (PATH con /c/msys64/usr/bin), gate desde PowerShell
  (& python313 C:/Users/Antxiko/.claude/plugins/cache/forja/forja/2.1.0/scripts/forensic-gate.py), commit con antxiko@gmail.com.

## Hecho despues (noche)
- MP3 42 en work/mp3 (copiados a docs/audio como sonido_NN_chip). maquina.py tiene trampas{pc: f}.
- coteja_musica.py: efectos saltados por trampa en 4A8F, registros PSG 0-13, corte en calla/funde (4AA5/4AB9),
  fase forzada con trampa en el ret de primera_fase (4118). Titulo 3044/3044, fases 1-2 iguales (seguia corriendo).
- PUNTOS EN PANTALLA = RAM x 10 (0 fijo del fondo): visitas a 100.000/1.000.000/5.000.000 en pantalla.
- Web escrita: docs/*.md EN y es/, contenido_web.py, README(.es), LICENSE, .recomp.json; tools/secretos.py
  (grifo_abajo.gif, niveles.png). Musica: generador en el scratchpad pag_musica.py (CAB_EN/CAB_ES con COTEJO a
  sustituir); si se pierde, rehacer THE-MUSIC.md con 14 secciones x 3 audios ?v=sha1[:8].
- Falta: make web (jekyll + check_enlaces), mirar portada, commit, memoria, PREGUNTAR antes de publicar.

## Pendiente: SOLO el OK del usuario para publicar (commit fcb6b22). Lo de abajo es historico.
5. Resultado del cotejo. 6. Redactar secretos. 7. Web EN/ES Jekyll (molde Puyo), README, .recomp.json.
8. PREGUNTAR antes de publicar (repo antxiko/GorbysPipeline-disassembly, Pages, portada grupo Compile + noticia).

## PUBLICADO 2026-12-11 (OK del usuario: "sube")
Repo antxiko/GorbysPipeline-disassembly (main, Pages main:/docs, 200 en / y /es/); portada cb5711d (grupo compile + noticia gorbyspipeline-publicado). LISTO PARA SUBE: subido.
