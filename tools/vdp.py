#!/usr/bin/env python3
"""Un V9938 de dibujo para SCREEN 5 (G4): la VRAM de 128 KB y las ordenes de copia y relleno que usa el juego.

No ejecuta nada del juego: recibe las ordenes de 15 bytes tal como estan en sus tablas (lo que m01:58D8 manda a
R#32-R#46: SX, SY, DX, DY, NX, NY en palabras, COLOR, ARGUMENTO y la ORDEN) y las aplica a la VRAM.

SCREEN 5: 4 bits por punto, el de la izquierda en los 4 bits altos; 128 bytes por linea y 1024 lineas (4 paginas
de 256). Ordenes: HMMV 0xC0, HMMM 0xD0, YMMM 0xE0 (por bytes); LMMV 0x8x, LMMM 0x9x (por puntos, con operacion
logica: 0 IMP, 1 AND, 2 OR, 3 XOR, 4 NOT; +8 T = el color 0 no se pinta). ARG: bit 2 DIX (hacia la izquierda),
bit 3 DIY (hacia arriba).
"""

ANCHO = 256
LINEAS = 1024


class Vdp:
    def __init__(self, vram=None):
        self.vram = bytearray(vram) if vram is not None else bytearray(0x20000)

    # ------------------------------------------------------------------ puntos y bytes
    def punto(self, x, y):
        b = self.vram[((y & 1023) << 7) | ((x & 255) >> 1)]
        return b & 15 if x & 1 else b >> 4

    def pon_punto(self, x, y, c, op=0):
        a = ((y & 1023) << 7) | ((x & 255) >> 1)
        b = self.vram[a]
        d = b & 15 if x & 1 else b >> 4
        t = op & 8
        op &= 7
        if t and c == 0:
            return
        if op == 1:
            c &= d
        elif op == 2:
            c |= d
        elif op == 3:
            c ^= d
        elif op == 4:
            c = ~c & 15
        if x & 1:
            self.vram[a] = (b & 0xF0) | c
        else:
            self.vram[a] = (b & 0x0F) | (c << 4)

    # ------------------------------------------------------------------ las ordenes
    def orden(self, o):
        """Los 15 bytes de una orden (R#32-R#46)."""
        w = lambda i: o[i] | o[i + 1] << 8
        sx, sy, dx, dy, nx, ny = (w(0) & 511, w(2) & 1023, w(4) & 511, w(6) & 1023, w(8) & 511, w(10) & 1023)
        clr, arg, cmd = o[12], o[13], o[14]
        nx = nx or 512
        ny = ny or 1024
        ix = -1 if arg & 4 else 1
        iy = -1 if arg & 8 else 1
        hi = cmd >> 4
        op = cmd & 15
        if hi == 0xC:          # HMMV: bytes del color
            self._bytes_v(dx, dy, nx, ny, clr, ix, iy)
        elif hi == 0xD:        # HMMM
            self._bytes_m(sx, sy, dx, dy, nx, ny, ix, iy)
        elif hi == 0xE:        # YMMM: desde DX hasta el borde, de SY a DY
            n = (ANCHO - dx) if ix > 0 else dx + 1
            self._bytes_m(dx, sy, dx, dy, n, ny, ix, iy)
        elif hi == 0x8:        # LMMV
            for j in range(ny):
                for i in range(nx):
                    self.pon_punto(dx + i * ix, dy + j * iy, clr & 15, op)
        elif hi == 0x9:        # LMMM
            for j in range(ny):
                for i in range(nx):
                    self.pon_punto(dx + i * ix, dy + j * iy, self.punto(sx + i * ix, sy + j * iy), op)
        elif hi == 0:          # STOP
            return
        else:
            raise ValueError("orden 0x%02X sin hacer" % cmd)

    def _bytes_v(self, dx, dy, nx, ny, clr, ix, iy):
        n = nx // 2
        for j in range(ny):
            y = (dy + j * iy) & 1023
            for i in range(n):
                x = (dx // 2 + i * ix) & 127
                self.vram[(y << 7) | x] = clr

    def _bytes_m(self, sx, sy, dx, dy, nx, ny, ix, iy):
        n = nx // 2
        for j in range(ny):
            ys = (sy + j * iy) & 1023
            yd = (dy + j * iy) & 1023
            for i in range(n):
                xs = (sx // 2 + i * ix) & 127
                xd = (dx // 2 + i * ix) & 127
                self.vram[(yd << 7) | xd] = self.vram[(ys << 7) | xs]

    # ------------------------------------------------------------------ lo que se ve, con los sprites
    def indices(self, r, alto=212):
        """Lo que se ve, como numeros de color (256 x alto): la pagina de R#2 con el desplazamiento vertical de R#23
        y encima los sprites del modo 2 (manual del V9938): la tabla de atributos en ((R#11 & 3) << 15 |
        (R#5 & 0xF8) << 7) + 0x200 y la de colores 0x200 antes; los dibujos en (R#6 & 0x3F) << 11; R#1 bit 1 = 16 x 16,
        bit 0 = doble; R#8 bit 1 (SPD) = sin sprites. Y = 216 acaba la lista; cada sprite empieza en la linea Y + 1;
        de cada linea solo se ven los 8 primeros. El byte de color de cada linea: bit 7 EC (32 puntos a la
        izquierda), bit 6 CC (va con el sprite anterior que no lo tiene: misma prioridad y, donde se pisan, los colores
        con OR; sin ese anterior en la linea no se ve), bits 0-3 el color (0 no se pinta: se ve lo de detras)."""
        out = bytearray(256 * alto)
        pag = (r[2] >> 5) & 3
        for y in range(alto):
            fila = ((pag << 8) | ((y + r[23]) & 255)) << 7
            for xb in range(128):
                v = self.vram[fila + xb]
                out[256 * y + 2 * xb] = v >> 4
                out[256 * y + 2 * xb + 1] = v & 15
        if r[8] & 2:
            return out
        base = ((r[11] & 3) << 15) | ((r[5] & 0xF8) << 7)
        atr, col, pat = base + 0x200, base, (r[6] & 0x3F) << 11
        tam = 16 if r[1] & 2 else 8
        mag = 2 if r[1] & 1 else 1
        for y in range(alto):
            linea = (y + r[23]) & 255
            vis = []
            for i in range(32):
                sy = self.vram[atr + 4 * i]
                if sy == 216:
                    break
                fila = (linea - sy - 1) & 255
                if fila < tam * mag:
                    vis.append((i, fila // mag))
                    if len(vis) == 8:
                        break
            if not vis:
                continue
            grupos = []
            for i, f in vis:
                c = self.vram[col + 16 * i + f]
                x = self.vram[atr + 4 * i + 1] - (32 if c & 0x80 else 0)
                p = self.vram[atr + 4 * i + 2] & (0xFC if tam == 16 else 0xFF)
                bits = self.vram[pat + 8 * p + f] << 8
                if tam == 16:
                    bits |= self.vram[pat + 8 * p + 16 + f]
                else:
                    bits = bits & 0xFF00
                s = (x, bits, c & 15)
                if c & 0x40:
                    if grupos:
                        grupos[-1].append(s)
                else:
                    grupos.append([s])
            for px in range(256):
                for g in grupos:
                    color, hay = 0, False
                    for x, bits, c in g:
                        d = (px - x) // mag
                        if 0 <= d < 16 and bits & (0x8000 >> d):
                            color |= c
                            hay = True
                    if hay and color:
                        out[256 * y + px] = color
                        break
        return out

    def imagen(self, r, paleta, alto=212):
        """indices() a una imagen PIL de paleta (paleta: 16 colores RGB)."""
        from PIL import Image
        im = Image.frombytes("P", (256, alto), bytes(self.indices(r, alto)))
        p = []
        for c in paleta:
            p += list(c)
        im.putpalette(p + [0] * (768 - len(p)))
        return im

    # ------------------------------------------------------------------ a imagen
    def pagina(self, n, paleta, alto=212, desde=0):
        """La pagina n (0-3) como imagen RGB de 256 x alto desde la linea `desde`."""
        from PIL import Image
        im = Image.new("RGB", (ANCHO, alto))
        px = im.load()
        base = n * 256 + desde
        for y in range(alto):
            fila = ((base + y) & 1023) << 7
            for xb in range(128):
                v = self.vram[fila + xb]
                px[2 * xb, y] = paleta[v >> 4]
                px[2 * xb + 1, y] = paleta[v & 15]
        return im


def paleta_rgb(b):
    """32 bytes de paleta del juego (0RRR0BBB, 00000GGG) a 16 colores RGB."""
    out = []
    for i in range(16):
        rb, g = b[2 * i], b[2 * i + 1]
        out.append(tuple(v * 255 // 7 for v in ((rb >> 4) & 7, g & 7, rb & 7)))
    return out
