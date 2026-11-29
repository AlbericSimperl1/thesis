# Builds tx-geometry.svg: the loop and its frame are copied from RX.svg (same pose), the shield is added as an opaque slab.
import re, subprocess, tempfile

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


def math(src, p, size, c="#000", anchor="middle"):
    """Label typeset by Typst itself, so the glyphs match the math font of the text (SVG text would fall back)."""
    with tempfile.TemporaryDirectory() as d:
        open(d + "/g.typ", "w").write("#set page(width: auto, height: auto, margin: 0pt)\n#set text(size: %spt)\n$%s$\n" % (size, src))
        subprocess.run(["typst", "compile", d + "/g.typ", d + "/g.svg"], check=True)
        g = open(d + "/g.svg").read()
    w, h = map(float, re.search(r'viewBox="0 0 ([\d.]+) ([\d.]+)"', g).groups())
    sym = dict(re.findall(r'<symbol id="([^"]+)"[^>]*><path d="([^"]+)"', g))
    body = "".join('<g transform="%s"><path d="%s" transform="translate(%s %s)"/></g>' % (t, sym[i], x, y)
                   for t, i, x, y in re.findall(r'<g transform="([^"]+)"><use xlink:href="#([^"]+)" x="([^"]+)" y="([^"]+)"', g))
    x0 = p[0] - (w / 2 if anchor == "middle" else 0)
    return '<g fill="%s" transform="translate(%.2f %.2f)">%s</g>' % (c, x0, p[1] - h / 2, body)


b, c, tx, ty, z_end = 1.3, 1.5, 0.6, 0.8, 2.5
out = [keep(0)]
z1 = P(0, 0, b - K * tx)[0]                           # the z axis disappears behind the slab here ...
out.append(ln((OX, OY), (z1, OY)))
out.append(keep(2, 3, 4, 6, 7, 8, 9, 17))


def box(i):                                          # bounding box of a glyph block of RX.svg
    v = [float(n) for n in re.findall(r"-?\d+\.?\d*", " ".join(re.findall(r'(?:d|points)="([^"]*)"', blocks[i])))]
    return min(v[0::2]), min(v[1::2]), max(v[0::2]), max(v[1::2])


def mid(i):
    x0, y0, x1, y1 = box(i)
    return (x0 + x1) / 2, (y0 + y1) / 2


# right-handed: swap the letters x <-> y and u <-> v of RX.svg (x up, y towards the viewer, z right)
for i, j in ((13, 14), (14, 13), (15, 16), (16, 15)):
    out.append('<g transform="translate(%.2f %.2f)">%s</g>' % (mid(j)[0] - mid(i)[0], mid(j)[1] - mid(i)[1], blocks[i]))
for i, j in ((15, 16), (16, 15), (17, 17)):          # subscript TX after u, v, n (glyph i drawn at the place of j)
    x0, y0, x1, y1 = box(i); dx, dy = mid(j)[0] - mid(i)[0], mid(j)[1] - mid(i)[1]
    out.append('<text x="%.2f" y="%.2f" fill="#7c1e1b" font-family="New Computer Modern, Libertinus Serif, serif" '
               'font-size="6">TX</text>' % (x1 + dx + 0.4, y1 + dy + 1.5))
# tilt angles: arc about x (block 10) is zeta, arc about y (block 11) is gamma, placed where RX.svg has theta (18) and phi (19)
out.append(keep(10, 11))
for g, k in (("zeta", 18), ("gamma", 19)):
    out.append(math(g, mid(k), 8, "#7c1e1b"))
# slab, opaque, visible faces only: x = tx (side), y = ty (top), z = c (front)
out.append(poly([P(tx, -ty, b), P(tx, ty, b), P(tx, ty, c), P(tx, -ty, c)], "#a9c0e6"))
out.append(poly([P(-tx, ty, b), P(tx, ty, b), P(tx, ty, c), P(-tx, ty, c)], "#dbe6f7"))
out.append(poly([P(-tx, -ty, c), P(tx, -ty, c), P(tx, ty, c), P(-tx, ty, c)], "#c3d3ef"))
# the shield is infinite in the drawing's x and y: dashed continuation of the edges at every outer corner
E = 0.25
for (x, y, z) in ((tx, ty, b), (-tx, ty, b), (-tx, ty, c), (-tx, -ty, c), (tx, -ty, c), (tx, -ty, b)):
    for d in ((E if x > 0 else -E, 0), (0, E if y > 0 else -E)):
        out.append(ln(P(x, y, z), P(x + d[0], y + d[1], z), 0.8, "#1f5fbf", ' stroke-dasharray="2.5 2"'))
# ... and re-emerges from the front face
tip = P(0, 0, z_end)
out.append(ln(P(0, 0, c), (tip[0] - 1.5, OY), 1))
out.append('<path d="M%.2f %.2f L%.2f %.2f L%.2f %.2f Z" fill="#000"/>' % (tip[0], OY, tip[0] - 3.2, OY + 1.6, tip[0] - 3.2, OY - 1.6))
out.append('<g transform="translate(%.2f 0)">%s</g>' % (tip[0] - 384.0, blocks[12]))
# dimensions along the lower front edge
A, B = P(tx, -ty, b), P(tx, -ty, c)
dy = A[1] + 22
out.append(ln((A[0], dy), (B[0], dy), 0.75))
for p, q in ((A, B), (B, A)):
    s = 1 if q[0] > p[0] else -1
    out.append('<path d="M%.2f %.2f L%.2f %.2f L%.2f %.2f Z" fill="#000"/>' % (p[0], dy, p[0] + s * 3.2, dy - 1.6, p[0] + s * 3.2, dy + 1.6))
out.append(math("t", (B[0] + 5, dy), 10, anchor="start"))
out.append(math("b", (A[0], dy + 12), 10)); out.append(math("c", (B[0], dy + 12), 10))
out.append(txt((OX - 20, dy + 34), "region 1", "#555", style="normal"))
out.append(txt(((A[0] + B[0]) / 2, dy + 34), "region 2", "#555", style="normal"))

head = re.search(r"<defs>.*?</defs>", src, re.S).group(0)
svg = ('<svg xmlns="http://www.w3.org/2000/svg" viewBox="185 160 400 340" width="800" height="680">%s\n%s\n</svg>\n'
       % (head, "\n".join(out)))
open(__file__.replace(".py", ".svg"), "w").write(svg)
