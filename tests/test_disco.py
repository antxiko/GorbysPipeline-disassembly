"""El mapa del disco (tools/disco.py): los modulos no se pisan y lo que queda fuera es relleno 0xE5."""
import os
import sys
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "tools"))
import disco as D  # noqa: E402


PROG_SHA1 = "a031a00a40b1395e2b8823ab2086153cbccb5857"   # sha1 de 0x0100-0x1FA8 del residente de Puyo Puyo (PUYOPUYO_DISAM)


class Disco(unittest.TestCase):
    def test_sin_solapes_y_relleno(self):
        d = D.disco()
        self.assertEqual(len(d), 1440 * D.SECTOR)
        pos = 0
        for a, b in D.cubierto():
            self.assertGreaterEqual(a, pos, "modulos solapados en %X" % a)
            self.assertEqual(set(d[pos:a]) - {0xE5}, set(), "bytes sin modulo en %X-%X" % (pos, a))
            pos = b
        self.assertEqual(set(d[pos:]) - {0xE5}, set())

    def test_arranque_lee_el_programa(self):
        d = D.disco()
        # arr:C03E ld de,0580h / ld hl,1F00h / ld c,2Fh / call F37D / jp 0100h
        self.assertEqual(d[0x3E:0x4C], bytes.fromhex("118005" "21001f" "0e2f" "cd7df3" "c30001"))
        self.assertEqual(D.PROG // D.SECTOR, 0x580)

    def test_bloques_de_codigo(self):
        d = D.disco()
        for n in D.CODIGO:                       # di / ld hl,C3F1h: se ejecuta en 0x4000 (m01:4000)
            self.assertEqual(d[n * D.BLOQUE:n * D.BLOQUE + 4], bytes.fromhex("f321f1c3"))

    def test_residente_de_puyo(self):
        """El residente es el de Puyo Puyo en 0x0100-0x1FA8 (lo mismo que dicen las notas copiadas de alli):
        se comprueba con el hash de esos bytes, sin necesitar el disco de Puyo."""
        import hashlib
        d = D.disco()
        prog = d[D.PROG:D.PROG + 0x1FA9 - 0x0100]
        self.assertEqual(hashlib.sha1(prog).hexdigest(), PROG_SHA1)


if __name__ == "__main__":
    unittest.main()
