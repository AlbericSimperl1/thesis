= Verification against full-wave simulations <sec:verification>

By checking @sec:gen-special and @sec:tx-special there is only an indication that the flux expressions of @sec:generalisation and @sec:tx-rotation reduce to the results found in the literature. This indication does not show that all intermediate expressions are correct. Every case fixes the pose to a special, quite extreme case, for example a coaxial, parallel or coplanar configuration. Most of the terms that the generalisation adds vanish in these ideal cases. The offset terms derived in @eq:gen-flux and the angle between both loops all fall to 0. If one of these terms had an error, for example a sign-flip in the rotation matrix, the wrong order of rotations or the wrong handedness selected for the local and global frames. All of these errors would pass unnoticed. For a generalized pose the literature offers no reference, so its correctness has to be established compared to independent, trusted software.

Even more, all expressions are evaluated numerically. The flux is a double integral since it integrates over both the RX loop and the spectral variable. The integrand itself oscillates and decays exponentially. To translate the mathematics into a program, a lot of freedom occurs, such as the coordinate transformations' instance, the numerical basis of the loop and field and the limits of the spectral integral. None of these choices are visible in the analytical derivation.

The reference is provided by two full-wave solvers, both of which solve Maxwell's equations directly. They don't share the formulation or the analytical model, so the agreements found cannot be a result of a common error. 
A perfect agreement can not be expected, since the solvers do not make all the assumptions of @sec:gen-geometry and @sec:tx-geometry. These differences are listed in @sec:ver-deviations.

The error between the model and solver follows from two seperate differences in approach. Firstly, the model may have some errors of its own, which this chapter is meant to detect. Secondly, the model omits some physical effects. To keep these differences seperated, the geometry is configured to keep the omitted effects relatively small.

== Implementation of the analytical model <sec:ver-matlab>
The analytical model is implemented in MATLAB. Only the choices that affect the result are described here.

The geometric transformations are verified first without a shield, so $forall lambda : T(lambda) = 1$, this causes the field of the TX loop to be the free-space field of a circular loop. It is computed via Biot-Savart's law, this follows from the quasi-static assumption made in @sec:gen-geometry.
With this loop divided in 250 straight segments.

All results are normalised to a TX current of $1$ A. For NEC, the field is divided by the current that NEC computes at the feed point of the TX loop.

== Reference solvers <sec:ver-solvers>
The solvers used do not make all the assumptions of @sec:gen-geometry and @sec:tx-geometry, so a perfect agreement can not be expected. The resulting deviations are listed in @sec:ver-deviations.

=== NEC <sec:ver-nec>
NEC-2 @burke1981 is a method of moments (MoM) solver. Only the conductors are discretised in solvers as these, every wire is divided into short segments and the unknown current is expanded in basis functions on these segments. By demanding that the tangential electric field vanishes on the PEC wires gives the electric-field integral equation, which becomes $bold(Z) bold(I) = bold(V)$ in testing for the segment currents. The field in any point can be expressed as the sum of the contributions of all segments because of this @koraqi2026.

This thesis uses NEC to verify the geometric transformations. Since the conductors are represented as wires, a shield can only be approximated by a wire grid. In shields as these the eddy currents can only follow the wires, the field leaks through the openings and around the edges. Even more, the diffusion through the thickness of the sheet is omitted. For the same reason @koraqi2026 only used NEC for the open configuration. Without a shield ($ forall lambda : T(lambda) = 1$) all differences between NEC and the model result from errors in the geometric generalization, which is exactly what has to be tested.

==== Geometry
@lst:ver-nec-deck shows the input file used to create the desired geometry in NEC-2.

// maken rx lus 
The command `GA` with ID tag 1 creates the RX loop as a circle of 36 segments. `GM` rotates this loop 90° into a horizontal plane and moves it to the desired height $d$, placing it in $(0, 0, d)$. The final flag indicates to which ID this shift is applied. `LD` places a small series resistance of 1 Ω on the first segment of the RX loop.
// tx loop maken
A second `GA` command, now with ID 2 constructs a loop identical to the first. The next two `GM` commands then place the loop parallel to the first in $(0, 0, 0)$. After which the second `GM` tilts the loop over $zeta$ about $hat(x)$ and places it in a point $(a, b, c)$ such that the relative rotation of the RX loop is $psi = -zeta$. Since `GM` rotates about the origin and not about the RX centre $bold(c) = (0, 0, d)$, this point is the translation $(bold(I) - bold(R)_x (zeta)) bold(c)$,

$ (a, b, c) = (0, thin d sin zeta, thin d (1 - cos zeta)). $ <eq:ver-nec-shift>

The TX loop is fed with a voltage source of 1 V (`EX`), all fields are normalised to the resulting TX current, and `NH` requests the magnetic field on a $200 times 200$ grid in the plane $z = d - 1$ cm, parallel to the RX loop. This plane lies just below the RX loop, so that it does not intersect the RX wire, where the field of the wire itself becomes singular. By commenting out the command constructing the RX loop, its own induced current will have no effect on the measured field (assumption 2 of @sec:gen-geometry). The frequency of 10 MHz keeps $k r approx 0.06$, while the segments are still long enough for a well-conditioned system @koraqi2026[p. 68].

#figure(
  ```
  GA  1  36   0.050000  0    360   0.001000
  GM  0  0    90.0000   0.0  0.0   0.0000    0.0000  d       1
  GA  2  36   0.150000  0    360   0.001000
  GM  0  0    90.0000   0.0  0.0   0.0000    0.0000  0.0000  2
  GM  0  0    ζ         0.0  0.0   a         b       c       2
  GE  0
  LD  0  1    1         0    1
  GN  -1
  EK
  EX  0  2    1         0    1     0         0
  FR  0  0    0         0    10.0  0
  NH  0  200  200       1    -0.2  -0.2      d-0.01  0.002   0.002  0
  EN
  ```,
  caption: [NEC-2 input file for the unshielded case $(d, zeta, 0)$],
) <lst:ver-nec-deck>

==== Tilting the TX instead of the RX loop
NEC-2 evaluates the near field (`NH`) only on grids whose planes are parallel to its coordinate planes. A tilted RX loop can therefore not be sampled directly, as no evaluation plane coincides with the surface it spans. The rotation is instead applied to the TX loop. In the model the RX loop is tilted by $bold(R) = bold(R)_x (psi)$ about its centre $bold(c) = (0, 0, d)$. In NEC-2 the RX loop stays horizontal and the TX loop is tilted by $bold(R)^T = bold(R)_x (zeta)$, with $zeta = -psi$, about the same point. Both loops then have the same relative pose.

Geometrically, a rotation about $bold(c)$ preserves the distance to $bold(c)$ and the angle between the TX normal and the radius. The TX centre therefore stays on the sphere $S(bold(c); d)$, and the TX plane stays tangent to it, as it is in the coaxial configuration. Any RX tilt is thus reproduced by the point of tangency $(a, b, c)$ of @eq:ver-nec-shift together with the tilt $zeta$.

With a shield this swap is no longer allowed, since the shield fixes a direction. Since the shield will always be parallel to $hat(x)$ and $hat(y)$ of the global frame, the direction will always be fixed the exact same way.

Evidently, direct rotation and displacement of the TX loop can be implemented directly in the geometry. Since the generalisation of @sec:tx-rotation already describes the pose of the TX loop, all degrees of freedom can be set without the swap above, as long as the displacement is $-bold(c)$. The angles can then be used as is. NEC-2 applies the rotations of a `GM` card in the order $x$, $y$, $z$, so with ROX $= zeta$, ROY $= gamma$ and ROZ $= 0$ the card performs exactly $bold(Q)_"TX" = bold(R)_y (gamma) bold(R)_x (zeta)$ of @eq:tx-q-euler.


==== Why $T = 1$ suffices to verify the geometry
The flux of @eq:tx-flux, $Phi = -(mu_0 a R i)/2 integral_0^infinity T(lambda) G(lambda) d lambda$, separates the problem into two independent factors. The shield enters only through $T(lambda)$, which depends on $lambda$, $sigma$, $mu_r$ and $t$ alone. It is independent of the direction of $bold(lambda)$, and thus of the positions and orientations of both loops. The pose of both loops enters only through $G(lambda)$, which does not know whether a shield is present. Without a shield $T = 1$ and the same $G$ is integrated with unit weight, so the unshielded flux is exactly the free-space coupling of the two loops in that pose.

NEC therefore tests the part of the model that is new, every pose-dependent step from @sec:generalisation and @sec:tx-rotation (the rotations, displacements and the spectrum of the tilted TX loop), in the one case where it is a valid reference. The shield is no longer needed in the reference. What is left to check is $T(lambda)$, which is Moser's coefficient @eq:gen-a3 and is already established for the coaxial case. Since it does not depend on the pose, an error-free $G$ together with this $T$ gives the correct shielded flux for every pose. The combination of both is checked by the full-wave simulation in @sec:ver-empro. The NEC verification of the unshielded cases is thus not a restricted test: it covers all geometric degrees of freedom of the model.




==== Reading the output
A MATLAB script reads two important blocks from the output file. Firstly, the feed current of the TX loop under `ANTENNA INPUT PARAMETERS`. All fields are divided by said current to normalise them to 1 A. Secondly, the near-field table under `NEAR MAGNETIC FIELDS`, with the magnitude and phase of $H_x$, $H_y$ and $H_z$ per grid point. Using these values $|bold(H)|$ is computed. Every point is mapped to the frame of the model and compared as described below.

==== Comparison of the model with NEC-2
Both solvers are evaluated in the same points. NEC-2 computes the field on the `NH` grid of the RX plane. For every grid point, MATLAB computes the field of the TX loop with the Biot--Savart law, discretised in 250 elements, in the corresponding point of the model frame. Both fields are expressed per ampere of TX current and compared by their magnitude $|bold(H)|$. The deviation is evaluated per grid point as
$ Delta H = H_"model" - H_"NEC", quad epsilon = (|Delta H|) / H_"NEC". $
The maximum and mean of $epsilon$ over the grid are reported, together with the range of $Delta H$ to show where the deviation is located. This procedure is used unchanged for every geometric transformation in the remainder of this chapter, only the pose differs.

The model is a quasi-static one without RX conductor, so the deviation that remains consists of the effects of @sec:ver-deviations. A transformation is considered verified when the deviation is at the level of these effects and shows no structure that follows from the pose.

=== EMPro <sec:ver-empro>
// TODO
// - FEM solver: Maxwell in de ruimte, reductie naar vector-Helmholtz
//   curl(1/mu_r curl E) - k_0^2 eps_r E = -j omega mu_0 J_src
// - randvoorwaarde rekendomein (straling)
// - opbouw geometrie: variabelen & materiaalparameters
// - dun schild: skin depth ~0.24 mm vs t = 0.2 mm -> mesh door de dikte of thin-layer/impedantie-rvw

=== Sources of deviation <sec:ver-deviations>
The most important difference is the RX loop itself. In the model the RX loop is defined to be an integration path, by assumption 2 of @sec:gen-geometry it is an open circuit. The computed flux follows only from the produced field and the shield. Full-wave solvers  model the RX loop as a conductor. The field induces a current in it, whoch will produce its own field. This field then adds to the flux through the RX loop. Furthermore, it couples back very weakly to the shield and TX loop and induces additional eddy currents in the shield. The analytical model does not include any of these contributions. In addition, the solvers retain a propagating EM wave, which the quasi-static model neglects. 
Lastly, all conductors are represented by a finite number of segments or mesh elements rather than as ideal circles.

// TODO: grootte per effect (NEC, open geval)
//   - NEC bouwt een veelhoek (36 segmenten, ~0.5 % minder oppervlak)
//   - NEC: golf (kr ~ 0.06, ~0.2 %), MATLAB: Biot-Savart
//   - niet-uniforme stroom vanaf voedingspunt (+0.49 % aan overkant)
//   - na correctie: 0.13 %

== Verification of lateral displacement <sec:ver-lat>

=== Unshielded case
The first test isolates the lateral offset terms of @eq:gen-flux. Both loops are parallel, $zeta = gamma = psi = theta = 0 $, with the RX loop centered at $bold(c) = (x_0, 0, d)$ with $x_0 = 0.10$ m and $d = 0.30$ m. In NEC-2 the RX loop stays at $(0, 0, d)$ and the TX loop is displaced to $(-x_0, 0, 0)$. This way the `NH` grid remains centred on the RX loop. Each NEC point $bold(p)'$ then corresponds to the model point $bold(p) = bold(p)' + (x_0, 0, 0)$.

#figure(
  image("../images/nec-matlab-open-lat-geo.png", width: 60%),
  caption: [NEC-2 geometry of the lateral displacement, (a) RX loop as a conductor, (b) RX loop omitted (dashed, only the integration path).],
) <fig:ver-lat-geo>

#figure(
  image("../images/nec-matlab-open-lat-fields.png", width: 70%),
  caption: [Total field in the RX plane for the lateral displacement, left: RX loop as a conductor, right: RX loop omitted. (c, d) model, (e, f) NEC-2, (g, h) difference model $-$ NEC-2.],
) <fig:ver-lat>


The configuration is solved twice, once with the RX loop as a conductor and once where the RX loop is omitted. When the RX loop is present, the induced current in the loop significantly lowers and amplifies the field-stregth within the loop and just outside of it respectively, with the maximum deviation reaching 73 %. This is the effect excluded by assumption 2 of @sec:gen-geometry, and it is far larger than any error the verification has to detect. This is why all further NEC results are computed without the RX loop present.

In that case the model and NEC agree within 0.26 %, with a mean deviation of 0.13 %.

#figure(
  table(
    columns: 2,
    align: (left, right),
    table.header([*Quantity*], [*Value*]),
    [Maximum relative deviation $|Delta H| \/ H_"NEC"$], [0.26 %],
    [Mean relative deviation $|Delta H| \/ H_"NEC"$], [0.13 %],
    [Range of $Delta H = H_"model" - H_"NEC"$], [$-0.81$ to $0.13$ (mA/m)/A],
    [Mean $H_"NEC" \/ H_"model"$ inside the RX loop], [1.0015],
  ),
  caption: [Deviation between the model and NEC-2 for the lateral displacement with the RX loop omitted, over the $200 times 200$ grid of @fig:ver-lat.],
) <tab:ver-lat>


=== Shielded case
// TODO:
// - EMPro: laat afstand displacement stijgen van 0 tot 2R
// - matlab dat het zelfde doet
i
== Verification of the RX rotation <sec:ver-rx>

=== Unshielded case <sec:ver-rx-open>
This test isolates the rotation of the RX loop of @sec:generalisation. The RX loop is tilted about its centre $bold(c) = (0, 0, d)$, with $d = 0.30$ m, by $psi = -15 degree$, which NEC-2 reproduces with $zeta = 15 degree$. The comparison follows @sec:ver-nec, with the RX loop omitted as in @sec:ver-lat. @fig:ver-rx-open shows the geometry and the result.

#figure(
  image("../images/nec-matlab-open-rx.png", width: 100%),
  caption: [Total magnetic field in the RX plane (RX frame, $psi = -15 degree$) per ampere TX current: (a) NEC-2 geometry, (b) model (Biot--Savart), (c) NEC-2 at 10 MHz, (d) model $-$ NEC-2.],
) <fig:ver-rx-open>

The model and NEC-2 agree within 0.31 %, with a mean deviation of 0.17 %. This is of the same order as for the parallel loops of @sec:ver-lat and is explained by the discretisation and the finite wavelength discussed in @sec:ver-deviations. The rotation therefore adds no error of its own. An incorrectly applied rotation, for example a sign error in $psi$ or a rotation about the wrong point, would mirror or shift the field pattern in the RX plane and change the field by far more than 0.31 %.

This agreement could still be a consequence of the small tilt, since a wrong rotation then hardly changes the field. The test is therefore repeated for $psi = -40 degree$ ($zeta = 40 degree$ in NEC-2), shown in @fig:ver-rx-open-40. The model and NEC-2 then agree within 0.47 %, with a mean deviation of 0.23 %. The deviation is slightly larger, which is expected because the grid then lies partly closer to the TX loop, where the field gradient and thus the effect of the discretisation is larger. It remains of the same order, so the rotation of the RX loop is implemented correctly over a large range of angles.

#figure(
  image("../images/nec-matlab-open-40.png", width: 100%),
  caption: [Total magnetic field in the RX plane (RX frame, $psi = 40 degree$) per ampere TX current: (a) NEC-2 at 10 MHz, (b) model (Biot--Savart), (c) model $-$ NEC-2.],
) <fig:ver-rx-open-40>

=== Shielded case <sec:ver-rx-shielded>
// TODO: nog doen in EMPro
// - geometrie: 4 afstanden, hoek sweepen
// - resultaat: aanpassing voor Moser 2
// - SE: open flux uit EMPro of uit analytisch model?

== Verification of the TX loop rotation
=== Unshielded case
Without a shield this case needs no separate verification. Free space is invariant under rigid motion, so the flux depends only on the relative position and orientation of both loops. Rotating the complete configuration about $O$ until the TX loop is parallel to the $x y$-plane again leaves this relative pose, and thus the flux, unchanged. Only the RX loop ends up at a different centre and with a different orientation.

// $ Phi(bold(Q)_"TX", bold(c), bold(Q)) = Phi(bold(I), bold(Q)_"TX"^T bold(c), bold(Q)_"TX"^T bold(Q)). $

A rotated TX loop is therefore equivalent to a displaced and rotated RX loop in front of a parallel TX loop. Since this configuration is already verified in @sec:ver-lat and @sec:ver-rx-open, and since @sec:ver-rx-open already simulates a tilted TX loop in NEC-2 no further verification into this transform is needed.

With a shield this argument fails. Rotating the complete configuration also rotates the shield, which is only invariant under rotations about $hat(bold(z))$ and translations parallel to it (@sec:tx-invariance). The shielded case therefore does need its own verification.

=== Shielded case
// TODO:
// - empro script
// - matlab script

== Verification of a fully generalised configuration
=== Unshielded case
// TODO:
// - matlab
// - nec

=== Shielded case
// TODO:
// - matlab
// - empro
// -- welke variabelen? hoe testen?

