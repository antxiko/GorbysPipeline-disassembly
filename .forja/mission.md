# MISION (2026-12-11): GORBY NO PIPELINE DAISAKUSEN (Compile, 1991, MSX2, disquete) - entero, como Puyo Puyo

Orden del usuario (2026-12-11): "vamos con el gorbys pipeline" / "mismo que puyo puyo, hasta sacarlo todo".
=> Mismo trato que Puyo Puyo: todo el juego desensamblado, todos los graficos, GIF, musica, secretos, todo.
=> NO subir nada (ni repo, ni Pages, ni portada) hasta que el usuario lo diga. Al acabar: preguntar.
=> ENTENDER EL CODIGO PRIMERO (leer, no probar a ciegas). TODO SALE DEL DISCO (dibujado por codigo propio);
   NUESTRO EMULADOR coteja (openMSX solo si algo no se puede comprobar de otro modo). Sin agentes.

BASE: gorby.dsk = FERPECT "MSX MSX2 - Games [FERPECT]/Gorby no Pipeline Daisakusen (1991)(Tokuma Shoten)(JP)(en)
[a][tt Gorby's Pipeline Great Operation].dsk", 737.280 B, sha1 b42d7acbf3c7b563eb4b56ab314d59e81438fe83.
Otras versiones (se pueden citar, no son base): [ALT] [a2].dsk (solo cambia el sector 0), [ALT] [a].rom (131.072 B,
conversion a cartucho), [HACK & TRAINER] [cr SMA].dsk (cambia sectores 0, 320-370, 380-383).
Arranque propio ("Loading PIPELINE"), directorio vacio: carga por sectores, bloques de 32 sectores.

MOLDE = PUYO PUYO (../PUYOPUYO_DISAM): mismo soporte (disco) y misma compania (Compile, 1991). El programa
residente es IDENTICO al de Puyo en 0x0100-0x1FA8 (7.849 bytes, medido): sus notas se portan COTEJADAS, no a ojo.

FINAL FIJADO (igual que Puyo):
 1) Mapa del disco: cada sector con dueno. make verify rehace el .dsk byte a byte. 100 % de bytes explicados,
    densidad >= 40 %, 0 rutinas flojas. Tests y gate verde.
 2) Formatos (compresion de graficos, tablas de fases/tuberias, lo que haya) con decodificador propio y test
    contra el juego ejecutado.
 3) GRAFICOS, TODOS: pantallas (titulo, menus, fondos, escenas, final), personajes, piezas de tuberia, fuentes,
    sprites; dibujados desde el disco y cotejados con nuestro emulador. Imagen reducida + real 1:1.
 4) GIF jugados con nuestro motor/emulador: demo, partida, escenas, final.
 5) Musica: todas las piezas en MP3 cotejadas con el motor ejecutado en nuestro emulador, en cada chip que use.
 6) Juego por dentro: reglas, fases, puntos, dificultad, claves. Secretos, trucos, fallos y curiosidades
    cotejados en nuestro emulador. Lo compartido con Puyo Puyo (el residente de Compile), dicho y medido.
 7) Web tres bloques EN/ES con Jekyll, README, avisos, .recomp.json.
 8) PREGUNTAR al usuario antes de publicar: repo antxiko/GorbysPipeline-disassembly (nombre a confirmar), Pages,
    portada (grupo compile) + noticia.

## ESTADO 2026-12-11 noche: LISTO PARA SUBE (repasado punto por punto, commit local fcb6b22, gate verde)
 1) make verify sha1 igual; 51,3 %, 0 flojas; 13 tests; gate verde.  2) RLE + tablas con test contra el juego.
 3) Graficos: pantallas, mapa, bloque 7, casillas, 55 dibujos de sprites (1:1, enseñados al doble).
 4) GIF: arranque (no hay demo: la tabla vuelve al titulo a 1200 cuadros), partida, fase hecha, final, visitas,
    pausa, game over, grifo_abajo.  5) 42 MP3; coteja_musica: titulo, fases 1-9, 0x0C y 0x0D iguales (PSG).
 6) EL-JUEGO + CURIOSIDADES (fallos medidos, compartido con Puyo).  7) docs EN/ES, README, LICENSE, .recomp.json,
    make web 0 rotos.  8) FALTA SOLO EL OK DEL USUARIO para repo/Pages/portada/noticia.

## PUBLICADO 2026-12-11 (OK del usuario: "sube")
Repo antxiko/GorbysPipeline-disassembly (main, Pages main:/docs, 200 en / y /es/); portada cb5711d (grupo compile + noticia gorbyspipeline-publicado). LISTO PARA SUBE: subido.
