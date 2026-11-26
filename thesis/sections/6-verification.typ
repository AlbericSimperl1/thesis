= Verification against full-wave simulations <sec:verification>
// TODO: waarom is dit nodig?
// - analytisch model vergeleken met onafhankelijke full-wave solvers, geen metingen
//   -> "verification", niet "validation"
i
== Implementation of the analytical model <sec:ver-matlab>
// TODO: vertaling wiskunde -> MATLAB (geen code, enkel keuzes die de uitkomst bepalen)
// - transformaties: p_glob = c + R (p_NEC - c), R = R_y R_x, tekenconventie hoeken
// - |H| is rotatie-invariant -> vergelijken in elk frame mag
// - numeriek werk: Biot-Savart (quasi-statisch), 250 segmenten
// - normalisatie: I = 1 A
// - code -> bijlage / repository
i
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
