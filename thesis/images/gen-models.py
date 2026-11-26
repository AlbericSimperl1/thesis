# Builds moser-geometry.svg and araneo-geometry.svg in the style of RX.svg / tx-geometry.svg
# (same projection; axis letters are copied from RX.svg).
import math, re

here = __file__.replace("gen-models.py", "")
src = open(here + "RX.svg").read()
blocks, cur = [], None
for l in src.split("\n")[src.split("\n").index('  <g id="Layer_1" data-name="Layer 1">') + 1:]:
    if cur is None:
        if l.startswith("    <line"):
            blocks.append(l)
        elif l.startswith("    <g"):
            cur = [l]
    else:
        cur.append(l)
        if l == "    </g>":
            blocks.append("\n".join(cur)); cur = None
GZ, GY, GX = blocks[12], blocks[13], blocks[14]          # letters z, y, x of RX.svg
RXTIP = {"z": (384.0, 315.059), "y": (293.118, 202.98), "x": (226.18, 382.06)}
head = re.search(r"<defs>.*?</defs>", src, re.S).group(0)

OX, OY, S, K = 293.118, 315.059, 100.0, 0.7
tx, ty = 0.5, 0.8
BLUE, SH = "#0b4a6b", "#1f5fbf"


def P(x, y, z):
    return (OX + S * (z - K * x), OY - S * (y - K * x))


def pts(ps):
    return " ".join("%.2f,%.2f" % p for p in ps)


def ln(p, q, w=1, c="#000", extra=""):
    return '<line x1="%.2f" y1="%.2f" x2="%.2f" y2="%.2f" stroke="%s" stroke-width="%s"%s/>' % (p[0], p[1], q[0], q[1], c, w, extra)


def head_(tip, frm, c="#000", n=3.4):
    a = math.atan2(tip[1] - frm[1], tip[0] - frm[0]); w = 1.7
    b = (tip[0] - n * math.cos(a), tip[1] - n * math.sin(a))
    return '<polygon points="%s" fill="%s"/>' % (pts([tip, (b[0] - w * math.sin(a), b[1] + w * math.cos(a)), (b[0] + w * math.sin(a), b[1] - w * math.cos(a))]), c)


def arrow(p, q, w=1, c="#000"):
    a = math.atan2(q[1] - p[1], q[0] - p[0]); s = 3.2
    return ln(p, (q[0] - s * math.cos(a), q[1] - s * math.sin(a)), w, c) + head_(q, p, c)


def txt(p, s, c="#000", anchor="middle", style="italic", size=10):
    return ('<text x="%.2f" y="%.2f" fill="%s" font-family="New Computer Modern, Libertinus Serif, serif" font-size="%s" '
            'font-style="%s" text-anchor="%s" dominant-baseline="middle">%s</text>' % (p[0], p[1], c, size, style, anchor, s))


def loop(ctr, e1, e2, r):
    ps = [P(*(ctr[i] + r * (math.cos(t) * e1[i] + math.sin(t) * e2[i]) for i in range(3))) for t in (2 * math.pi * k / 120 for k in range(120))]
    return '<polygon points="%s" fill="#000" fill-opacity="0.18" stroke="#2a2b2c" stroke-width="1.3" stroke-linejoin="round"/>' % pts(ps)


def slab(b, c, tx, ty):
    f = lambda ps, col: '<polygon points="%s" fill="%s" stroke="%s" stroke-width="0.8" stroke-linejoin="round"/>' % (pts(ps), col, SH)
    return "\n".join([
        f([P(tx, -ty, b), P(tx, ty, b), P(tx, ty, c), P(tx, -ty, c)], "#a9c0e6"),
        f([P(-tx, ty, b), P(tx, ty, b), P(tx, ty, c), P(-tx, ty, c)], "#dbe6f7"),
        f([P(-tx, -ty, c), P(tx, -ty, c), P(tx, ty, c), P(-tx, ty, c)], "#c3d3ef")])


def letter(blk, key, tip):
    return '<g transform="translate(%.2f %.2f)">%s</g>' % (tip[0] - RXTIP[key][0], tip[1] - RXTIP[key][1], blk)


def dim(y, z0, z1, label):
    """dimension line below the slab, ticks hang from the lower front edge (x = tx, y = -ty)."""
    a, c = P(tx, -ty, z0), P(tx, -ty, z1)
    return "\n".join([ln((p[0], p[1] + 3), (p[0], y + 4), 0.5, "#555", ' stroke-dasharray="2 2"') for p in (a, c)] +
                      [ln((a[0], y), (c[0], y), 0.75), head_((a[0], y), (c[0], y)), head_((c[0], y), (a[0], y)),
                       txt(((a[0] + c[0]) / 2, y - 8), label)])


def axes(zlen, skip=None):
    """x, y and z axes from O; z hidden behind the slab between z0 and z1 (skip)."""
    o = []
    tx_, ty_ = P(0.96, 0, 0), P(0, 1.12, 0)
    o += [ln((OX, OY), tx_), head_(tx_, (OX, OY)), letter(GX, "x", tx_)]
    o += [ln((OX, OY), ty_), head_(ty_, (OX, OY)), letter(GY, "y", ty_)]
    tz = P(0, 0, zlen)
    segs = [(0, zlen)] if not skip else [(0, skip[0]), (skip[1], zlen)]
    for s0, s1 in segs:
        o.append(ln(P(0, 0, s0), P(0, 0, s1) if s1 != zlen else (tz[0] - 1.5, OY)))
    o += [head_(tz, (OX, OY)), letter(GZ, "z", tz)]
    return o


def write(name, body, vb):
    svg = '<svg xmlns="http://www.w3.org/2000/svg" viewBox="%s" width="%d" height="%d">%s\n%s\n</svg>\n' % (
        vb, 2 * float(vb.split()[2]), 2 * float(vb.split()[3]), head, "\n".join(body))
    open(here + name, "w").write(svg)


X, Y, Z = (1, 0, 0), (0, 1, 0), (0, 0, 1)

# ---- Moser: loop 1 (source, normal z, radius a) in O, plate b..c, loop 2 (observation point) in z = Zd ----
tx, ty = 0.8, 0.9
a, b, t, Zd, zend = 0.3, 1.1, 0.12, 2.6, 3.1
c = b + t
ax = axes(zend, (b - K * tx, c))
body = [*ax[:6], loop((0, 0, 0), X, Y, a), *ax[6:]]
# dimensions above the plate: r1 = b, r2 = Zd - b, r1 + r2 = Zd; ticks end at the loops / the top edge of the plate
top = P(-tx, ty, 0)[1] - 22
def hdim(y, x0, x1, label, ends):
    o = [ln((x, y0), (x, y - 4), 0.5, "#555") for x, y0 in ((x0, ends[0]), (x1, ends[1]))]
    o += [ln((x0, y), (x1, y), 0.75), head_((x0, y), (x1, y)), head_((x1, y), (x0, y)), txt(((x0 + x1) / 2, y - 8), label)]
    return "\n".join(o)
xl, xp, xr = P(0, 0, 0)[0], P(-tx, 0, b)[0], P(0, 0, Zd)[0]
body += [hdim(top, xl, xp, "r<tspan font-size='7' dy='3'>1</tspan><tspan dy='-3'> = b</tspan>", (P(0, a, 0)[1] - 6, P(-tx, ty, b)[1] - 3)),
         hdim(top, xp, xr, "r<tspan font-size='7' dy='3'>2</tspan>", (P(-tx, ty, b)[1] - 3, P(0, a, Zd)[1] - 6)),
         hdim(top - 30, xl, xr, "r<tspan font-size='7' dy='3'>1</tspan><tspan dy='-3'> + r</tspan><tspan font-size='7' dy='3'>2</tspan><tspan dy='-3'> = Z</tspan>",
              (top, top))]
body += [slab(b, c, tx, ty)]
body += [ln(P(0, 0, c), P(0, 0, zend - 0.015), 1), head_(P(0, 0, zend), P(0, 0, c)), letter(GZ, "z", P(0, 0, zend)),
         loop((0, 0, Zd), X, Y, a)]
# radius a and current i
r1 = P(0, a, 0)
body += [ln((OX, OY), r1, 2.2, BLUE), txt((r1[0] - 9, (r1[1] + OY) / 2 - 4), "a", BLUE)]
q = P(0, -a, 0)
body += [arrow(P(-0.14, -a, 0), P(0.14, -a, 0), 1.3), txt((q[0] + 4, q[1] + 18), "i")]
yb = P(tx, -ty, 0)[1] + 22
body += [dim(yb, b, c, "t")]
for zz, l1, l2 in ((0, "loop 1", "source"), (Zd, "loop 2", "observation point")):
    body += [txt((P(0, 0, zz)[0], OY + 60), l1, style="normal"), txt((P(0, 0, zz)[0], OY + 73), l2, style="normal")]
write("moser-geometry.svg", body, "180 95 440 395")

# ---- Araneo: symmetric set-up, TX and RX loops (normal y) at distance d from the slab, seen from slightly above ----
OX, KV = 300.0, 0.3
P = lambda x, y, z: (OX + S * z, OY - S * (y - KV * x))      # z horizontal, x towards the viewer only tilts the discs
R, d, t, yl = 0.5, 0.45, 0.2, -0.35
tx, ty = 0.5, 0.8
zt, zr = -(t / 2 + d + R), t / 2 + d + R
body = [loop((0, yl, zt), X, Z, R), slab(-t / 2, t / 2, tx, ty), loop((0, yl, zr), X, Z, R)]
for zc, lab, anch in ((zt, "TX", -1), (zr, "RX", 1)):
    body.append(txt((P(0, yl, zc + anch * (R + 0.2))[0], P(0, yl, 0)[1]), lab, style="normal"))
    # 2R: diameter above the loop, ticks from the extremes of the ellipse
    top = P(0, yl, 0)[1] - 50
    for z in (zc - R, zc + R):
        body.append(ln((P(0, yl, z)[0], P(0, yl, z)[1] - 3), (P(0, yl, z)[0], top - 4), 0.5, "#555"))
    body.append(ln((P(0, 0, zc - R)[0], top), (P(0, 0, zc + R)[0], top), 0.75))
    body += [head_((P(0, 0, zc - R)[0], top), (P(0, 0, zc + R)[0], top)), head_((P(0, 0, zc + R)[0], top), (P(0, 0, zc - R)[0], top)),
             txt((P(0, 0, zc)[0], top - 8), "2R")]
    # d: from the nearest edge of the loop to the slab
    z0, z1 = (zt + R, -t / 2) if zc < 0 else (t / 2, zr - R)
    dy = P(0, yl, 0)[1] + 45
    for z in (z0, z1):
        body.append(ln((P(0, 0, z)[0], P(0, yl, z)[1] + (3 if z == z0 and zc < 0 or z == z1 and zc > 0 else 20)), (P(0, 0, z)[0], dy + 4), 0.5, "#555"))
    body += [ln((P(0, 0, z0)[0], dy), (P(0, 0, z1)[0], dy), 0.75), head_((P(0, 0, z0)[0], dy), (P(0, 0, z1)[0], dy)),
             head_((P(0, 0, z1)[0], dy), (P(0, 0, z0)[0], dy)), txt((P(0, 0, (z0 + z1) / 2)[0], dy + 11), "d")]
# current in the TX loop, along the front edge
f = P(R, yl, zt)[1]
body += [arrow((P(R, yl, zt)[0] + 14, f), (P(R, yl, zt)[0] - 14, f), 1.2), txt((P(R, yl, zt)[0], f - 9), "I")]
# t above the slab
tt = P(-tx, ty, 0)[1] - 18
for z in (-t / 2, t / 2):
    body.append(ln((P(0, 0, z)[0], P(-tx, ty, 0)[1] - 3), (P(0, 0, z)[0], tt - 4), 0.5, "#555"))
body += [ln((P(0, 0, -t / 2)[0], tt), (P(0, 0, t / 2)[0], tt), 0.75), head_((P(0, 0, -t / 2)[0], tt), (P(0, 0, t / 2)[0], tt)),
         head_((P(0, 0, t / 2)[0], tt), (P(0, 0, -t / 2)[0], tt)), txt((P(0, 0, 0)[0], tt - 9), "t")]
write("araneo-geometry.svg", body, "90 165 420 275")
