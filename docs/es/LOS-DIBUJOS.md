# Los dibujos

El juego es de mapa de bits (SCREEN 5: aquí 256 x 192, 16 colores de 512). Todos sus gráficos están en **siete
bloques de datos** del disco (del 3 al 9), comprimidos con un RLE sencillo (m01:4BAE: 0 acaba, 0x80|n repite n
veces el byte siguiente y si no se copian n bytes). Al arrancar se descomprimen en las cuatro páginas de la
memoria de vídeo, y el chip de vídeo copia cada pieza de allí con sus órdenes.

Todas las imágenes de esta página salen de **descomprimir los bloques del disco con código nuestro**
(tools/graficos.py) y de repetir las órdenes de copia del juego (tools/pantallas.py, dibujos.py), cada una con la
paleta que carga el código para esa pantalla (m01:4EAA título, 4ECA mapa y final, 4EEA partida, 4F0A créditos).
La tabla de récords y GET READY montadas así son byte a byte la pantalla del juego ejecutado en nuestro emulador.
Las imágenes están a su tamaño real, enseñadas al doble.

## Créditos y título

Bloque 9, página 0: los créditos (Tokuma Shoten Intermedia, Compile y la idea del juego de Masato Wakabayashi).
Bloque 4, página 1: el título.

<img src="../imagenes/creditos.png" alt="Los créditos" width="512">
<img src="../imagenes/titulo.png" alt="El título" width="512">

## Las pantallas

El pozo vacío y su marco (bloque 3, página 0) y la tabla de récords (bloque 6, página 3) como están en memoria, y
la tabla con los récords de fábrica escritos por las rutinas del juego.

<img src="../imagenes/partida_fondo.png" alt="La pantalla de la partida, vacía" width="512">
<img src="../imagenes/records_fondo.png" alt="El fondo de la tabla de récords" width="512">
<img src="../imagenes/records.png" alt="La tabla de récords" width="512">
<img src="../imagenes/get_ready.png" alt="La fase 1 con GET READY" width="512">

## El mapa

Bloque 5, página 2: el mapa de Asia con el recorrido del oleoducto ya pintado en negro. Al empezar la partida,
m01:65D1 tapa los 40 tramos con trozos de mapa limpio (líneas 240-255 de la página 2), y cada fase hecha vuelve
a pintar los suyos, uno a uno, desde la página 3 (líneas 192-207). Abajo, el bloque 5 como está en el disco, y el
mapa tras la primera fase y tras la novena.

<img src="../imagenes/mapa.png" alt="Bloque 5: el mapa" width="512">
<img src="../imagenes/mapa_1.png" alt="El mapa tras la fase 1" width="512">
<img src="../imagenes/mapa_9.png" alt="El mapa tras la fase 9" width="512">

## Lo de debajo de las páginas

Por debajo de la línea 192 de cada página, fuera de la vista, el bloque 7 deja las piezas de las que copia el
juego:

Página 1: la chica de las banderas en sus dos posturas, sus caras y un recuadro de aviso.

<img src="../imagenes/bloque7_chica.png" alt="La chica de las banderas" width="512">

Página 2: las letras y cifras de los carteles y del marcador, y los trozos de mapa limpio. Entre medias, las
líneas 224-239 guardan los patrones de sprite de los fuegos artificiales.

<img src="../imagenes/bloque7_letras.png" alt="Las letras y las cifras" width="512">
<img src="../imagenes/bloque7_mapa_limpio.png" alt="Trozos de mapa limpio" width="512">

Página 3: los 40 tramos del oleoducto, los dibujos de la chica pequeña de arriba a la derecha y las casillas del
pozo, secas y con agua.

<img src="../imagenes/bloque7_tramos.png" alt="Los tramos del oleoducto" width="512">
<img src="../imagenes/bloque7_chica_pequena.png" alt="La chica pequeña" width="512">
<img src="../imagenes/bloque7_casillas.png" alt="Las casillas" width="512">

## Los sprites

Los patrones de los sprites viven en una reserva (el bloque 8, en 0x6000) y el juego copia los que necesita a la
tabla de patrones (0x7000) sobre la marcha: la punta del agua para cada dirección, las piezas especiales, las
visitas, los fuegos. Estos son los **55 dibujos** de la lista m01:4F2A, cada uno montado con sus sprites
(posición, patrón, color) y los patrones que hay puestos cuando el juego lo enseña.

<a class="amplia" href="../imagenes/dibujos.png"><img src="../imagenes/dibujos.png" alt="Los 55 dibujos de sprites" width="880"></a>
