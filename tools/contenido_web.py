#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de Gorby no Pipeline Daisakusen.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de ningun juego: lo leen de aqui.

Cifras medidas sobre los listados (2026-12-11): MODULOS = tools/disco.py (14); CODIGO = bytes de codigo
trazado de los 14 modulos (work/<m>.trace.json, report.code_bytes); DATOS = el resto de los modulos; RELLENO =
lo que queda del disco (737.280 - codigo - datos); RUTINAS, INSTRUCCIONES y COMENTARIOS = make densidad
(tools/densidad.py sobre los listados, arr incluido). TRAMOS = m01:6561.
"""

NOMBRE = "Gorby no Pipeline Daisakusen"
EDITOR = "Compile"
ANIO = 1991
REPOSITORIO = "https://github.com/antxiko/GorbysPipeline-disassembly"
SHA1 = ("b42d7acbf3c7b563eb4b56ab314d59e81438fe83",)

SECTORES = 1440
MODULOS = 14
CODIGO = 13683
DATOS = 95885
RELLENO = 627712
RUTINAS = 763
INSTRUCCIONES = 7035
COMENTARIOS = 3606
FASES = 9


def mil(n, idioma):
    return f"{n:,}".replace(",", "." if idioma == "es" else ",")


def densidad(idioma):
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


SOPORTE = {"es": ("El disco", "del disco"), "en": ("The disk", "disk")}

CIFRAS = {
    "es": [(mil(SECTORES, "es"), "sectores, sin sistema de ficheros: se rehace byte a byte"),
           (str(MODULOS), "trozos con due&ntilde;o: arranque, sistema, programa, m&uacute;sica, 7 bloques de "
                          "gr&aacute;ficos y el residente"),
           (mil(CODIGO, "es"), "bytes de c&oacute;digo"),
           (mil(DATOS, "es"), "bytes de datos (gr&aacute;ficos, m&uacute;sica, tablas)"),
           (str(FASES), "fases, de Jap&oacute;n a Mosc&uacute;, cada una dibujada desde el disco"),
           (densidad("es") + " %", "del listado comentado, 0 rutinas flojas")],
    "en": [(mil(SECTORES, "en"), "sectors, with no file system: rebuilt byte for byte"),
           (str(MODULOS), "pieces with an owner: boot, system, program, music, 7 graphics blocks and the "
                          "resident code"),
           (mil(CODIGO, "en"), "bytes of code"),
           (mil(DATOS, "en"), "bytes of data (graphics, music, tables)"),
           (str(FASES), "stages, from Japan to Moscow, each one drawn from the disk"),
           (densidad("en") + "%", "of the listing commented, 0 weak routines")],
}

PIE_LEGAL = {
    "es": "<em>Gorby no Pipeline Daisakusen</em> es un juego de Compile para MSX2, publicado por Tokuma Shoten "
          "en 1991, en un disco de 720 KB. Todos los derechos siguen siendo de sus titulares. Este trabajo es de "
          "preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del disco no se distribuye.",
    "en": "<em>Gorby no Pipeline Daisakusen</em> is a Compile game for the MSX2, published by Tokuma Shoten in "
          "1991, on one 720 KB disk. All rights remain with their holders. This is preservation, study and "
          "documentation work, and the disk image is not distributed.",
}

PORTADA = {
    "es": dict(
        titulo="Gorby no Pipeline Daisakusen - desensamblado comentado",
        claim="El oleoducto de Gorby, de Compile para MSX2 (1991): parejas de tuber&iacute;as que caen en un "
              "pozo, agua que sale por la derecha y busca una boca a la izquierda, y una tuber&iacute;a de "
              "Jap&oacute;n a Mosc&uacute; que se pinta en el mapa tramo a tramo. Un disco sin sistema de "
              "ficheros, le&iacute;do por sectores con el mismo cargador que Puyo Puyo, y m&uacute;sica para "
              "PSG, MSX-MUSIC y MSX-AUDIO.",
        ficha=["Compile / Tokuma Shoten - <b>(c) 1991</b>", "<b>1 disco</b> de 720 KB", "<b>MSX2</b> (V9938)",
               "Volcado <b>b42d7acb</b>"],
        aviso="<b>Aqu&iacute; no hay capturas.</b> Las pantallas y las hojas de gr&aacute;ficos las dibuja "
              "<b>c&oacute;digo nuestro</b> que lee los datos del disco y repite las &oacute;rdenes del juego "
              "(tools/graficos.py, pantallas.py, dibujos.py). Las partidas de los GIF las juega un bot nuestro "
              "(tools/bot.py) en nuestro emulador (tools/maquina.py), que tambi&eacute;n sirve para cotejar, "
              "cuadro a cuadro.",
    ),
    "en": dict(
        titulo="Gorby no Pipeline Daisakusen - commented disassembly",
        claim="Gorby's pipeline, by Compile for the MSX2 (1991): pairs of pipes that fall into a well, water "
              "that comes in on the right and looks for an outlet on the left, and a pipeline from Japan to "
              "Moscow drawn on the map piece by piece. One disk with no file system, read by sectors with the "
              "same loader as Puyo Puyo, and music for PSG, MSX-MUSIC and MSX-AUDIO.",
        ficha=["Compile / Tokuma Shoten - <b>(c) 1991</b>", "<b>1 disk</b> of 720 KB", "<b>MSX2</b> (V9938)",
               "Dump <b>b42d7acb</b>"],
        aviso="<b>There are no screenshots here.</b> The screens and the graphics sheets are drawn by <b>our own "
              "code</b>, which reads the data from the disk and repeats the game's commands (tools/graficos.py, "
              "pantallas.py, dibujos.py). The games in the GIFs are played by a bot of ours (tools/bot.py) in our "
              "own emulator (tools/maquina.py), which is also used to check everything, frame by frame.",
    ),
}

BLOQUES = {"es": ["El juego", "Curiosidades", "Por dentro"], "en": ["The game", "Curiosities", "Under the hood"]}

PAGINAS = [
    [("THE-GAME.html", "EL-JUEGO.html", "The game", "El juego",
      "the well, the pieces, the water, the three special pieces, the score, the stages and levels, the visitors "
      "and the ending",
      "el pozo, las piezas, el agua, las tres piezas especiales, los puntos, las fases y niveles, las visitas y "
      "el final"),
     ("THE-MUSIC.html", "LA-MUSICA.html", "The music", "La m&uacute;sica",
      "every tune in its three versions (PSG, MSX-MUSIC, MSX-AUDIO), from the disk's own sound engine",
      "todas las m&uacute;sicas en sus tres versiones (PSG, MSX-MUSIC, MSX-AUDIO), con el motor del propio disco"),
     ("THE-PICTURES.html", "LOS-DIBUJOS.html", "The pictures", "Los dibujos",
      "the credits, the title, the map of the nine stages, the girl with the flags, the pieces and every sprite",
      "los cr&eacute;ditos, el t&iacute;tulo, el mapa de las nueve fases, la chica de las banderas, las piezas "
      "y todos los sprites")],
    [("CURIOSITIES.html", "CURIOSIDADES.html", "Curiosities", "Curiosidades",
      "the water that vanishes going down, the level after 10, a balloon frame nobody sees, the letter Z and "
      "the file list of the development disk with its 1991 dates",
      "el agua que desaparece al bajar, el nivel despu&eacute;s del 10, un dibujo del globo que nadie ve, la "
      "letra Z y la lista de ficheros del disco de desarrollo con sus fechas de 1991")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "the map of the disk, the loader shared with Puyo Puyo, the program, the sound engine and how everything "
      "is checked",
      "el mapa del disco, el cargador compartido con Puyo Puyo, el programa, el motor de sonido y c&oacute;mo "
      "se coteja todo")],
]

VIEJAS = {}

LOGOTIPO = "titulo.png"
