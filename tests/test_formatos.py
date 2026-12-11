"""Los formatos del disco leidos con codigo propio y cotejados con el juego ejecutado en tools/maquina.py:
el comprimido de los graficos (tools/graficos.py), la lista de ficheros de desarrollo (sectores 14-17) y la musica
(tools/partitura.py)."""
import os
import struct
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "tools"))
import disco as D  # noqa: E402
import graficos as G  # noqa: E402
import partitura as P  # noqa: E402
import dibujos as DB  # noqa: E402
import pantallas as PA  # noqa: E402


def ejecuta(cuadros, mira, teclas=()):
    """El juego desde el arranque; teclas: cuadros en los que se pulsa espacio (fila 8 bit 0) 6 cuadros;
    mira(cuadro, maquina) en cada cuadro."""
    from maquina import Maquina
    m = Maquina()
    m.arranca()
    for c in range(cuadros):
        if c in teclas:
            m.teclas[8] = 0xFE
        if c - 6 in teclas:
            m.teclas[8] = 0xFF
        m.cuadro(1)
        mira(c, m)


class Graficos(unittest.TestCase):
    def test_cada_bloque_acaba_en_su_cero(self):
        # tras el comprimido (o los tres del bloque 7), ceros hasta el final del sector y luego 0xE5
        for n, destinos in G.VOLCADOS:
            b = G.bloque(n)
            i = 0
            for _ in destinos:
                _, i = G.descomprime(b, i)
            fin = (i + D.SECTOR - 1) // D.SECTOR * D.SECTOR
            self.assertEqual(fin, D.LARGO[n], "bloque %d" % n)
            self.assertEqual(set(b[i:fin]), {0}, "bloque %d" % n)

    def test_la_vram_del_juego_es_la_del_decodificador(self):
        v, _ = G.vram()
        creditos = G.descomprime(G.bloque(9))[0]
        vistas = {}

        def mira(c, m):
            if c in (100, 300):
                vistas[c] = bytes(m.vdp.vram)
        ejecuta(301, mira)
        # cuadro 100: los creditos en la pagina 0; cuadro 300 (el titulo): las cuatro paginas como las deja m01:4000
        self.assertEqual(vistas[100][:0x6000], creditos)
        cien = vistas[300]
        for a, b in ((0, 0x7000), (0x8000, 0x20000)):
            self.assertEqual(cien[a:b], bytes(v[a:b]), "VRAM %05X-%05X" % (a, b))


class Sprites(unittest.TestCase):
    def test_la_tabla_de_patrones_de_la_partida(self):
        # espacio en el titulo y en la tabla: la partida; el agua sale hacia la izquierda (direccion 3): el grifo con
        # la linea 0xD9 de la reserva (m01:5A65)
        vista = {}

        def mira(c, m):
            if c == 899:
                vista["t"] = bytes(m.vdp.vram[0x7000:0x7800])
        ejecuta(900, mira, teclas=(300, 600))
        self.assertEqual(vista["t"], bytes(DB.vram_partida([(0xD9, 0xE6, 1)])[0x7000:0x7800]))

    def test_las_listas(self):
        ls = DB.listas()
        self.assertEqual(len(ls), 55)
        self.assertEqual(ls[0], [])
        self.assertEqual(len(ls[0x34]), 16)          # el fuego grande: 4 x 4 sprites
        # en 16 x 16 el VDP no mira los 2 bits bajos del numero: solo el cohete (0x29, 0x2A) y el globo (0x2B, 0x2C)
        # piden 0xEA / 0xFA, que son 0xE8 / 0xF8 otra vez. El 0xEC / 0xFC del globo tiene dibujo y no sale nunca.
        raros = sorted({k for k, s in enumerate(ls) for _, _, n, _ in s if n % 4})
        self.assertEqual(raros, [0x29, 0x2A, 0x2B, 0x2C])
        globo = DB.vram_partida([(0xD3, 0xEE, 2)])
        self.assertTrue(any(globo[0x7000 + 0xEC * 8:0x7000 + 0xEC * 8 + 32]))


class Pantallas(unittest.TestCase):
    """Las rutinas de dibujo pasadas a Python (tools/pantallas.py) contra el juego en tools/maquina.py."""

    def test_records_y_fase_1(self):
        vistas = {}

        def mira(c, m):
            if c in (449, 700):
                vistas[c] = bytes(m.vdp.vram)
        ejecuta(701, mira, teclas=(300, 600))
        self.assertEqual(vistas[449][0x18000:0x1E000], bytes(PA.tabla_records().vram[0x18000:0x1E000]))
        o, _ = PA.monta_fase(1, 1)
        self.assertEqual(vistas[700][0:0x6000], bytes(o.vram[0:0x6000]))

    def test_mapa_forzado(self):
        # en la partida, desde el bucle (m01:40D7), la fase 3 en 0xC80C y a m01:6461 (LA FASE HECHA)
        from maquina import Maquina
        m = Maquina()
        m.arranca()
        for c in range(760):
            m.teclas[8] = 0xFE if c in range(300, 306) or c in range(600, 606) else 0xFF
            m.cuadro(1)
        while m.pc != 0x40D7:
            m._paso()
        m.ram[0xC80C] = 3
        m.pc, m.sp = 0x6461, 0xD800
        m.cuadro(320)
        self.assertEqual(m.ram[0xC80C], 4)
        self.assertEqual(bytes(m.vdp.vram[0x10000:0x16000]), bytes(PA.mapa(3).vram[0x10000:0x16000]))


class ListaDeFicheros(unittest.TestCase):
    def test_los_tamanos_son_lo_grabado(self):
        d = D.disco()
        grabado = {1: 0x2A40}            # m01: GOL.COM, lo que sigue es otro programa (0x6A40-0x6BFF)
        for n, destinos in G.VOLCADOS:
            i = 0
            for _ in destinos:
                _, i = G.descomprime(G.bloque(n), i)
            grabado[n] = i
        grabado[2] = P.FIN - P.ORG       # la musica
        grabado[44] = 0x1FA9 - 0x0100    # el residente, como el de Puyo Puyo
        for n, largo in grabado.items():
            e = d[14 * D.SECTOR + 32 * n:14 * D.SECTOR + 32 * n + 32]
            self.assertEqual(e[0], 1, "bloque %d" % n)
            self.assertEqual(struct.unpack_from("<H", e, 0x12)[0], largo, "bloque %d %s" % (n, e[1:12]))
        self.assertEqual(d[14 * D.SECTOR + 32 * 1 + 1:14 * D.SECTOR + 32 * 1 + 12], b"GOL     COM")
        self.assertEqual(d[14 * D.SECTOR + 32 * 44 + 1:14 * D.SECTOR + 32 * 44 + 12], b"DMTINY  SYS")


class Musica(unittest.TestCase):
    def test_recorrido(self):
        m, n = P.recorre()
        self.assertEqual(n, 24)
        self.assertEqual(m.avisos, [])
        libres = [(a, b) for a, b, q in P.tramos(m) if q is None]
        # lo que el motor no recorre: tablas e instrumentos que nadie pide y dos bytes tras un salto (src/d02.mano)
        self.assertEqual(sum(b - a for a, b in libres), 607)
        self.assertIn((0x8E9F, 0x8EA1), libres)

    def test_el_juego_pide_lo_que_dice_la_tabla(self):
        # el sonido 1 suena en el titulo: los canales del motor (0x28 bytes desde 0x07EB, prog2:0A59; +00 el estado,
        # +14 el numero del sonido) lo dicen
        pedidos = set()

        def mira(c, m):
            for k in range(14):
                if m.ram[0x07EB + 0x28 * k]:
                    pedidos.add(m.ram[0x07EB + 0x28 * k + 0x14])
        ejecuta(300, mira)
        self.assertIn(1, pedidos)


if __name__ == "__main__":
    unittest.main()
