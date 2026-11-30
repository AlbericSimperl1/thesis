= Introduction and background


== Electromagnetic compatibility
The International Electrotechnical Commission defines electromagnetic compatibility (EMC) as "the ability of an equipment or system to function satisfactorily in its electromagnetic environment without introducing intolerable electromagnetic disturbances to anything in that environment" @iev161. EMC therefore has two sides. Emission is the disturbance a device generates, which must stay below the level at which it hinders other equipment. Immunity is the ability of a device to keep operating as intended when it is exposed to the disturbances present in its environment. An electromagnetically compatible system disturbs neither other systems nor itself, and is not disturbed by them.

When EMC is not achieved, electromagnetic interference (EMI) occurs: energy produced by a source couples into a susceptible device, the victim, and degrades its behaviour. Every EMI problem consists of the same three elements, a source, a coupling path and a victim @ott2011. The coupling path can be conducted, capacitive, inductive or radiated. Typical sources are power-electronic converters, cables and busbars carrying large time-varying currents, electric machines and transformers, while typical victims are sensors, analogue and digital circuits and control electronics. In electric vehicles both are integrated in a compact architecture, so the distance between them is short and the coupling takes place in the near field @koraqi2026.

Besides being a functional requirement, EMC is also a legal one. In the European Union a product must satisfy the essential requirements of the EMC Directive 2014/30/EU before it can receive the CE marking @emcdirective, and compliance is demonstrated through harmonised standards that define emission and immunity limits and the corresponding test methods. When a problem is found, it can be mitigated at each of the three elements: the disturbance can be reduced at the source, the victim can be made less susceptible, or the coupling path can be weakened. Common techniques are filtering, grounding, layout optimisation, cable management and shielding @ott2011. These measures are cheapest early in the design, while the options decrease and the cost of a fix increases as a product moves towards testing and production.

== Shielding as a means of improving EMC
Shielding is one of the main techniques to mitigate EMI, and it acts on the coupling path. An electromagnetic shield is placed between source and victim to reduce the electromagnetic field intensity within a prescribed region @celozziBOEK. It can be applied at every level of a system, from cable and component shields over shields on a printed circuit board to complete metallic enclosures. A shield's effectiveness is denoted by its shielding effectiveness (SE), defined as the ratio of the field at a point of observation without and with the shield in place,

$ "SE" = 20 log_10 lr(|frac(bold(F)_("open"), bold(F)_("closed"))|)," [dB]", $ <eq:se-def>

where $bold(F)$ stands for either the electric or the magnetic field. For the magnetic problem considered in this work this becomes

$ "SE"_H = 20 log_10 lr(|frac(H_("open"), H_("closed"))|)," [dB]". $ <eq:se-h>

Depending on the material used, a shield can reflect, absorb or redirect the incident field. Shielding is used whenever a field source and a sensitive region must be isolated from each other.
In military settings it can be used to guarantee communication security, protecting sensitive information transmitted using electromagnetic waves.
Medical use cases are found in the isolation of MRI and ECG/EEG units, which need to be strictly enclosed.
Furthermore, active implanted medical devices like pacemakers and cardioverters require an enclosure which protects these sensitive detection circuits.
Although shielding is used in virtually any field, and whether it serves immunity, emission control, privacy or even human safety, it always comes down to weakening the coupling path between a source and a victim, and thus to ensuring EMC.

== Low-frequency magnetic shielding <sec:lf-shielding>
Not every field is equally easy to shield. At high frequencies, or far away from the source, the incident field behaves as a plane wave, in this case a thin metal sheet already provides a large attenuation @ott2011. At low frequencies the situation is different. Sources such as transformers, motors and power cables produce a magnetic field that changes slowly in time, and the objects that need protection are usually located close to them. The shield is then placed in the near field of the source @koraqi2026.

In the near field of a current loop, the magnetic field dominates over the electric field. Such a source is called a low-impedance source. It is precisely this type of field that is hardest to stop, a metal sheet reflects almost nothing of it, and at low frequencies the sheet is often thinner than the depth the field reaches. A shield that blocks an electric field almost completely can let a large part of a low-frequency magnetic field pass. For this reason the low-frequency, low-impedance case is regarded as the worst case @moser1988 @koraqi2026. Which is why it is the case that measurement standards use to qualify shielded rooms and enclosures. The remainder of this chapter makes these statements quantitative, starting from the physics of the near field and ending with the way the SE is measured.

== The quasi-static near-field regime <sec:quasi-static>
The boundary between the near- and far-field region of a small radiator lies at

$ r = lambda / (2 pi) = 1 / k, quad k = omega sqrt(mu_0 epsilon_0), $ <eq:nf-boundary>

so that the near-field condition reads $k r << 1$ @ott2011. For frequencies from a few hundred hertz up to several tens of kilohertz this boundary lies between hundreds of kilometres and a few kilometres, so any laboratory set-up or practical enclosure operates deep inside the near field. Delay across the configuration is negligible, as the attenuation $e^(-j k r) approx 1$, and the field at the shield is set by the instantaneous source current and by the geometry, not by the wavelength.

Inside a shield of conductivity $sigma$ the ratio of displacement to conduction current is $omega epsilon \/ sigma$, which for aluminium at $10$ kHz is of the order of $10^(-18)$. Dropping the displacement term turns the Helmholtz equation into a diffusion equation,

$ nabla^2 bold(H) = j omega mu sigma bold(H), quad gamma = sqrt(j omega mu sigma) = (1 + j) / delta, quad delta = sqrt(2 / (omega mu sigma)), $ <eq:diffusion>

with $delta$ the skin depth @celozziBOEK. The same quasi-static approximation underlies the exact loop solutions of @sec:literature @araneo2002. The field inside the shield does not propagate but diffuses the courant length scale will be $delta$ rather than $lambda$.

The wave impedance of the source decides which kind of shielding is required. For a small loop and a short electric dipole the near-field wave impedances behave as

$ Z_w^("loop") approx eta_0 (k r), quad Z_w^("dipole") approx eta_0 / (k r), quad eta_0 approx 377 Omega. $ <eq:zw>

Since $k r << 1$, a loop presents a low-impedance field and a dipole a high-impedance field, whereas both tend to $eta_0$ in the far field @ott2011 @koraqi2026.

== Electric versus magnetic shields <sec:e-vs-m>
For electric shielding the situation is comparatively trivial. The intrinsic impedance of a good conductor,

$ Z_s = sqrt((j omega mu) / sigma) = (1 + j) / (sigma delta), $ <eq:zs>

is of the order of micro-ohms at low frequency. Against the high-impedance field of @eq:zw this is an extreme mismatch, so an incident electric field is almost entirely reflected at the surface @schelkunoff1943 @ott2011. This happens through charge redistribution in the conductor rather than diffusion through it.

The same mismatch is nearly absent for a low-impedance magnetic source, and reflection is weak @koraqi2026. The shield must then act either by dissipating the field in induced currents or by offering the flux a low-reluctance path. These two mechanisms correspond to the two material classes discussed in @sec:mechanisms.

== Magnetic shielding mechanisms <sec:mechanisms>
Two mechanisms are available to shield a low-impedance magnetic field: eddy currents in a conductive shield and flux shunting through a permeable one @celozziBOEK @koraqi2026.

=== Eddy-current shields <sec:eddy>
Electrically conductive shields, also called eddy-current shields, rely on currents induced by the incident time-varying magnetic field. This follows directly from Faraday's law,

$ nabla times bold(E) = - frac(partial bold(B), partial t), $ <eq:faraday>

which states that a time-varying magnetic field induces an electric field. This field drives the free charges within the conductor, producing an induced current.
When a magnetic field line falls onto a screen, the induced eddy currents form a closed loop around that field line, with a direction such that the induced field opposes the incident one, in accordance with Lenz's law. The shielded field is therefore the superposition of the incident field and the reaction field of the induced current distribution.

#figure(
  image("../images/schildE.svg", width: 56%),
  caption: [Eddy-current shielding principle.],
)

=== Flux-shunting shields
Magnetically conductive shields, known as flux-shunting shields, are characterized by a high relative permeability $mu_r$ to divert the flux into the shielding material. For an infinite planar screen this is most rigorously obtained from the jump conditions rather than from a lumped argument. Continuity of the normal flux density and of the tangential magnetic field,

$ B_(1 n) = B_(2 n), quad H_(1 t) = H_(2 t), $ <eq:bc>

combined with $bold(B) = mu bold(H)$ in both media, gives the refraction law for the angles $theta_1$ and $theta_2$ measured from the interface normal,

$ frac(tan theta_2, tan theta_1) = frac(mu_2, mu_1) = mu_r. $ <eq:refraction>

For $mu_r >> 1$, a field incident is refracted to $theta_2 -> 90 degree$, meaning that the field inside the shield runs almost parallel to the sheet. Meaning the flux is drawn along the screen and guided away from the shielded region, which is what is observed macroscopically as a deflection of the field lines into the shield material.

#figure(
  image("../images/jump-conditions.svg", width: 63%),
  caption: [Refraction of a field line at an infinite screen with $mu_r >> 1$. The normal component of $bold(B)$ is continuous, the tangential component grows by a factor $mu_r$.],
) <fig:jump-conditions>

#figure(
  image("../images/schildM.svg", width: 60%),
  caption: [Flux-shunting shielding principle.],
)

For closed or finite geometries the same behaviour is often described by the lumped magnetic-circuit analogue. A path of length $l$ and cross-section $A$ has reluctance $cal(R) = l \/ (mu_0 mu_r A)$, and Hopkinson's law,

$ Theta = Phi cal(R), $ <eq:hopkinson>

relates $Theta$ to the flux $Phi$, analogous to Ohm's law @celozziBOEK. Like the current over parallel resistors, the flux divides over parallel paths in inverse proportion to their reluctance, so that for $cal(R)_"shield" << cal(R)_"air"$ almost all flux follows the shield. Important is that this description assumes a well-defined flux path, which does not exist within an infinite planar screen. The reluctance has neither a unique $l$ nor a unique $A$ in that geometry. The magnetic-circuit picture is retained here as physical intuition only, while @eq:refraction is the formulation used in the analysis.


=== Combined mechanisms and limits of the linear description
In practice the two mechanisms are not exclusive. A ferromagnetic shield of finite conductivity, such as steel, supports eddy currents and flux shunting simultaneously. At low frequency flux shunting dominates; as frequency rises the eddy-current contribution grows and takes over, so that a complete description must retain both effects through general $mu$ and $sigma$.

All of the above assumes a linear, homogeneous and isotropic medium. For ferromagnetic shields this holds only over a limited range: $mu_r$ collapses towards unity near saturation, rolls off above a material-dependent frequency, and hysteresis adds a loss not captured by a real-valued $mu_r$. The effective permeability of many practical materials already decreases in the kilohertz range @koraqi2026. Closed-form results, including those used in this work, are therefore valid for small-signal excitation and below the permeability roll-off.



== Characteristic length and time scales
The skin depth alone is not sufficient to predict the behaviour of a shield. For a screen with thickness $t$ the governing dimensionless parameter is the ratio $t \/ delta$, which separates two distinct regimes.

For $t >> delta$ the field is attenuated exponentially inside of the material and absorption dominates. For $t << delta$ the field is essentially uniform across the thickness, absorption vanishes, and the shielding is produced entirely by the field of the induced current. This thin-shield regime is the one in which thin metal sheets at low frequency operate, and it is the regime addressed by the classical eddy-current analyses discussed in @sec:literature @levy1936 @moser1.

In the thin-shield regime the shield has a characteristic diffusion time, which for a screen of thickness $t$ at a distance $d$ from the source scales as

$ tau tilde mu sigma t d, $ <eq:tau>

with the associated corner frequency $f_c tilde 1 \/ (2 pi tau)$. Below $f_c$ the induced currents are too weak to have any significant reaction and the SE tends to $0$ dB. Above this frequency the SE rises at approximately $20$ dB per decade, as follows from the thin-shield result of Levy @levy1936 in the form given by Moser @moser1. Equivalently, the behaviour is governed by the dimensionless shielding parameter $omega mu sigma t d$, which plays the role of a magnetic Reynolds number for the configuration. The proportionality in @eq:tau is a scaling relation, the exact scalar depends on the geometry and follows from the closed-form solutions of @sec:literature.

Two consequences are worth noting. Firstly, $f_c$ depends on the geometry through $d$, so the SE of a planar screen is not just a material property. Secondly, since $f_c$ scales inversely with $mu sigma t$, high-permeability and high-conductivity shields reach a useful range at lower frequencies, which is precisely why material choice is frequency-dependent.

== The plane-wave spectrum of a loop source <sec:spectrum>
The difference between near-field and far-field shielding lies in the spatial spectrum of the emitted field. As stated in @sec:lf-shielding, far from the source the incident field behaves as a plane wave. This wave contains a single transverse wavenumber, whereas the near field of a finite loop contains a continuum of them.

Expanding the field of a circular loop of radius $a$ in cylindrical coordinates yields a Sommerfeld-integral over the transverse wavenumber $lambda$, in which each spectral component carries a Bessel factor $J_1 (lambda a)$ set by the loop geometry @moser1 @moser1988 @araneo2002 and decays away from the source plane as $e^(lambda |z|)$. In the quasi-static regime $lambda >> k$ for all components that carry some energy, so basically the full spectrum is volatile. The dominant $lambda$ are determined by the geometry, $lambda tilde 1 \/ a$ and $lambda tilde 1 \/ d$, and not by the frequency.

Each spectral component sees the shield at its own angle, therefore it transmits with its own transmission coefficient $T(lambda)$. The total shielded field is the superposition

$
  bold(H)_"closed" (bold(r)) = integral_0^infinity T(lambda) thin tilde(bold(H))(lambda) thin e^(lambda |z|) thin d lambda,
$ <eq:spectrum>

so that the SE is an integral quantity weighted by the geometry of the source. Three conclusions follow directly, and they shape the remainder of this work. The SE of a planar screen necessarily depends on the loop radius $a$ and on the spacings, since these set the spectral content. The Bessel-function integrands appearing in all of the closed-form solutions reviewed in @sec:literature are the direct expression of this decomposition. And a model built on a single normally incident plane wave cannot be expected to reproduce the result, since it replaces a continuum of evanescent components by one propagating one.

== Measurement of the shielding effectiveness <sec:measurement>
The measurement standards that qualify shielded rooms and enclosures for this worst case prescribe two loop antennas, a transmitting (TX) and a receiving (RX) loop, placed on either side of the shield. NSA 65-6 @nsa656 places both loops on a common axis perpendicular to the shield (the coaxial configuration), while MIL-STD-285 @milstd285 and its successor IEEE Std 299 @ieee299 place them in a plane perpendicular to the shield (the coplanar configuration). The SE is obtained as the drop in the voltage induced in the RX loop when the shield is introduced. Because the RX loop has a finite size, this measured value is an average of the field over the loop area rather than the local field ratio of @eq:se-h. The SE that is measured and the SE that is defined are thus not the same quantity, and the difference depends on the dimensions of both loops and on their distance to the shield.

== Problem statement and objective
Predicting the SE of a planar screen in this configuration is not straightforward. The field of a loop close to a shield is not uniform, so the shield is not illuminated by a single wave but by a distribution that depends on the loop radius and on the setup geometry. The exact solutions that exist take the form of integrals over Bessel functions, which give little direct insight in how each parameter influences the result, and the published results do not fully agree on how the SE depends on the distance between the loops.

This thesis develops and evaluates an analytical formulation for the magnetic SE of an infinite planar screen under near-field conditions, excited by finite loop antennas, within the quasi-static regime. The infinite planar screen is the reference geometry of both the literature and the standards, as it isolates the shielding mechanism from the effect of seams, apertures and edges. In practice, the material for a shielding enclosure is also first selected on the basis of the SE of planar samples, before the effect of apertures and seams is considered @koraqi2026. The aim is a model in which the influence of the shield thickness, conductivity and permeability, the loop radius and the spacing can be read directly, validated against the exact solutions in the literature.

@sec:literature reviews the existing analytical formulations together with the expression for the SE that each provides, and identifies the open points that this work addresses. @sec:generalisation extends the coaxial solution to a receiving loop with arbitrary position and orientation, and @sec:tx-rotation does the same for a rotated transmitting loop.
