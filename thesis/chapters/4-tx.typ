= Generalisation to a rotated transmitting loop <sec:tx-rotation>

In @sec:generalisation the RX loop was given an arbitrary pose, while the TX loop remained parallel to the shield. That restriction is what made the problem axisymmetric, and the potential @eq:gen-a3 behind the shield relies on it. In this chapter the TX loop is given an arbitrary orientation as well.

Again no new boundary-value problem has to be solved. The field of the source is decomposed into the spectral components of @sec:spectrum, the shield transmits every component with the coefficient that follows from Moser's solution, and only the spectrum of the source has to be derived anew. The flux through the RX loop then again follows from one line integral along the loop. The steps are:

- write the vector potential behind the shield as a superposition of spectral components.
- write these components in polar form.
- compute the spectrum of a TX loop that is parallel to the shield.
- extend this to a tilted TX loop and compute the flux through the RX loop.
- use the symmetry of the setup to reduce the number of parameters.
- state when the result is valid and define the SE for a rotated TX loop.

== Assumptions and geometry <sec:tx-geometry>
The global frame $(O; hat(bold(x)), hat(bold(y)), hat(bold(z)))$, the shield $b <= z <= c$ of thickness $t = c - b$ and region 3 are those of @sec:gen-geometry. The transmitting loop is a filamentary circular loop of radius $a$ carrying a current $i$, centred in $O$, but no longer parallel to the shield. The receiving loop keeps its radius $R$, its centre $bold(c)$ and its frame $bold(Q)$ of @sec:generalisation; to keep both loops apart, its normal is from here on written $hat(bold(n))_"RX"$. The analysis rests on five assumptions.

+ The quasi-static conditions of @sec:quasi-static hold, so that $tau_0 = lambda$ in @eq:moser-tau.
+ The receiving loop is open-circuited, or loaded by a high impedance, so that its open-circuit voltage is $V = -j omega Phi$.
+ The receiving loop lies entirely in region 3.
+ The shield extends infinitely. Source and shield together are no longer axisymmetric, so only the invariance of the shield itself, under translations parallel to it and rotations about $hat(bold(z))$, is used.
+ The transmitting loop lies entirely in region 1.

The TX loop is kept in $O$; @sec:tx-invariance shows that a displacement of the TX loop is already contained in the pose of the RX loop.

== Vector potential behind the shield <sec:tx-a3-sec>
For a TX loop parallel to the shield, the field in region 3 is the potential @eq:gen-a3 of Moser. Once the TX loop is tilted, the source is no longer axisymmetric, its vector potential is no longer azimuthal, and the scalar formulation of Moser @moser1 no longer applies. The field is therefore decomposed into components that each pass through the shield on their own.

Under assumption 1 the vector potential of the TX loop in free space follows from the quasi-static Green's function,

$ bold(A)(bold(r)) = (mu_0 i) / (4 pi) integral.cont (d bold(r)') / (|bold(r) - bold(r)'|). $ <eq:tx-a-green>

To decompose it into the components of @sec:spectrum, $1 \/ |bold(r) - bold(r)'|$ is written as a superposition of components parallel to the shield. With $bold(rho) = (x, y)$ the projection of $bold(r)$ on the $x y$-plane and $bold(lambda) = (lambda_x, lambda_y)$ the transverse wave vector, of length $lambda = |bold(lambda)|$, the Sommerfeld identity gives

$
  1 / (|bold(r) - bold(r)'|) = integral_0^infinity J_0 (lambda |bold(rho) - bold(rho)'|) e^(-lambda |z - z'|) d lambda = 1 / (2 pi) integral.double_(RR^2) 1 / lambda thin e^(j bold(lambda) dot (bold(rho) - bold(rho)')) e^(-lambda |z - z'|) d^2 bold(lambda).
$ <eq:tx-weyl>

The second form follows from the first with $2 pi J_0 (x) = integral_0^(2 pi) e^(j x cos xi) d xi$. If every point $bold(r)$ lies above every point $bold(r)'$ of the TX loop, $z > z'$, the dependence on $bold(r)$ and on $bold(r)'$ can be collected in the complex wave vector

$
  bold(kappa) = (lambda_x, lambda_y, j lambda), quad e^(j bold(lambda) dot bold(rho) - lambda z) = e^(j bold(kappa) dot bold(r)), quad bold(kappa) dot bold(kappa) = lambda_x^2 + lambda_y^2 - lambda^2 = 0.
$ <eq:tx-kappa>

$bold(kappa)$ is a null vector, which expresses that every component $e^(j bold(kappa) dot bold(r))$ satisfies Laplace's equation. Substituting @eq:tx-weyl in @eq:tx-a-green gives

$
  bold(A)(bold(r)) = (mu_0 i) / (8 pi^2) integral.double_(RR^2) 1 / lambda thin bold(L)(bold(kappa)) thin e^(j bold(kappa) dot bold(r)) d^2 bold(lambda), quad
  bold(L)(bold(kappa)) = integral.cont e^(-j bold(kappa) dot bold(r)') d bold(r)',
$ <eq:tx-a-spec>

where $bold(L)$, the spectrum of the loop, holds all information on the shape, size and orientation of the source.

The shield is homogeneous, isotropic and bounded by the planes $z = b$ and $z = c$. Consider a single component, in which every field quantity depends on $x$ and $y$ through $e^(j bold(lambda) dot bold(rho))$. For such a component, Maxwell's equations and the interface conditions @eq:bc separate the field into a part with $E_z = 0$, transverse electric (TE) with respect to $hat(bold(z))$, and a part with $H_z = 0$, transverse magnetic (TM).

The shield reacts to the incident field only through the eddy currents $bold(J) = sigma bold(E)$ induced in it, see @sec:eddy. In the TE part $E_z = 0$, so its eddy currents flow parallel to the shield. The TM part would also need a current $J_z$ into the screen. This part cannot exist, whatever the orientation of the source.

Outside the shield there is no TM field. Because $nabla dot bold(B) = 0$ and $H_z = 0$, its transverse magnetic field is perpendicular to $bold(lambda)$. In air, outside the sources, the field is curl-free, so every component is the gradient of a function proportional to $e^(j bold(lambda) dot bold(rho))$ and its transverse field is parallel to $bold(lambda)$. This holds for the incident field as well as for the field reflected by the shield.

Inside the shield the TM part has $H_z = 0$, and since $mu$ is constant in the shield, $nabla dot bold(H) = j bold(lambda) dot bold(H) = 0$. The field is thus perpendicular to both $hat(bold(z))$ and $bold(lambda)$, and has the form

$ bold(H) = h(z) thin hat(bold(w)) thin e^(j bold(lambda) dot bold(rho)), quad hat(bold(w)) = hat(bold(z)) times hat(bold(lambda)). $ <eq:tx-tm-form>

The profile $h(z)$ follows from Maxwell's equations in the shield. With the displacement current neglected, as in @sec:lf-shielding,

$ nabla times bold(H) = sigma bold(E), quad nabla times bold(E) = -j omega mu bold(H). $

Taking the curl of the first equation and substituting the second gives $nabla times nabla times bold(H) = sigma nabla times bold(E) = -j omega mu sigma bold(H)$. With $nabla times nabla times bold(H) = nabla (nabla dot bold(H)) - nabla^2 bold(H)$ and $nabla dot bold(H) = 0$, this is the diffusion equation @eq:diffusion, $nabla^2 bold(H) = j omega mu sigma bold(H)$. In @eq:tx-tm-form $hat(bold(w))$ is constant, and the derivatives along $x$ and $y$ only bring down factors $j lambda_x$ and $j lambda_y$, so that

$ nabla^2 bold(H) = (h'' - (lambda_x^2 + lambda_y^2) h) thin hat(bold(w)) thin e^(j bold(lambda) dot bold(rho)) = j omega mu sigma thin h thin hat(bold(w)) thin e^(j bold(lambda) dot bold(rho)). $

The direction and the dependence on $x$ and $y$ drop out on both sides, and a one-dimensional equation for $h$ remains,

$ (d^2 h) / (d z^2) = (lambda^2 + j omega mu sigma) thin h = tau^2 h, quad b < z < c. $ <eq:tx-tm-h>

The eddy current that belongs to this field follows from the first Maxwell equation. Its component into the screen is

$ J_z = (nabla times bold(H))_z = j lambda thin h(z) thin e^(j bold(lambda) dot bold(rho)). $

The TE part has $E_z = 0$, so $(nabla times bold(H))_z = 0$ and its transverse field is parallel to $bold(lambda)$; the $hat(bold(w))$-component of the field in the shield is therefore $h$ alone. Outside the shield the field is curl-free and its $hat(bold(w))$-component is zero. Continuity of the tangential magnetic field then requires $h(b) = h(c) = 0$, which by the expression for $J_z$ means that no eddy current leaves the shield through its faces.

The general solution of @eq:tx-tm-h is $h = A e^(tau (z - b)) + B e^(-tau (z - b))$. The condition at $z = b$ gives $B = -A$, so $h = 2 A sinh(tau (z - b))$. A non-zero solution that also vanishes at $z = c$ would be a standing wave across the thickness, which requires $sinh(tau t) = 0$, so $tau t in j pi ZZ$ and $tau^2 = -(n pi \/ t)^2$, real and non-positive. Since $"Re" tau^2 = lambda^2 > 0$, the field in the shield diffuses instead of oscillating, such a solution does not exist, and $A = 0$. Hence $h equiv 0$ and $J_z equiv 0$.

The eddy currents therefore flow parallel to the shield for every orientation of the source. For a source parallel to the shield these are the azimuthal currents of Moser; for a tilted source they are no longer azimuthal, but they remain in the plane of the shield. The field in all three regions is TE, the case solved by Moser.

For the TE part, the continuation through the shield is a one-dimensional problem in $z$ with the interface conditions @eq:bc. Since the shield is isotropic in its plane, this problem depends on $bold(lambda)$ only through its length $lambda$. A component that is incident on the shield therefore emerges in region 3 multiplied by a coefficient $T(lambda)$, the transmission coefficient of @eq:spectrum, which depends neither on the direction of $bold(lambda)$ nor on the source.

$T(lambda)$ need not be derived again. The electric field $-j omega bold(A)$ of Moser's solution is azimuthal, so @eq:gen-a3 is a superposition of exactly these TE components. Comparing it with the free-space potential @eq:moser-a for each $lambda$ gives

$
  T(lambda) = 4 mu_r K C thin e^(-t (tau - tau_0)), quad K = tau / tau_0, quad tau_0 = lambda,
$ <eq:tx-t>

with $C$ from @eq:moser-c. For $sigma = 0$ and $mu_r = 1$ one has $tau = tau_0$, $C = 1 \/ 4$ and $T = 1$, as it should. The same coefficient appears as $G_1 \/ G_0$ in @eq:araneo-d, with $D_1 = tau_0$ and $D_2 = tau$, for a TX loop perpendicular to the shield. This independently confirms that it does not depend on the orientation of the source.

Every component of @eq:tx-a-spec is thus multiplied by $T(lambda)$, so that in region 3

$
  bold(A)^((3)) (bold(r)) = (mu_0 i) / (8 pi^2) integral.double_(RR^2) T(lambda) / lambda thin bold(L)(bold(kappa)) thin e^(j bold(kappa) dot bold(r)) d^2 bold(lambda), quad z > c.
$ <eq:tx-a3>

The rest of this chapter only uses two properties of @eq:tx-a3: the shield enters only through $T(lambda)$, which depends on the length $lambda$ alone, and the source enters only through its spectrum $bold(L)(bold(kappa))$.

== Polar form of the spectrum <sec:tx-polar>
The spectral integral is evaluated in polar coordinates, $bold(lambda) = lambda (cos xi, sin xi)$ and $d^2 bold(lambda) = lambda thin d lambda thin d xi$, with $xi$ the angle of $bold(lambda)$ with $hat(bold(x))$, see @fig:tx-component. The complex wave vector becomes $bold(kappa) = lambda thin bold(s)(xi)$ with

$ bold(s)(xi) = (cos xi, sin xi, j), $ <eq:tx-s>

and @eq:tx-a3 becomes

$
  bold(A)^((3)) (bold(r)) = (mu_0 i) / (8 pi^2) integral_0^infinity integral_0^(2 pi) T(lambda) thin bold(L)(lambda bold(s)(xi)) thin e^(j lambda thin bold(s)(xi) dot bold(r)) d xi thin d lambda.
$ <eq:tx-a3-polar>

The factor $1 \/ lambda$ of @eq:tx-weyl is cancelled by the Jacobian, so the integrand stays finite in $lambda = 0$. Since $"Re"(j lambda thin bold(s) dot bold(r)) = -lambda z$, every component decays as $e^(-lambda z)$ away from the source, whatever its direction $xi$.

The flux density of a single component follows from $nabla times (bold(v) e^(j bold(kappa) dot bold(r))) = j bold(kappa) times bold(v) thin e^(j bold(kappa) dot bold(r))$ for a constant vector $bold(v)$, here $bold(v) = bold(L)(bold(kappa))$. By the definition of $bold(L)$ in @eq:tx-a-spec,

$
  bold(kappa) dot bold(L)(bold(kappa)) = integral.cont e^(-j bold(kappa) dot bold(r)') bold(kappa) dot d bold(r)' = j integral.cont d (e^(-j bold(kappa) dot bold(r)')) = 0,
$

the integral of an exact differential over a closed loop. Together with $bold(kappa) dot bold(kappa) = 0$ this gives $bold(kappa) times (bold(kappa) times bold(L)) = bold(kappa) (bold(kappa) dot bold(L)) - bold(L) (bold(kappa) dot bold(kappa)) = bold(0)$, so that $j bold(kappa) times bold(L)$ is parallel to $bold(kappa)$. Whatever the shape or orientation of the source, every component of $bold(B)$ is parallel to $bold(kappa)$: its component parallel to the shield is directed along $bold(lambda)$, and its normal component $j lambda$ never vanishes. Since $bold(kappa) e^(j bold(kappa) dot bold(r)) = -j nabla e^(j bold(kappa) dot bold(r))$, every component is the gradient of a harmonic function, as required for a field outside its sources.

#figure(
  image("../images/tx-spectral-component.svg", width: 100%),
  caption: [A single spectral component $e^(j bold(kappa) dot bold(r))$. (a) The transverse wave vector $bold(lambda)$ lies in a plane parallel to the shield, under the angle $xi$ with $hat(bold(x))$; it is the real part of $bold(kappa)$, the imaginary part $lambda hat(bold(z))$ is perpendicular to it and of equal length, so that $bold(kappa) dot bold(kappa) = 0$. Components with the same $lambda$ but another $xi$ (light blue) have their real part on the dashed circle and share the imaginary part $lambda hat(bold(z))$, so that $bold(kappa)$ sweeps a cone. The phase is constant on lines perpendicular to $bold(lambda)$ (dashed), along which $bold(A)$ points, with alternating sign every $pi \/ lambda$. (b) The plane spanned by $hat(bold(lambda))$ and $hat(bold(z))$, shaded in (a). $bold(B) prop bold(kappa)$ lies in this plane and rotates along $hat(bold(lambda))$, decaying as $e^(-lambda z)$; $bold(A)$ is perpendicular to it.],
) <fig:tx-component>

== Spectrum of a parallel transmitting loop <sec:tx-parallel>
As a first step, take a TX loop parallel to the shield. It is parametrised by the angle $beta in [0, 2 pi)$ around its centre,

$
  bold(p)(beta) & = a (cos beta thin hat(bold(x)) + sin beta thin hat(bold(y))), \
     d bold(p) & = a (-sin beta thin hat(bold(x)) + cos beta thin hat(bold(y))) thin d beta,
$

so that $bold(kappa) dot bold(p) = a (lambda_x cos beta + lambda_y sin beta)$ is real. The spectrum then follows from one standard integral. For real $p$ and $q$, write $p cos alpha + q sin alpha = s cos(alpha - alpha_0)$, with $s = sqrt(p^2 + q^2)$ and $(cos alpha_0, sin alpha_0) = (p, q) \/ s$. The Jacobi--Anger expansion $e^(-j s cos u) = sum_n (-j)^n J_n (s) e^(j n u)$ only leaves the terms $n = plus.minus 1$ after integration against $cos u$, and none against $sin u$, so that with $u = alpha - alpha_0$

$
  integral_0^(2 pi) e^(-j (p cos alpha + q sin alpha)) vec(cos alpha, sin alpha) d alpha = -2 pi j J_1 (s) vec(cos alpha_0, sin alpha_0) = -2 pi j thin (J_1 (s)) / s vec(p, q).
$ <eq:tx-jacobi>

With $p = a lambda_x$, $q = a lambda_y$ and $s = lambda a$, the spectrum of the parallel loop is

$
  bold(L)(bold(kappa)) = a integral_0^(2 pi) e^(-j a (lambda_x cos beta + lambda_y sin beta)) vec(-sin beta, cos beta, 0) d beta
  = -2 pi j a thin (J_1 (lambda a)) / lambda thin hat(bold(z)) times bold(kappa),
$ <eq:tx-l-par>

since $hat(bold(z)) times bold(kappa) = (-lambda_y, lambda_x, 0)$. In polar form $hat(bold(z)) times bold(kappa) = lambda (-sin xi, cos xi, 0)$, and with $bold(r) = (rho cos phi, rho sin phi, z)$ one has $bold(s) dot bold(r) = rho cos(xi - phi) + j z$. The angular integral

$
  integral_0^(2 pi) e^(j lambda rho cos(xi - phi)) (-sin xi, cos xi, 0)^T d xi = 2 pi j J_1 (lambda rho) thin hat(bold(phi))
$ <eq:tx-angular>

follows from @eq:tx-jacobi in the same way. Substituting @eq:tx-l-par in @eq:tx-a3-polar with $T = 1$ then gives

$
  bold(A)(bold(r)) = (mu_0 a i) / 2 integral_0^infinity J_1 (lambda a) J_1 (lambda rho) e^(-lambda z) d lambda thin hat(bold(phi)),
$

which is @eq:moser-a with $tau_0 = lambda$. The spectral representation therefore contains the Fourier--Bessel representation of Moser as the special case of a source parallel to the shield, and with $T(lambda)$ included, @eq:tx-a3 reduces to @eq:gen-a3.

== Pose of the transmitting loop <sec:tx-pose>
#figure(
  image("../images/tx-geometry.svg", width: 85%),
  caption: [Geometry of the rotated TX loop: the TX loop in $O$ with normal $hat(bold(n))_"TX"$, and the shield $b <= z <= c$ of thickness $t$. The orientation of the loop is given by $zeta$ about the $x$-axis and $gamma$ about the $y$-axis, defined as $psi$ and $theta$ in @fig:gen-loop-pose.],
) <fig:tx-geometry>

To tilt the TX loop, a local frame is attached to it in the same way as to the RX loop in @eq:gen-affine: its centre $O$ and three orthonormal unit vectors $hat(bold(u))_"TX"$, $hat(bold(v))_"TX"$ and $hat(bold(n))_"TX" = hat(bold(u))_"TX" times hat(bold(v))_"TX"$, collected in the rotation matrix $bold(Q)_"TX" = mat(hat(bold(u))_"TX", hat(bold(v))_"TX", hat(bold(n))_"TX")$, see @fig:tx-geometry. As in @eq:gen-loop, the TX loop is

$
  bold(p)(beta) = a hat(bold(e))_"TX" (beta), quad (d bold(p)) / (d beta) = a hat(bold(t))_"TX" (beta), quad beta in [0, 2 pi),
$ <eq:tx-loop>

with $hat(bold(e))_"TX"$ and $hat(bold(t))_"TX"$ defined as in @eq:gen-et, but in the frame of the TX loop. The current $i$ flows in the direction of increasing $beta$, which fixes, by the right-hand rule, the positive direction of $hat(bold(n))_"TX"$. For $bold(Q)_"TX" = bold(I)$ this is the parallel loop of @sec:tx-parallel.

== Flux through the receiving loop <sec:tx-flux-sec>
On the tilted loop @eq:tx-loop, $bold(kappa) dot bold(p) = a (kappa_u cos beta + kappa_v sin beta)$, with the projections $kappa_u = bold(kappa) dot hat(bold(u))_"TX"$ and $kappa_v = bold(kappa) dot hat(bold(v))_"TX"$. Unlike for the parallel loop these are complex, since $bold(kappa)$ has an imaginary $z$-component and the loop now has a $z$-extent. @eq:tx-jacobi still applies: $J_1 (s) \/ s$ is an even entire function of $s$, and therefore an entire function of $s^2 = p^2 + q^2$. Both sides of @eq:tx-jacobi are thus entire in $p$ and $q$, and the identity holds for complex $p$ and $q$ as well. With $p = a kappa_u$ and $q = a kappa_v$,

$
  bold(L)(bold(kappa)) & = a integral_0^(2 pi) e^(-j a (kappa_u cos beta + kappa_v sin beta)) (-sin beta thin hat(bold(u))_"TX" + cos beta thin hat(bold(v))_"TX") d beta \
  & = -2 pi j a^2 (J_1 (s)) / s (kappa_u hat(bold(v))_"TX" - kappa_v hat(bold(u))_"TX")
    = -2 pi j a^2 (J_1 (s)) / s thin hat(bold(n))_"TX" times bold(kappa),
$

since $hat(bold(n))_"TX" times hat(bold(u))_"TX" = hat(bold(v))_"TX"$ and $hat(bold(n))_"TX" times hat(bold(v))_"TX" = -hat(bold(u))_"TX"$. The argument of the Bessel function simplifies because $bold(kappa)$ is a null vector. Decomposing $bold(kappa)$ in the TX frame,

$ s^2 = a^2 (kappa_u^2 + kappa_v^2) = a^2 (bold(kappa) dot bold(kappa) - (bold(kappa) dot hat(bold(n))_"TX")^2) = -a^2 (bold(kappa) dot hat(bold(n))_"TX")^2, $

so that $s = j a thin bold(kappa) dot hat(bold(n))_"TX"$, the sign being irrelevant for an even function. With $J_1 (j x) = j I_1 (x)$, where $I_1$ is the modified Bessel function of @eq:araneo-g0, the spectrum of the TX loop becomes

$
  bold(L)(bold(kappa)) = -2 pi j a thin (I_1 (a thin bold(kappa) dot hat(bold(n))_"TX")) / (bold(kappa) dot hat(bold(n))_"TX") thin hat(bold(n))_"TX" times bold(kappa).
$ <eq:tx-l>

The quotient $I_1 (x) \/ x$ is regular in $x = 0$, where it equals $1 \/ 2$. For $hat(bold(n))_"TX" = hat(bold(z))$, $bold(kappa) dot hat(bold(z)) = j lambda$ and $I_1 (j lambda a) \/ (j lambda) = J_1 (lambda a) \/ lambda$, which is @eq:tx-l-par. The orientation of the loop enters @eq:tx-l only through its normal.

The flux follows from Stokes' theorem, @eq:gen-stokes, applied to @eq:tx-a3. The integration over the RX loop can be carried out under the spectral integral, since that integral converges absolutely under the conditions of @sec:tx-validity. For a single component, @eq:gen-loop and the definition of $bold(L)$ in @eq:tx-a-spec give

$
  integral.cont_(partial S) e^(j bold(kappa) dot bold(r)) d bold(r) = e^(j bold(kappa) dot bold(c)) integral_0^(2 pi) e^(j R thin bold(kappa) dot hat(bold(e))(alpha)) R thin hat(bold(t))(alpha) d alpha = e^(j bold(kappa) dot bold(c)) thin bold(L)_"RX" (-bold(kappa)),
$

where $bold(L)_"RX"$ is @eq:tx-l for the RX loop, with $a -> R$ and $hat(bold(n))_"TX" -> hat(bold(n))_"RX"$. Since $I_1$ is odd,

$
  bold(L)_"RX" (-bold(kappa)) = 2 pi j R thin (I_1 (R thin bold(kappa) dot hat(bold(n))_"RX")) / (bold(kappa) dot hat(bold(n))_"RX") thin hat(bold(n))_"RX" times bold(kappa).
$

The scalar product of both loop spectra again simplifies because $bold(kappa)$ is a null vector,

$
  (hat(bold(n))_"TX" times bold(kappa)) dot (hat(bold(n))_"RX" times bold(kappa))
  = (hat(bold(n))_"TX" dot hat(bold(n))_"RX") (bold(kappa) dot bold(kappa)) - (bold(kappa) dot hat(bold(n))_"TX") (bold(kappa) dot hat(bold(n))_"RX")
  = -(bold(kappa) dot hat(bold(n))_"TX") (bold(kappa) dot hat(bold(n))_"RX"),
$

so that the denominators of both spectra cancel and

$
  Phi = -(mu_0 a R i) / 2 integral.double_(RR^2) T(lambda) / lambda thin I_1 (a thin bold(kappa) dot hat(bold(n))_"TX") thin I_1 (R thin bold(kappa) dot hat(bold(n))_"RX") thin e^(j bold(kappa) dot bold(c)) d^2 bold(lambda).
$ <eq:tx-flux-2d>

In the polar form of @sec:tx-polar this gives the flux through the receiving loop,

$
  Phi = -(mu_0 a R i) / 2 integral_0^infinity T(lambda) G(lambda) d lambda, quad
  G(lambda) = integral_0^(2 pi) I_1 (lambda a thin bold(s) dot hat(bold(n))_"TX") thin I_1 (lambda R thin bold(s) dot hat(bold(n))_"RX") thin e^(j lambda thin bold(s) dot bold(c)) d xi.
$ <eq:tx-flux>

The integrand has three factors. The two factors $I_1$ come from the loops: each loop only enters through its radius and the projection of $bold(s)$ on its normal. The exponential comes from the position of the RX loop relative to the TX loop. @eq:tx-flux has three further properties that matter for its use.

==== The geometric kernel is real
Since $overline(bold(s)(xi)) = -bold(s)(xi + pi)$, $overline(I_1 (x)) = I_1 (overline(x))$ and $I_1$ is odd, the complex conjugate of the integrand of $G$ in $xi$ equals the integrand in $xi + pi$. Hence $G(lambda)$ is real, and $G(lambda) = 2 integral_0^pi "Re"[dots.c] d xi$. The flux without shield is in phase with $i$; any phase shift of $Phi$ is caused by $T(lambda)$ alone.

==== Shield and geometry are separated
The shield enters only through $T(lambda)$, the geometry of both loops only through $G(lambda)$. $G$ has to be computed once per pose, after which the dependence on $f$, $sigma$, $mu_r$ and $t$ follows from a single integral over $lambda$.

==== The source-to-shield distance does not appear
The vertical positions enter only through $z_0$, the total distance between the loop centres. As for @eq:moser-se, $b$ only enters through the conditions of @sec:tx-validity.

== Checks <sec:tx-special>
==== TX loop parallel to the shield
For $hat(bold(n))_"TX" = hat(bold(z))$, @eq:tx-a3 reduces to @eq:gen-a3, as shown in @sec:tx-parallel. Both formulations therefore give the flux of the same field through the same loop, and @eq:tx-flux equals @eq:gen-flux for every pose of the RX loop.

==== Coaxial, parallel loops
For $hat(bold(n))_"TX" = hat(bold(n))_"RX" = hat(bold(z))$ and $bold(c) = z_0 hat(bold(z))$, one has $bold(s) dot hat(bold(z)) = j$ and $bold(s) dot bold(c) = j z_0$, independent of $xi$, and $I_1 (j lambda a) I_1 (j lambda R) = -J_1 (lambda a) J_1 (lambda R)$. Then $G(lambda) = -2 pi J_1 (lambda a) J_1 (lambda R) e^(-lambda z_0)$ and

$ Phi = pi mu_0 a R i integral_0^infinity T(lambda) J_1 (lambda a) J_1 (lambda R) e^(-lambda z_0) d lambda = 2 pi R A_phi^((3)) (R, z_0), $

the loop-to-loop coupling of @moser2.

==== Coplanar loops
For $hat(bold(n))_"TX" = hat(bold(n))_"RX" = hat(bold(x))$ and $bold(c) = z_0 hat(bold(z))$, both loops lie in the $y z$-plane, which is the configuration of @araneo2002. Then $bold(s) dot hat(bold(n))_"TX" = bold(s) dot hat(bold(n))_"RX" = cos xi$ and

$ G(lambda) = e^(-lambda z_0) integral_0^(2 pi) I_1 (lambda a cos xi) thin I_1 (lambda R cos xi) d xi. $

$lambda cos xi = lambda_x$ is the component of the wave vector along the normal of the TX loop, so that $I_1 (a lambda_x)$ is the Bessel factor of @eq:araneo-g0. The integrand is non-negative, so $Phi < 0$: the RX loop captures the return flux of the TX loop.

==== Small loops
For $a, R -> 0$, $I_1 (x) approx x \/ 2$, and @eq:tx-flux-2d becomes

$
  Phi approx -(mu_0 a^2 R^2 i) / 8 integral.double_(RR^2) T(lambda) / lambda thin (bold(kappa) dot hat(bold(n))_"TX") (bold(kappa) dot hat(bold(n))_"RX") thin e^(j bold(kappa) dot bold(c)) d^2 bold(lambda)
  = hat(bold(n))_"TX"^T bold(D)(bold(c)) thin hat(bold(n))_"RX",
$ <eq:tx-dipole>

with the $3 times 3$ tensor $bold(D)(bold(c)) = -(mu_0 a^2 R^2 i) \/ 8 integral.double T(lambda) \/ lambda thin bold(kappa) bold(kappa)^T e^(j bold(kappa) dot bold(c)) d^2 bold(lambda)$. This is $Phi = pi R^2 thin hat(bold(n))_"RX" dot bold(B)^((3)) (bold(c))$, with $bold(B)^((3))$ the shielded field of a magnetic dipole $bold(m) = i pi a^2 hat(bold(n))_"TX"$. For $T = 1$ it is the classical dipole--dipole coupling. @eq:tx-dipole is the small-dipole approximation discussed in @sec:literature; its error for a given configuration follows from the difference with @eq:tx-flux.

== Invariances and degrees of freedom <sec:tx-invariance>
The rotation $bold(Q)_"TX"$ adds three parameters to the six of the RX pose. Three of the nine do not change the flux.

==== Rotation of either loop about its own normal
The argument of @sec:gen-invariance applies to both loops, and @eq:tx-flux depends on $bold(Q)_"TX"$ and $bold(Q)$ only through $hat(bold(n))_"TX"$ and $hat(bold(n))_"RX"$.

==== Rotation of the complete configuration about $hat(bold(z))$
The shield is invariant under this rotation, so rotating $hat(bold(n))_"TX"$, $hat(bold(n))_"RX"$ and $bold(c)$ together leaves $Phi$ unchanged. It no longer applies to the RX loop alone, as it did in @sec:gen-invariance. The frame is nevertheless kept fixed to the shield, as in NEC-2, and this rotation is not used to eliminate a parameter. It serves as a check on the implementation instead.

Two further symmetries do not remove a parameter, but restrict their range.

==== Reversal of a normal
Reversing the sense of traversal of a loop changes the sign of its normal. Since $I_1$ is odd, $Phi$ changes sign and $|Phi|$ is unchanged.

==== Reflection in the $x z$-plane
The substitution $xi -> -xi$ in @eq:tx-flux changes the sign of the $y$-components of $hat(bold(n))_"TX"$, $hat(bold(n))_"RX"$ and $bold(c)$ at once. With $n_(y,"TX") = -sin zeta$ and $n_(y,"RX") = -sin psi$ from @sec:tx-orientation, this gives $Phi(zeta, y_0, psi) = Phi(-zeta, -y_0, -psi)$.

The position of the TX loop and the orientation of the shield add no parameters either. Since the shield is invariant under translations parallel to it, a TX loop with its centre in $bold(d) = (x_d, y_d, 0)$ and an RX loop in $bold(c)$ give the same flux as a TX loop in $O$ and an RX loop in $bold(c) - bold(d)$; a displacement along $hat(bold(z))$ changes the distance $b$ to the shield, and is accounted for by $b$. In the same way the flux does not change under a rigid motion of the complete configuration, so a TX loop parallel to the $x y$-plane combined with a shield rotated over $bold(Q)_s$ about $O$ is equivalent to a shield parallel to the $x y$-plane combined with a TX loop with $bold(Q)_"TX" = bold(Q)_s^T$ and an RX loop with $bold(c) -> bold(Q)_s^T bold(c)$ and $bold(Q) -> bold(Q)_s^T bold(Q)$.

The flux is thus a function of seven parameters $(gamma, zeta, bold(c), psi, theta)$: the two angles that fix $hat(bold(n))_"TX"$, the centre $bold(c) = (x_0, y_0, z_0)$ of the RX loop and the two angles that fix $hat(bold(n))_"RX"$. One combination of them is redundant, since rotating $hat(bold(n))_"TX"$, $hat(bold(n))_"RX"$ and $bold(c)$ together about $hat(bold(z))$ does not change $Phi$. For $hat(bold(n))_"TX" = hat(bold(z))$ the TX loop is axisymmetric again, the rotation about $hat(bold(z))$ acts on the RX loop alone, and the four parameters of @sec:gen-invariance are recovered.

== Orientation of the TX loop <sec:tx-orientation>
The TX loop is oriented in the same way as the RX loop in @sec:gen-orientation: first over $zeta$ about the $x$-axis, then over $gamma$ about the $y$-axis, with $bold(R)_x$ and $bold(R)_y$ from @eq:gen-rot. This is @eq:gen-q-euler with $psi -> zeta$ and $theta -> gamma$, and its columns are the axes of the TX loop,

$
  bold(Q)_"TX" = bold(R)_y (gamma) bold(R)_x (zeta) = mat(
    cos gamma, sin gamma sin zeta, sin gamma cos zeta;
    0, cos zeta, -sin zeta;
    -sin gamma, cos gamma sin zeta, cos gamma cos zeta
  ), \
  hat(bold(u))_"TX" = vec(cos gamma, 0, -sin gamma), quad
  hat(bold(v))_"TX" = vec(sin gamma sin zeta, cos zeta, cos gamma sin zeta), quad
  hat(bold(n))_"TX" = vec(sin gamma cos zeta, -sin zeta, cos gamma cos zeta).
$ <eq:tx-q-euler>

Every normal with $n_z >= 0$ is reached with $gamma, zeta in [-pi \/ 2, pi \/ 2]$, and a reversed normal only changes the sign of $Phi$, so this range suffices for $|Phi|$. By the reflection of @sec:tx-invariance, $zeta >= 0$ may be assumed as well. With $hat(bold(n))_"RX"$ from @eq:gen-n-euler and $bold(c) = (x_0, y_0, z_0)$, the three projections in @eq:tx-flux are

$
  bold(s) dot hat(bold(n))_"TX" & = sin gamma cos zeta cos xi - sin zeta sin xi + j cos gamma cos zeta, \
  bold(s) dot hat(bold(n))_"RX" & = sin theta cos psi cos xi - sin psi sin xi + j cos theta cos psi, \
  bold(s) dot bold(c) & = x_0 cos xi + y_0 sin xi + j z_0,
$ <eq:tx-proj>

The two loops enter in exactly the same form. Substituting the projections in @eq:tx-flux gives the kernel in terms of the four angles,

$
  G(lambda) = & e^(-lambda z_0) integral_0^(2 pi) I_1 (lambda a (sin gamma cos zeta cos xi - sin zeta sin xi + j cos gamma cos zeta)) \
  & I_1 (lambda R (sin theta cos psi cos xi - sin psi sin xi + j cos theta cos psi)) thin e^(j lambda (x_0 cos xi + y_0 sin xi)) d xi.
$ <eq:tx-flux-euler>

For $gamma = zeta = 0$ the first factor is $I_1 (j lambda a) = j J_1 (lambda a)$, independent of $xi$, and @eq:tx-flux-euler is the kernel of a TX loop parallel to the shield.

== Range of validity <sec:tx-validity>
Assumptions 3 and 5 constrain the pose of both loops. By the argument of @sec:gen-validity, the highest point of the TX loop lies at $z = a sqrt(1 - n_(z,"TX")^2)$, with $n_(z,"TX") = cos gamma cos zeta$. Likewise, the lowest point of the RX loop lies at $z_0 - R sqrt(1 - n_(z,"RX")^2)$, with $n_(z,"RX") = cos psi cos theta$. Both assumptions hold if and only if

$ a sqrt(1 - n_(z,"TX")^2) < b quad "and" quad z_0 - R sqrt(1 - n_(z,"RX")^2) > c. $ <eq:tx-validity>

These conditions also guarantee the convergence of @eq:tx-flux. From $I_1 (x) = 1 / pi integral_0^pi e^(x cos u) cos u thin d u$ it follows that $|I_1 (x)| <= e^(|"Re" x|)$. By @eq:tx-proj, $|"Re"(lambda a thin bold(s) dot hat(bold(n))_"TX")| <= lambda a sqrt(1 - n_(z,"TX")^2)$ and $|"Re"(lambda R thin bold(s) dot hat(bold(n))_"RX")| <= lambda R sqrt(1 - n_(z,"RX")^2)$, while $|e^(j lambda thin bold(s) dot bold(c))| = e^(-lambda z_0)$. The integrand of $G$ is therefore bounded by

$ e^(-lambda (z_0 - R sqrt(1 - n_(z,"RX")^2) - a sqrt(1 - n_(z,"TX")^2))), $

which decays exponentially by @eq:tx-validity, since $c > b$. $T(lambda)$ is bounded, so @eq:tx-flux converges absolutely. The same condition, every point of the RX loop above every point of the TX loop, is the one under which @eq:tx-weyl was applied.

== Shielding effectiveness of a rotated transmitting loop <sec:tx-se>
The SE is defined as in @eq:gen-se, now with both fluxes from @eq:tx-flux. By the separation of shield and geometry the open and shielded fluxes share the same kernel $G$, and

$
  "SE"(gamma, zeta, bold(c), psi, theta) = 20 log_10 lr(|(integral_0^infinity G(lambda) d lambda) / (integral_0^infinity T(lambda) G(lambda) d lambda)|).
$ <eq:tx-se>

Unlike @eq:gen-se, the SE is now a function of the seven parameters of @sec:tx-invariance, of which one combination is redundant.

The remark of @sec:generalisation on poses where $Phi^"open"$ vanishes applies with more force, since the tilted TX loop adds poses of this kind. For a TX loop perpendicular to the shield, $n_(z,"TX") = cos gamma cos zeta = 0$, the projection $bold(s) dot hat(bold(n))_"TX" = n_(x,"TX") cos xi + n_(y,"TX") sin xi$ is real and changes sign under $xi -> xi + pi$. For a parallel RX loop on the axis, $hat(bold(n))_"RX" = hat(bold(z))$ and $bold(c) = z_0 hat(bold(z))$, the kernel is then

$ G(lambda) = I_1 (j lambda R) e^(-lambda z_0) integral_0^(2 pi) I_1 (lambda a (n_(x,"TX") cos xi + n_(y,"TX") sin xi)) d xi = 0, $

since $I_1$ is odd. The case $gamma = pi \/ 2$ is one example. Both fluxes vanish identically for every shield, and the SE is not defined. Such poses are reported separately, as in @sec:generalisation.

// == Numerical evaluation
// For the numerical evaluation of $G$ the trapezoidal rule in $xi$ is well suited: the integrand is a smooth, $2 pi$-periodic function, for which the rule converges exponentially. At large $lambda$ the factors $I_1$ grow exponentially while $e^(j lambda thin bold(s) dot bold(c))$ decays, so the exponentially scaled function $e^(-|"Re" x|) I_1 (x)$ is evaluated and the exponents are combined before multiplication.
