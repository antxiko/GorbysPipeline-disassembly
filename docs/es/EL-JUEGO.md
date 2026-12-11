# El juego

*Gorby no Pipeline Daisakusen* («la gran operación del oleoducto de Gorby») es un juego de piezas que caen:
parejas de trozos de tubería bajan a un pozo y el agua, que entra por la derecha, tiene que encontrar camino
hasta una boca de la izquierda. Cada tubería que llega lleva el oleoducto un paso más allá en el mapa, de Japón
a Moscú.

Todo lo de esta página sale del código (m01, el único módulo de programa) y se ha comprobado ejecutando el juego
en nuestro emulador (tools/maquina.py). Los GIF son partidas que juega un bot nuestro (tools/bot.py) en ese
emulador.

## Del título al pozo

Los créditos, el título (música 1) y la tabla de récords. En la tabla, los cursores eligen el **nivel de
salida, 1, 3, 5 o 7**, y espacio o SHIFT empiezan la partida (m01:42C0). Sin tocar nada, a los 1.200 cuadros (20 segundos) la tabla vuelve
al título: no hay demostración.

<img src="../imagenes/arranque.gif" alt="Créditos y título" width="512">
<img src="../imagenes/records.png" alt="La tabla de récords" width="512">

## El pozo

Diez columnas y catorce filas de casillas de 12 x 12 (m01:57C1). En la pared de la derecha están los **grifos**
del agua (9) y en la de la izquierda las **bocas de llegada** (0x0A); en qué filas hay de cada depende de la fase
(dos bytes por fase, un bit por fila). El marcador, con STAGE, LEVEL, PIPES y SCORE, está a la izquierda, con la
chica de las banderas debajo.

<img src="../imagenes/get_ready.png" alt="GET READY" width="512">

Las piezas (m01:58F5), de la página 3 de la memoria de vídeo: cuatro codos y dos rectos, el bloque (7) que dejan
las tuberías, la pared y las dos clases de boca; la fila de abajo es lo mismo con agua.

<img src="../imagenes/casillas.png" alt="Las casillas del pozo" width="308">

## Las parejas

La pareja siguiente espera en la caja de arriba (el objeto 7). La pareja entra por arriba frenando 60 cuadros y
cae a la velocidad de la fase más la del nivel. Espacio o SHIFT la giran 90 grados si hay sitio; izquierda y
derecha la mueven 12 puntos (y repiten cada 3 cuadros tras 8); abajo la deja caer rápido. Cuando toca suelo aún
se puede mover 30 cuadros; si solo toca una mitad, esa se queda y la otra sigue cayendo sola.

Las parejas salen al azar de una tabla de 128 (m01:56F6). **Las 96 primeras son solo de codos**; los rectos
solo salen en las 32 últimas, así que una pareja de cada cuatro lleva un recto.

Si al llegar una pareja nueva la columna de entrada está ocupada, se acabó la partida (m01:5E91).

<img src="../imagenes/partida.gif" alt="Una partida, jugada por nuestro bot" width="512">

## El agua

El agua (el objeto 2, m01:59E6) sale del **grifo más bajo** de la derecha hacia la izquierda. Cada vez que
cambia el tablero corre lo que puede: cada pieza tiene una tabla de conexiones (m01:5AED) que dice, según por
dónde entra el agua, por dónde sale. Cada casilla llena se pone azul, con un sonido, cada 6 cuadros. Si el agua
llega a una pieza por la que no puede pasar, se vacía de todo el tablero y vuelve a probar desde el **grifo
siguiente hacia arriba**; cuando ya no quedan grifos, se acabó la partida.

Cuando el agua llega a una boca de la izquierda, **la tubería está hecha** (m01:5B8F):

- cuenta las piezas de la tubería y marca todo lo que está encima de sus tramos que miran hacia arriba;
- vacía las filas que hay por debajo del punto más bajo de la tubería, contando las casillas y los bloques que
  quita;
- la tubería desaparece, lo marcado se vuelve **bloque** (7) y cae todo.

PIPES baja uno. Al llegar a 0, STAGE CLEAR: la chica baila (música 0x0C) y sale el mapa.

<img src="../imagenes/fase_hecha.gif" alt="La última tubería de una fase y el mapa" width="512">

## Los puntos

Por cada tubería (m01:636B):

    (piezas - 1) x 10  +  casillas vaciadas x piezas  +  bloques x piezas x 5

y eso se suma no una vez sino **(nivel - 1) x 9 + fase** veces: cuanto más lejos, más vale cada tubería. Los
puntos son ocho cifras BCD y se paran en 99.999.999. El marcador los enseña con **un 0 detrás** que no pinta
ningún código (es parte del fondo): en pantalla, cada puntuación es diez veces la de la memoria.

## Las tres piezas especiales

Cada 20 parejas (y 2 más cada vez: 20, 22, 24...) la caja trae una pieza especial en vez de una pareja, las tres
por turno (m01:5695):

- **0x0C, la que sube** (dibujo 0x2F): cae como una casilla; si se queda justo en la punta del agua, todo el
  tablero sube cuatro filas y por abajo entran cuatro filas de bloques, con los grifos y el agua (m01:69C3). Si
  algo se sale por arriba, se acabó la partida.
- **0x0F, la taladradora** (dibujo 0x33, dos casillas): cae y gira como una pareja; al tocar, baja borrando las
  casillas que pisa: cuatro filas tumbada, hasta abajo de pie.
- **0x13, la que borra una fila** (dibujo 0x31): si se queda en la punta del agua, sus dos mitades se abren
  hasta las paredes y se borran las piezas de esa fila, que puntúan como una tubería de una pieza.

Las especiales no se quedan en el pozo: al acabar, llega la pareja siguiente.

## Fases y niveles

Nueve fases por nivel. Cada fase tiene su velocidad, sus grifos y bocas y su música (de la 2 a la 10); cada nivel
(m01:41D6) suma velocidad y dice cuántas tuberías pide cada fase:

| Nivel | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|
| Tuberías por fase | 2 | 2 | 2 | 3 | 3 | 3 | 4 | 4 | 4 | 5 |
| Velocidad de más | 0 | 8 | 8 | 16 | 16 | 24 | 32 | 40 | 40 | 48 |

No hay nivel 11: ver [Curiosidades](CURIOSIDADES.html).

## El mapa

Tras cada fase sale el mapa de Asia y el oleoducto se pinta tramo a tramo: 40 tramos de 8 x 8 en total (6, 4,
8, 5, 2, 3, 4, 2 y 6 por fase), del este a Moscú (m01:6461, lista m01:6561). Tras la novena, los fuegos
artificiales: dos objetos 0x17 durante 480 cuadros, y el nivel siguiente desde la fase 1.

<img src="../imagenes/final.gif" alt="El final de un nivel" width="512">

## Las visitas

A los 100.000, 1.000.000 y 5.000.000 puntos (en pantalla) alguien cruza la pantalla de derecha a izquierda, una vez por partida
cada uno, con su aviso (m01:5EF1); mientras cruza, la chica de las banderas las mueve cuatro veces más deprisa.
No dan puntos. Por encima de 9.999.990 ya no sale ninguno.

<img src="../imagenes/visita_1.gif" alt="La primera visita" width="512">
<img src="../imagenes/visita_2.gif" alt="La segunda visita, el globo" width="512">
<img src="../imagenes/visita_3.gif" alt="La tercera visita" width="512">

## Pausa y fin

STOP para el juego: se van los sprites y sale COFFEE BREAK; otro STOP sigue (m01:4E81).

<img src="../imagenes/pausa.gif" alt="COFFEE BREAK" width="512">

GAME OVER suena con la música 0x0D hasta 600 cuadros (o hasta un botón). Luego, si los puntos o la fase-nivel
entran en la tabla, NAME ENTRY: tres letras con los cursores y el botón.

<img src="../imagenes/game_over.gif" alt="GAME OVER" width="512">
