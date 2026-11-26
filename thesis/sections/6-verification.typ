= Verification against full-wave simulations <sec:verification>

By checking @sec:gen-special and @sec:tx-special there is an indication that the flux expressions of @sec:generalisation and @sec:tx-rotation reduce to the results found in the literature. This indication does not show that all intermediate expressions are correct. Every case fixes the pose to a special case, coaxial, parallel or coplanar, most of the terms that the generalisation adds vanish in these ideal cases.The offset terms derived in @eq:gen-flux and the angle between both loops all fall to 0. If one of these terms had an error, for example a wrong sign in the rotation matrix, the wrong order of rotations or a mix-up of the local and the global frame, all of these points would still pass unnoticed. For a generalized pose the literature offers no reference, so its correctness has to be established compared to independent, trusted software.

Even more, these expressions are evaluated numerically. The flux is a double integral, it integrates over both the RX loop and the spectral variable. The integrand itself oscillates and decays exponentially. To translate the mathematics into a program, a lot of freedom occurs, such as the coordinate transformations' instance, the numerical basis of the loop and field and the limits of the spectral integral. None of these choices are visible in the analytical derivation.

The reference is provided by two full-wave solvers, NEC and EMPro, both of which solve Maxwell's equations directly. They don't share the formulation or the analytical model, so the agreements found cannot be a result of a common error. 
A perfect agreement can not be expected, since the solvers do not make all the assumptions described in @sec:gen-geometry and @sec:tx-geometry of the model. The most important difference is the RX loop itself. In the model the RX loop is only an integration path: by assumption 2 of @sec:gen-geometry it is an open circuit, and the computed flux follows only from the field of the TX loop and the shield. In a full-wave solver this RX loop is a conductor. The field of the TX loop will induce a current in it, the RX loop will produce its own field. This field adds to the flux through the RX loop, it couples weakly to the TX loop and induces additional eddy currents in the shield. None of these contributions are included in the analytical models. In addition, the solvers retains an EM wave propagating which the quasi-static model neglects. Lastly they represent the loops by a finite number of segments or mesh elements rather than as ideal circles.

The error between the model and solver follows from two seperate differences in approach. Firstly, the model may have some errors of its own, which this chapter is meant to detect. Secondly, the model omits some physical effects. To keep these differences seperated, the geometry is configured to keep the omitted effects relatively small.

== Implementation of the analytical model <sec:ver-matlab>
The analytical model is implemented in MATLAB. Only the choices that affect the result are described here.

The geometric transformations are verified first without a shield, so $forall lambda : T(lambda) = 1$, and the field of the TX loop is the free-space field of a circular loop. It is computed with the quasi-static Biot--Savart law, with the loop divided into 250 straight segments.

All results are normalised to a TX current of $1$ A. For NEC, the field is divided by the current that NEC computes at the feed point of the TX loop.
== Reference solvers <sec:ver-solvers>
i
=== NEC <sec:ver-nec>
// TODO
// - MoM solver: thin-wire EFIE (MFIE enkel voor patches, niet gebruikt); ref. NEC-2 handleiding
// - opbouw geometrie: script voor relatieve rotatie RX (system swap: TX gekanteld i.p.v. RX)
// - waarom hier niet shielded: geen homogeen geleidend schild, enkel draden / gaas
i
=== EMPro <sec:ver-empro>
// TODO
// - FEM solver: Maxwell in de ruimte, reductie naar vector-Helmholtz
//   curl(1/mu_r curl E) - k_0^2 eps_r E = -j omega mu_0 J_src
// - randvoorwaarde rekendomein (straling)
// - opbouw geometrie: variabelen & materiaalparameters
// - dun schild: skin depth ~0.24 mm vs t = 0.2 mm -> mesh door de dikte of thin-layer/impedantie-rvw
i
== Verification of the RX rotation <sec:ver-rx>
i
=== Unshielded case <sec:ver-rx-open>
// TODO
// - waarom unshielded: schild zit enkel in T; T = 1 test de transformaties zuiver
// - geometrie: een hoek (phi = 15 deg), 10 MHz, grid 201x201 op z = 0.30 m, r_RX = 0.5 mm
// - aannames
// - beperkingen: r_RX -> 0, anders impact geinduceerde stroom in RX
// - resultaat: max 0.31 %, gemiddeld 0.17 %
// - waarom verschil (elk met grootte):
//   - NEC bouwt een veelhoek (36 segmenten, ~0.5 % minder oppervlak)
//   - NEC: golf (kr ~ 0.06, ~0.2 %), MATLAB: Biot-Savart
//   - niet-uniforme stroom vanaf voedingspunt (+0.49 % aan overkant)
//   - na correctie: 0.13 %
// - open geval: gekantelde TX in NEC = gekantelde RX in MATLAB
i
#figure(
  image("../images/nec-matlab-open.png", width: 100%),
  caption: [Total magnetic field in the RX plane (RX frame, $phi = 15 degree$) per ampere TX current: (a) NEC-2 at 10 MHz, (b) quasi-static Biot--Savart, (c) difference (b) $-$ (a).],
) <fig:ver-rx-open>
i
=== Shielded case <sec:ver-rx-shielded>
// TODO: nog doen in EMPro
// - geometrie: 4 afstanden, hoek sweepen
// - resultaat: aanpassing voor Moser 2
// - SE: open flux uit EMPro of uit analytisch model?
i
