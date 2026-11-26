# Builds tx-geometry.svg: the loop and its frame are copied from RX.svg (same pose), the shield is added as an opaque slab.
import re

src = open(__file__.replace("tx-geometry.py", "RX.svg")).read()
lines = src.split("\n")
blocks, cur = [], None
for ln in lines[lines.index('  <g id="Layer_1" data-name="Layer 1">') + 1:]:
    if cur is None:
        if ln.startswith("    <line"):
            blocks.append(ln)
        elif ln == "    <g" or ln.startswith("    <g ") or ln == "    <g>":
            cur = [ln]
            if ln.endswith("/>"):
                blocks.append(ln); cur = None
    else:
        cur.append(ln)
        if ln == "    </g>":
            blocks.append("\n".join(cur)); cur = None
assert len(blocks) == 20, len(blocks)
# 0 outline, 1 z axis, 2 y below, 3 fill, 4 x axis, 5 tiny, 6 -z, 7 y up, 8-9 frame arrows, 10-11 rotations,
# 12 z glyph, 13 y glyph, 14 x glyph, 15-17 u v n glyphs, 18-19 rotation glyphs
keep = lambda *i: "\n".join(blocks[k] for k in i)

OX, OY, S, K = 293.118, 315.059, 100.0, 0.7          # origin of RX.svg, scale, foreshortening of x


def P(x, y, z):                                      # RX.svg projection: x down-left at 45 degrees, y up, z right
    return (OX + S * (z - K * x), OY - S * (y - K * x))


def poly(pts, fill):
    return '<polygon points="%s" fill="%s" stroke="#1f5fbf" stroke-width="0.8" stroke-linejoin="round"/>' % (
        " ".join("%.2f,%.2f" % p for p in pts), fill)


def ln(p, q, w=0.75, c="#000", extra=""):
    return '<line x1="%.2f" y1="%.2f" x2="%.2f" y2="%.2f" stroke="%s" stroke-width="%s"%s/>' % (p[0], p[1], q[0], q[1], c, w, extra)


def txt(p, s, c="#000", anchor="middle", style="italic"):
    return ('<text x="%.2f" y="%.2f" fill="%s" font-family="New Computer Modern, Libertinus Serif, serif" font-size="10" '
            'font-style="%s" text-anchor="%s" dominant-baseline="middle">%s</text>' % (p[0], p[1], c, style, anchor, s))


b, c, tx, ty, z_end = 1.3, 1.65, 0.6, 0.8, 2.5
out = [keep(0)]
z1 = P(0, 0, b - K * tx)[0]                           # the z axis disappears behind the slab here ...
out.append(ln((OX, OY), (z1, OY)))
out.append(keep(2, 3, 4, 6, 7, 8, 9, 13, 14, 15, 16, 17))
# slab, opaque, visible faces only: x = tx (side), y = ty (top), z = c (front)
out.append(poly([P(tx, -ty, b), P(tx, ty, b), P(tx, ty, c), P(tx, -ty, c)], "#a9c0e6"))
out.append(poly([P(-tx, ty, b), P(tx, ty, b), P(tx, ty, c), P(-tx, ty, c)], "#dbe6f7"))
out.append(poly([P(-tx, -ty, c), P(tx, -ty, c), P(tx, ty, c), P(-tx, ty, c)], "#c3d3ef"))
# ... and re-emerges from the front face
tip = P(0, 0, z_end)
out.append(ln(P(0, 0, c), (tip[0] - 1.5, OY), 1))
out.append('<path d="M%.2f %.2f L%.2f %.2f L%.2f %.2f Z" fill="#000"/>' % (tip[0], OY, tip[0] - 3.2, OY + 1.6, tip[0] - 3.2, OY - 1.6))
out.append('<g transform="translate(%.2f 0)">%s</g>' % (tip[0] - 384.0, blocks[12]))
# dimensions along the lower front edge
A, B = P(tx, -ty, b), P(tx, -ty, c)
dy = A[1] + 22
for p in (A, B):
    out.append(ln((p[0], p[1] + 3), (p[0], dy + 4), 0.5, "#555", ' stroke-dasharray="2 2"'))
out.append(ln((A[0], dy), (B[0], dy), 0.75))
for p, q in ((A, B), (B, A)):
    s = 1 if q[0] > p[0] else -1
    out.append('<path d="M%.2f %.2f L%.2f %.2f L%.2f %.2f Z" fill="#000"/>' % (p[0], dy, p[0] + s * 3.2, dy - 1.6, p[0] + s * 3.2, dy + 1.6))
out.append(txt(((A[0] + B[0]) / 2, dy - 8), "t"))
out.append(txt((A[0], dy + 12), "b")); out.append(txt((B[0], dy + 12), "c"))
out.append(txt((OX - 20, dy + 34), "region 1", "#555", style="normal"))
out.append(txt(((A[0] + B[0]) / 2, dy + 34), "region 2", "#555", style="normal"))
out.append(txt((P(0, ty, (b + c) / 2)[0], P(0, ty, b)[1] - 22), "shield", "#1f5fbf", style="normal"))

head = re.search(r"<defs>.*?</defs>", src, re.S).group(0)
svg = ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="185 180 400 320" width="800" height="640">%s\n%s\n</svg>\n'
       % (head, "\n".join(out)))
open(__file__.replace(".py", ".svg"), "w").write(svg)
