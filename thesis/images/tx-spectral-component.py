# Generates tx-spectral-component.svg: one spectral component e^{j kappa . r} of chapter tx-rotation.
# (a) lambda in the xy-plane, Re/Im kappa, wavefronts with A; (b) the (lambda_hat, z_hat) plane with B and A.
import math

F = 'font-family="New Computer Modern, Libertinus Serif, serif" font-size="17"'
BLUE, RED, GREEN, GREY, LBLUE = "#1f5fbf", "#c62828", "#2e7d32", "#888", "#9fb9e4"
out = []


def line(p, q, c="#000", w=1.2, arrow=False, dash=None):
    a = f' marker-end="url(#a{c[1:]})"' if arrow else ""
    d = f' stroke-dasharray="{dash}"' if dash else ""
    out.append(f'<line x1="{p[0]:.1f}" y1="{p[1]:.1f}" x2="{q[0]:.1f}" y2="{q[1]:.1f}" stroke="{c}" stroke-width="{w}"{d}{a}/>')


def text(p, parts, c="#000", anchor="middle"):
    # parts: list of (string, style) with style in {"i" italic, "b" bold italic, "r" roman, "s" superscript italic}
    st = {"i": 'font-style="italic"', "b": 'font-style="italic" font-weight="bold"', "r": "",
          "s": 'font-style="italic" font-size="12" baseline-shift="super"'}
    spans = "".join(f"<tspan {st[s]}>{t}</tspan>" for t, s in parts)
    out.append(f'<text x="{p[0]:.1f}" y="{p[1]:.1f}" fill="{c}" {F} text-anchor="{anchor}" dominant-baseline="middle" stroke="#fff" stroke-width="3" paint-order="stroke">{spans}</text>')


def poly(pts, fill, stroke="none", op=1.0):
    d = " ".join(f"{x:.1f},{y:.1f}" for x, y in pts)
    out.append(f'<polygon points="{d}" fill="{fill}" fill-opacity="{op}" stroke="{stroke}" stroke-width="0.8"/>')


# ---------- (a) oblique view ----------
O = (165, 205)
X, Y, Z = (-0.55, 0.42), (0.95, 0.12), (0.0, -1.0)  # screen images of x_hat, y_hat, z_hat


def P(x, y, z=0.0):
    return (O[0] + x * X[0] + y * Y[0] + z * Z[0], O[1] + x * X[1] + y * Y[1] + z * Z[1])


xi = math.radians(45)
lh = (math.cos(xi), math.sin(xi))     # lambda_hat
wh = (-math.sin(xi), math.cos(xi))    # z_hat x lambda_hat, along the wavefronts


def S(s, t=0.0, z=0.0):               # point s*lambda_hat + t*w_hat + z*z_hat
    return P(s * lh[0] + t * wh[0], s * lh[1] + t * wh[1], z)


def pl(pts, w=0.8):
    out.append('<polyline points="' + " ".join(f"{x:.1f},{y:.1f}" for x, y in pts) + f'" fill="none" stroke="#000" stroke-width="{w}"/>')


L, h = 130, 55                         # |lambda| = |Re kappa| = |Im kappa|; h = half wavelength pi/lambda
# piece of a plane z = const and the (lambda_hat, z_hat) plane in which B rotates
poly([S(-20, -45), S(245, -45), S(245, 100), S(-20, 100)], "#000", op=0.04)
poly([S(0), S(245), S(245, 0, L), S(0, 0, L)], RED, op=0.07)
# axes
line(O, P(50, 0), arrow=True); text(P(64, 0), [("x", "i")])
line(O, P(0, 50), arrow=True); text(P(-8, 58), [("y", "i")])
line(O, P(0, 0, 175), arrow=True); text(P(0, 0, 188), [("z", "i")])
# wavefronts lambda.rho = k*pi, A alternating along +-(z_hat x lambda_hat)
for k in range(1, 5):
    line(S(k * h, -25), S(k * h, 85), GREY, 1, dash="4 3")
    sgn = 1 if k % 2 else -1
    line(S(k * h, 55 - 20 * sgn), S(k * h, 55 + 20 * sgn), GREEN, 1.8, arrow=True)
text((S(h, 75)[0] + 2, S(h, 75)[1] - 12), [("A", "b")], GREEN)
# 2pi/lambda between wavefronts of equal phase, right angle with lambda_hat
line(S(h, 95), S(3 * h, 95), "#000", 0.8, arrow=True)
line(S(3 * h, 95), S(h, 95), "#000", 0.8, arrow=True)
text((S(2 * h, 95)[0] + 10, S(2 * h, 95)[1] + 2), [("2π/", "r"), ("λ", "i")], anchor="start")
pl((S(h - 8), S(h - 8, 8), S(h, 8)))
# xi from x_hat to lambda_hat
pl([P(28 * math.cos(t * xi / 20), 28 * math.sin(t * xi / 20)) for t in range(21)], 1)
text(P(42 * math.cos(xi / 2), 42 * math.sin(xi / 2)), [("ξ", "i")])
# Re kappa = lambda, Im kappa = lambda z_hat, perpendicular and of equal length
# other components with the same lambda: Re kappa sweeps a circle, Im kappa stays lambda z_hat
circ = [P(L * math.cos(2 * math.pi * t / 72), L * math.sin(2 * math.pi * t / 72)) for t in range(73)]
out.append('<polyline points="' + " ".join(f"{x:.1f},{y:.1f}" for x, y in circ) + f'" fill="none" stroke="{LBLUE}" stroke-width="1" stroke-dasharray="3 3"/>')
for g in (135, 215, 300):
    tip = P(L * math.cos(math.radians(g)), L * math.sin(math.radians(g)))
    line(O, tip, LBLUE, 1.6, arrow=True)
    line(tip, S(0, 0, L), LBLUE, 0.8, dash="2 3")
line(S(L), S(0, 0, L), LBLUE, 0.8, dash="2 3")
pl((S(11), S(11, 0, 11), S(0, 0, 11)))
line(O, S(L), BLUE, 2, arrow=True)
line(O, S(0, 0, L), BLUE, 2, arrow=True)
text((S(L)[0] - 8, S(L)[1] + 10), [("Re\u00a0", "r"), ("κ", "b"), ("\u00a0=\u00a0", "r"), ("λ", "b")], BLUE, "end")
text((S(0, 0, L)[0] - 8, S(0, 0, L)[1] + 4), [("Im\u00a0", "r"), ("κ", "b"), ("\u00a0=\u00a0", "r"), ("λ", "i"), ("ẑ", "b")], BLUE, "end")
text((O[0] + 50, 335), [("(a)", "r")])

# ---------- (b) the (lambda_hat, z_hat) plane, seen face-on ----------
Ob, dx, dz, n = (500, 240), 30, 30, 11      # 8 points per wavelength
lam = 2 * math.pi / (8 * dx)                  # so that the decay e^{-lambda z} is to scale
poly([(Ob[0], Ob[1] - 2.8 * dz), (Ob[0] + (n - 0.4) * dx, Ob[1] - 2.8 * dz),
      (Ob[0] + (n - 0.4) * dx, Ob[1] + 10), (Ob[0], Ob[1] + 10)], RED, op=0.07)
line((Ob[0], Ob[1] + 10), (Ob[0] + n * dx + 5, Ob[1] + 10), arrow=True)
text((Ob[0] + n * dx + 18, Ob[1] + 12), [("λ", "b")]); text((Ob[0] + n * dx + 20, Ob[1] + 4), [("ˆ", "r")])
line((Ob[0], Ob[1] + 10), (Ob[0], Ob[1] - 3.4 * dz), arrow=True)
text((Ob[0], Ob[1] - 3.4 * dz - 13), [("ẑ", "b")])
for i in range(n):
    phi = i * math.pi / 4
    cx = Ob[0] + (i + 0.6) * dx
    for j in range(2):
        cy = Ob[1] - (j + 0.6) * dz
        m = 0.9 * dx * math.exp(-lam * j * dz)    # Re[kappa e^{j phi}] ~ lambda_hat cos phi - z_hat sin phi
        ux, uy = math.cos(phi), math.sin(phi)      # screen y points down, so -z_hat sin phi -> +sin phi
        line((cx - ux * m / 2, cy - uy * m / 2), (cx + ux * m / 2, cy + uy * m / 2), RED, 1.6, arrow=True)
    # A ~ (z_hat x lambda_hat) cos phi, perpendicular to this plane (x: into the page)
    c = math.cos(phi)
    if abs(c) > 0.1:
        ay, rad = Ob[1] + 32, 7 * math.sqrt(abs(c))
        out.append(f'<circle cx="{cx:.1f}" cy="{ay:.1f}" r="{rad:.1f}" fill="none" stroke="{GREEN}" stroke-width="1.2"/>')
        if c > 0:
            k = rad * 0.7
            line((cx - k, ay - k), (cx + k, ay + k), GREEN, 1.2)
            line((cx - k, ay + k), (cx + k, ay - k), GREEN, 1.2)
        else:
            out.append(f'<circle cx="{cx:.1f}" cy="{ay:.1f}" r="1.8" fill="{GREEN}"/>')
text((Ob[0] - 14, Ob[1] + 32), [("A", "b")], GREEN, "end")
text((Ob[0] - 14, Ob[1] - 1.1 * dz), [("B", "b")], RED, "end")
text((Ob[0] + n * dx + 2, Ob[1] - 1.9 * dz), [("e", "r"), ("−λz", "s")], "#000", "start")
line((Ob[0] + n * dx + 8, Ob[1] - 0.6 * dz), (Ob[0] + n * dx + 8, Ob[1] - 1.9 * dz + 12), "#000", 0.8, arrow=True)
text((Ob[0] + n * dx / 2, 335), [("(b)", "r")])

W, H = 890, 345
markers = "".join(
    f'<marker id="a{c[1:]}" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="9" markerHeight="9" markerUnits="userSpaceOnUse" orient="auto-start-reverse">'
    f'<path d="M0,1 L10,5 L0,9 z" fill="{c}"/></marker>' for c in ("#000", BLUE, RED, GREEN, LBLUE))
svg = f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}"><defs>{markers}</defs>\n' + "\n".join(out) + "\n</svg>\n"
open(__file__.replace(".py", ".svg"), "w").write(svg)
