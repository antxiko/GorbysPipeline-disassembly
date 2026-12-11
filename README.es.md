# Gorby no Pipeline Daisakusen - desensamblado

*(Also [in English](README.md).)*

El desensamblado de **Gorby no Pipeline Daisakusen** (Compile / Tokuma Shoten, 1991) para MSX2: un disco de
720 KB sin ficheros, leído por sectores con el mismo cargador que el Puyo Puyo de Compile.

- Los **14 módulos** reensamblan byte a byte, y con ellos se rehace **el disco entero** (`make verify`, sha1).
- **7.035 instrucciones**, el 51,3 % comentadas; 763 rutinas y ninguna floja; ningún byte sin identificar.
- Cada imagen sale de descomprimir los gráficos del disco con código nuestro y repetir las órdenes de copia del
  juego; los GIF son partidas que juega nuestro bot en nuestro propio emulador (`tools/maquina.py`), que también
  sirve para cotejarlo todo.
- La música, en sus tres versiones (PSG, MSX-MUSIC, MSX-AUDIO), sale de ejecutar el motor de sonido del propio
  disco y sintetizar los chips con código nuestro, y está cotejada con el juego.

## Las páginas

- [El juego](docs/es/EL-JUEGO.md) · [La música](docs/es/LA-MUSICA.md) · [Los dibujos](docs/es/LOS-DIBUJOS.md)
- [Curiosidades](docs/es/CURIOSIDADES.md)
- [Por dentro](docs/es/POR-DENTRO.md)

## Rehacerlo

La imagen del disco no se distribuye. Pon la tuya en la raíz como `gorby.dsk` (sha1
`b42d7acbf3c7b563eb4b56ab314d59e81438fe83`) y ejecuta `make`. Los detalles, en
[Por dentro](docs/es/POR-DENTRO.md).

## Legal

El juego es de Compile, Tokuma Shoten y sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los
comentarios, el análisis y la documentación de aquí.
