= Generalisation to an arbitrarily placed receiving loop <sec:generalisation>

The closed-form results of @sec:literature give the field behind the shield only in the coaxial configuration, observed either in a point on the axis @moser1 @moser1988 or with an RX loop that is coaxial with and parallel to the source @moser2. In this chapter the RX loop is given an arbitrary position and orientation.

No new boundary-value problem has to be solved for this. The source and the shield do not change, so Moser's field behind the shield stays the same. Only the RX loop moves, and the flux it captures follows from one line integral along the loop. The steps are:

- write Moser's vector potential in Cartesian coordinates.
- compute the flux through a parallel loop that is shifted away from the axis.
- extend this to a loop that is also tilted.
- use the symmetry of the setup to reduce the number of parameters.
- state when the result is valid and define the SE for an arbitrary pose.

== Assumptions and geometry <sec:gen-geometry>
The global frame $(O; hat(bold(x)), hat(bold(y)), hat(bold(z)))$ is attached to the transmitting loop, a filamentary circular loop of radius $a$ carrying a current $i$, centred in $O$ in the plane $z = 0$. The shield is the slab $b <= z <= c$ of @sec:literature, of thickness $t = c - b$, so that region 3 is the half-space $z > c$. The receiving loop is a filamentary circular loop of radius $R$. The analysis rests on four assumptions.

+ The quasi-static conditions of @sec:quasi-static hold, so that $tau_0 = lambda$ in @eq:moser-tau.
+ The receiving loop is open-circuited, or loaded by a high impedance, so that its own current has no effect on the source or on the eddy currents in the shield. Its open-circuit voltage is then $V = -j omega Phi$.
+ The receiving loop lies entirely in region 3.
+ The shield extends infinitely, so that source and shield together remain axisymmetric about the $z$-axis.

== Vector potential behind the shield
Under these assumptions the field in region 3 is the one derived by Moser @moser1. Denoting the cylindrical radius by $rho$, to keep $bold(r)$ free for the position vector,

$
  bold(A)^((3)) = A_phi (rho, z) thin hat(bold(phi)), quad
  A_phi (rho, z) = 2 mu a i integral_0^infinity (C lambda tau) / tau_0^2 J_1 (lambda a) J_1 (lambda rho) e^(-tau_0 z - t (tau - tau_0)) d lambda,
$ <eq:gen-a3>

with $mu = mu_0 mu_r$, $tau$ and $tau_0$ from @eq:moser-tau and $C$ from @eq:moser-c. Without the shield, $A_phi$ is given by @eq:moser-a with $r$ replaced by $rho$. The rest of this chapter only uses two properties of @eq:gen-a3: $bold(A)$ points in the $hat(bold(phi))$-direction, and $A_phi$ does not depend on $phi$.

== Cartesian form of the vector potential <sec:gen-unit-vectors>
The RX loop will be described in Cartesian coordinates, so both $rho$ and $hat(bold(phi))$ have to be written in $x$ and $y$. With $cos phi = x \/ rho$ and $sin phi = y \/ rho$, see @fig:gen-unit-vectors, the radial unit vector is

$
  hat(bold(rho)) = cos phi thin hat(bold(x)) + sin phi thin hat(bold(y)) = 1 / rho thin (x thin hat(bold(x)) + y thin hat(bold(y))).
$ <eq:gen-rho-hat>

#figure(
  image("../images/gen-unit-vectors.svg", width: 55%),
  caption: [Cartesian and cylindrical unit vectors in a point in the $x y$-plane],
) <fig:gen-unit-vectors>

The azimuthal unit vector is $hat(bold(rho))$ rotated over $+pi \/ 2$ in the $x y$-plane,

$
  hat(bold(phi)) = cos(phi + pi / 2) thin hat(bold(x)) + sin(phi + pi / 2) thin hat(bold(y)) = -sin phi thin hat(bold(x)) + cos phi thin hat(bold(y)) = 1 / rho thin (-y thin hat(bold(x)) + x thin hat(bold(y))).
$ <eq:gen-phi-hat>

For $A_phi$ itself only $rho = sqrt(x^2 + y^2)$ has to be substituted. Because the setup is axisymmetric, $A_phi$ has the same value in all points at the same distance $rho$ from the axis and the same height $z$; the angle $phi$ only enters through the direction $hat(bold(phi))$. The vector potential in a Cartesian point is therefore

$
  bold(A)^((3)) (x, y, z) = A_phi (sqrt(x^2 + y^2), z) / sqrt(x^2 + y^2) thin (-y thin hat(bold(x)) + x thin hat(bold(y))).
$ <eq:gen-a-cart>

On the axis $hat(bold(phi))$ is not defined, but the field is: $J_1 (lambda rho) \/ rho -> lambda \/ 2$ for $rho -> 0$, so $A_phi \/ rho$ stays finite and @eq:gen-a-cart can be used everywhere in region 3, also for a loop that crosses the axis.

== Flux through a laterally displaced loop <sec:gen-displaced>
As a first step, take an RX loop of radius $R$ that is parallel to the source but shifted away from its axis, with centre $(x_0, y_0, z_0)$. The flux through the loop follows from Stokes' theorem,

$
  Phi = integral.double_S bold(B) dot d bold(S) = integral.double_S (nabla times bold(A)) dot d bold(S) = integral.cont_(partial S) bold(A) dot d bold(r).
$ <eq:gen-stokes>

The loop is parametrised by the angle $alpha in [0, 2 pi)$ around its own centre,

$
  bold(r)(alpha) & = (x_0 + R cos alpha) thin hat(bold(x)) + (y_0 + R sin alpha) thin hat(bold(y)) + z_0 hat(bold(z)), \
       d bold(r) & = R (-sin alpha thin hat(bold(x)) + cos alpha thin hat(bold(y))) thin d alpha.
$ <RX-par>

Along the loop, the distance to the axis changes with $alpha$,

$ rho(alpha) = sqrt(x^2 (alpha) + y^2 (alpha)) = sqrt((x_0 + R cos alpha)^2 + (y_0 + R sin alpha)^2). $

Once the loop is shifted, $hat(bold(phi))$ and $d bold(r)$ no longer point in the same direction, so their dot product has to be worked out. With @eq:gen-a-cart, and $A_phi$ short for $A_phi (rho(alpha), z_0)$,

$
  bold(A)^((3)) dot d bold(r) & = A_phi / rho(alpha) thin (-y(alpha) thin hat(bold(x)) + x(alpha) thin hat(bold(y))) dot R (-sin alpha thin hat(bold(x)) + cos alpha thin hat(bold(y))) thin d alpha \
  & = A_phi thin R / rho(alpha) thin (y(alpha) sin alpha + x(alpha) cos alpha) thin d alpha \
  & = A_phi thin R / rho(alpha) thin (y_0 sin alpha + R sin^2 alpha + x_0 cos alpha + R cos^2 alpha) thin d alpha \
  & = A_phi thin R / rho(alpha) thin (x_0 cos alpha + y_0 sin alpha + R) thin d alpha.
$

Substituting in @eq:gen-stokes gives the flux through the displaced loop,

$
  Phi = integral_0^(2 pi) A_phi (rho(alpha), z_0) thin R / rho(alpha) thin (x_0 cos alpha + y_0 sin alpha + R) thin d alpha.
$ <eq:gen-flux-xy>

== Pose of the receiving loop
#figure(
  image("../images/RX.png", width: 55%),
  caption: [Receiving loop in $bold(c) = (0, 0, z_0)$ with its local frame tilted over $theta$.],
) <fig:gen-loop-pose>

To also tilt the loop, a local frame is attached to it: its centre $bold(c) = (x_0, y_0, z_0)$ and three orthonormal unit vectors $hat(bold(u))$, $hat(bold(v))$ and $hat(bold(n)) = hat(bold(u)) times hat(bold(v))$, see @fig:gen-loop-pose. The loop lies in the plane spanned by $hat(bold(u))$ and $hat(bold(v))$, and $hat(bold(n))$ is its normal. Collecting the three vectors as the columns of a rotation matrix,

$
  bold(Q) = mat(hat(bold(u)), hat(bold(v)), hat(bold(n))),
$ <eq:gen-affine>

a point $bold(p)$ in the local frame is found in the global frame at $bold(r) = bold(c) + bold(Q) bold(p)$. A rotation does not change lengths, so the loop stays a circle of radius $R$. In the local frame the loop is $bold(p)(alpha) = R (cos alpha, sin alpha, 0)^T$, so in the global frame

$
  bold(r)(alpha) = bold(c) + R hat(bold(e))(alpha), quad (d bold(r)) / (d alpha) = R hat(bold(t))(alpha),
$ <eq:gen-loop>

with the radial and tangential unit vectors

$
  hat(bold(e))(alpha) = cos alpha thin hat(bold(u)) + sin alpha thin hat(bold(v)), quad
  hat(bold(t))(alpha) = -sin alpha thin hat(bold(u)) + cos alpha thin hat(bold(v)), quad
  hat(bold(e)) times hat(bold(t)) = hat(bold(n)).
$ <eq:gen-et>

The loop is traversed in the direction of increasing $alpha$, which fixes, by the right-hand rule, the positive direction of $hat(bold(n))$ and therefore the sign of $Phi$ and $V$. For $bold(Q) = bold(I)$ this is the parallel loop of @sec:gen-displaced.

== Flux through the receiving loop
The flux again follows from @eq:gen-stokes. The flat disc bounded by the loop lies in region 3 together with the loop, so @eq:gen-a3 holds on the whole surface. Written out in components, @eq:gen-loop and @eq:gen-et give

$
  x(alpha) & = x_0 + R (u_x cos alpha + v_x sin alpha), \
  y(alpha) & = y_0 + R (u_y cos alpha + v_y sin alpha), \
  z(alpha) & = z_0 + R (u_z cos alpha + v_z sin alpha), \
  d bold(r) & = R vec(-u_x sin alpha + v_x cos alpha, -u_y sin alpha + v_y cos alpha, -u_z sin alpha + v_z cos alpha) d alpha,
$ <eq:gen-rhoz>

with, as before, $rho(alpha) = sqrt(x^2 (alpha) + y^2 (alpha))$. Unlike for the parallel loop, $z$ now also changes along the loop. Since $hat(bold(phi))$ has no $z$-component, only the $x$- and $y$-components of $d bold(r)$ contribute. With $A_phi$ short for $A_phi (rho(alpha), z(alpha))$,

$
  bold(A)^((3)) dot d bold(r) & = A_phi thin R / rho(alpha) thin [-y(alpha) (-u_x sin alpha + v_x cos alpha) + x(alpha) (-u_y sin alpha + v_y cos alpha)] thin d alpha \
  & = A_phi thin R / rho(alpha) thin [-(y_0 + R u_y cos alpha + R v_y sin alpha) (-u_x sin alpha + v_x cos alpha) \
    & quad + (x_0 + R u_x cos alpha + R v_x sin alpha) (-u_y sin alpha + v_y cos alpha)] thin d alpha \
  & = A_phi thin R / rho(alpha) thin [y_0 (u_x sin alpha - v_x cos alpha) - x_0 (u_y sin alpha - v_y cos alpha) \
    & quad + R (u_x v_y - u_y v_x) (cos^2 alpha + sin^2 alpha)] thin d alpha \
  & = A_phi thin R / rho(alpha) thin [R n_z + y_0 (u_x sin alpha - v_x cos alpha) - x_0 (u_y sin alpha - v_y cos alpha)] thin d alpha,
$ <eq:gen-adr>

where $u_x v_y - u_y v_x = n_z$ is the $z$-component of $hat(bold(n)) = hat(bold(u)) times hat(bold(v))$. Substituting in @eq:gen-stokes gives the flux through the receiving loop,

$
  Phi = & integral_0^(2 pi) A_phi (rho(alpha), z(alpha)) thin R / rho(alpha) thin [R n_z + y_0 (u_x sin alpha - v_x cos alpha) \
    & - x_0 (u_y sin alpha - v_y cos alpha)] thin d alpha.
$ <eq:gen-flux>

The bracket has two parts. The term $R n_z$ comes from the tilt: only the projection of the loop onto the shield plane counts. The terms in $x_0$ and $y_0$ come from the offset of the loop to the axis of the source.

==== Comparison with the loop integral of Hansen and Moser <sec:gen-jacobian>
For a coaxial, parallel loop, @eq:gen-flux reduces to $Phi = 2 pi R A_phi (R, z_0)$ (@sec:gen-special). The same result follows from the surface integral of @eq:gen-stokes. On the flat disc $d bold(S) = rho thin d rho thin d phi thin hat(bold(z))$, so
$
  Phi = integral_0^(2 pi) integral_0^R B_z (rho, z_0) thin rho thin d rho thin d phi = 2 pi integral_0^R B_z (rho, z_0) thin rho thin d rho.
$
With $B_z = (1 \/ rho) thin partial (rho A_phi) \/ partial rho$ and $d(x J_1 (x)) \/ d x = x J_0 (x)$, @eq:moser-a gives $B_z = (mu_0 a i) / 2 integral_0^infinity lambda^2 / tau_0 J_1 (lambda a) J_0 (lambda rho) e^(-tau_0 z) d lambda$, and the radial integral
$
  integral_0^R J_0 (lambda rho) thin rho thin d rho = R / lambda J_1 (lambda R)
$
returns exactly $2 pi R A_phi (R, z_0)$. The factor $J_0 (rho \/ y)$ in @eq:hansen-se is this $B_z$, and with $y = 1 \/ lambda$ also its factor $1 \/ (y^3 zeta_0)$ agrees, since $lambda^2 \/ tau_0 thin d lambda = d y \/ (y^3 zeta_0)$. What @eq:hansen-se lacks is the Jacobian $rho$ in the integral over the disc. Without it, the expression is not a flux:

- its dimension is $"T" dot "m"$ instead of $"Wb" = "T" dot "m"^2$;
- a uniform field $B_0$ gives $B_0 a$ instead of $pi a^2 B_0$;
- the missing $rho$ does not cancel in the ratio of @eq:hansen-se, unlike the missing $2 pi$, because it is a weight inside the integral and not a constant factor. Every ring of the disc gets the same weight regardless of its area, so the field near the axis is overweighted and the field near the edge underweighted.

The two expressions only give the same SE when the open and shielded $B_z$ have the same radial profile over the loop, which is approximately the case for spacings large compared to the loop radius. For spacings comparable to or smaller than the loop radius, precisely the regime in which @moser2 reports that the bathtub of @sec:literature disappears, they differ. From @moser2 alone it cannot be determined whether the omission is only a misprint or also entered their computations.

The model of this thesis does not have this problem. Stokes' theorem replaces the surface integral by a line integral along the loop, whose line element $R thin d alpha$ is part of the parametrisation @eq:gen-loop, so there is no area element left to omit. That @eq:gen-flux is a flux is confirmed by the uniform-field check of @sec:gen-special, which gives exactly $pi R^2 B_0 n_z$.

== Checks <sec:gen-special>
==== Uniform field
For $bold(B) = B_0 hat(bold(z))$ one has $A_phi = B_0 rho \/ 2$, so $A_phi \/ rho = B_0 \/ 2$ is constant. The offset terms are then pure sines and cosines and integrate to zero, and @eq:gen-flux gives $Phi = pi R^2 B_0 n_z$, the flux of a uniform field through a tilted disc.

==== Coaxial, parallel loops
For $bold(c) = z_0 hat(bold(z))$ and $bold(Q) = bold(I)$, one has $x_0 = y_0 = 0$, $n_z = 1$ and $rho(alpha) = R$. @eq:gen-flux becomes $Phi = 2 pi R A_phi (R, z_0)$, the loop-to-loop coupling that @moser2 sets out to compute, with the Jacobian of @sec:gen-jacobian included.

==== Parallel, laterally displaced loops
For $bold(Q) = bold(I)$, so that $hat(bold(u)) = hat(bold(x))$, $hat(bold(v)) = hat(bold(y))$ and $n_z = 1$, the offset terms become $x_0 cos alpha + y_0 sin alpha$ and @eq:gen-flux reduces to @eq:gen-flux-xy.

==== Small receiving loop
For $R -> 0$ the flux density is uniform over the disc and $Phi -> pi R^2 thin hat(bold(n)) dot bold(B)^((3)) (bold(c))$. On the axis and with $hat(bold(n)) = hat(bold(z))$, the ratio of the open and shielded flux reduces to the point-wise SE of Moser, @eq:moser-se.

== Invariances and degrees of freedom <sec:gen-invariance>
The pose of the RX loop has six parameters: three for the centre $bold(c)$ and three for the rotation $bold(Q)$. Two of them do not change the flux.

==== Rotation about the loop normal
Rotating the loop over an angle $delta$ about its own normal keeps $hat(bold(n))$, and only shifts the starting point on the circle: $hat(bold(e))(alpha) -> hat(bold(e))(alpha + delta)$ and $hat(bold(t))(alpha) -> hat(bold(t))(alpha + delta)$. It is the same circle, traversed in the same sense, and since the integrand of @eq:gen-flux is $2 pi$-periodic, $Phi$ does not change. The flux therefore depends on $bold(Q)$ only through $hat(bold(n))$.

==== Rotation about the axis of the source
Source and shield are axisymmetric, so rotating the complete RX loop about the $z$-axis does not change what it sees: $n_z$, $rho(alpha)$ and $z(alpha)$ stay the same, and so does $Phi$.

The flux is thus a function of four parameters: the distance $rho_0 = sqrt(x_0^2 + y_0^2)$ of the centre to the axis, the height $z_0$, and the two angles that fix $hat(bold(n))$. Using the second invariance, the centre may be placed in the $x z$-plane, $y_0 = 0$. The same holds for the SE, since the open and shielded vector potentials have the same symmetry.

== Orientation of the RX loop <sec:gen-orientation>
The loop is oriented by two rotations about the global axes: first over $psi$ about the $x$-axis, then over $theta$ about the $y$-axis, with

$
  bold(R)_x (psi) = mat(1, 0, 0; 0, cos psi, -sin psi; 0, sin psi, cos psi), quad
  bold(R)_y (theta) = mat(cos theta, 0, sin theta; 0, 1, 0; -sin theta, 0, cos theta).
$ <eq:gen-rot>

The rotation applied first stands on the right, so that

$
  bold(Q) = bold(R)_y (theta) bold(R)_x (psi) = mat(
    cos theta, sin theta sin psi, sin theta cos psi;
    0, cos psi, -sin psi;
    -sin theta, cos theta sin psi, cos theta cos psi
  ).
$ <eq:gen-q-euler>

The order matters, since $bold(R)_y bold(R)_x != bold(R)_x bold(R)_y$. By @eq:gen-affine, the columns of @eq:gen-q-euler are the axes of the loop,

$
  hat(bold(u)) = vec(cos theta, 0, -sin theta), quad
  hat(bold(v)) = vec(sin theta sin psi, cos psi, cos theta sin psi), quad
  hat(bold(n)) = vec(sin theta cos psi, -sin psi, cos theta cos psi).
$ <eq:gen-n-euler>

The normal component along the shield normal is $n_z = cos psi cos theta$. Substituting @eq:gen-n-euler in @eq:gen-rhoz gives

$
  x(alpha) & = x_0 + R (cos theta cos alpha + sin theta sin psi sin alpha), \
  y(alpha) & = y_0 + R cos psi sin alpha, \
  z(alpha) & = z_0 + R (cos theta sin psi sin alpha - sin theta cos alpha),
$

and substituting it in @eq:gen-flux gives the flux in terms of the two angles,

$
  Phi = & integral_0^(2 pi) A_phi (rho(alpha), z(alpha)) thin R / rho(alpha) thin [R cos psi cos theta + x_0 cos psi cos alpha \
    & + y_0 (cos theta sin alpha - sin theta sin psi cos alpha)] thin d alpha.
$ <eq:gen-flux-euler>

For $psi = theta = 0$ this reduces to @eq:gen-flux-xy.

== Range of validity <sec:gen-validity>
The third assumption of @sec:gen-geometry limits the pose. By @eq:gen-rhoz, $z(alpha) - z_0 = R (u_z cos alpha + v_z sin alpha)$, whose minimum is $-R sqrt(u_z^2 + v_z^2)$. The third row of $bold(Q)$ is a unit vector, so $u_z^2 + v_z^2 = 1 - n_z^2$. The receiving loop lies entirely in region 3 if and only if

$ z_0 - R sqrt(1 - n_z^2) > c. $ <eq:gen-validity>

== Shielding effectiveness of an arbitrarily placed loop
The open-circuit voltage is proportional to the flux, so the SE of a receiving loop in an arbitrary pose is defined as

$ "SE"(bold(c), psi, theta) = 20 log_10 lr(|Phi^"open" / Phi^"shield"|), $ <eq:gen-se>

where both fluxes follow from @eq:gen-flux for the same pose, with $A_phi$ from @eq:moser-a and @eq:gen-a3 respectively. Unlike @eq:moser-se, the SE is no longer a single value per frequency but a function of the four pose parameters of @sec:gen-invariance.

This definition fails for poses where $Phi^"open"$ vanishes. For a loop centred on the axis, $bold(c) = z_0 hat(bold(z))$, the offset terms vanish and $Phi = R^2 n_z integral_0^(2 pi) A_phi \/ rho thin d alpha$, so both fluxes are zero when the loop is tilted to $n_z = 0$. Close to such poses the SE is a ratio of two small numbers that says more about the orientation of the loop than about the shield. These poses are therefore reported separately instead of being read as high or low shielding.

// == Numerical evaluation
// @eq:gen-flux is a double integral, over the loop parameter $alpha$ and over the spectral variable $lambda$ of @eq:gen-a3. The inner integral is evaluated for every point of the discretised loop. For the outer integral the trapezoidal rule is used, which for a smooth $2 pi$-periodic integrand converges exponentially in the number of points, so that a modest number of points along the loop suffices.
// TODO: NEC-vergelijking toevoegen (figuur + max. afwijking in dB), configuraties: coaxiaal, verschoven, gekanteld.
