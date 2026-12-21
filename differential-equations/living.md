[Differential equations in use](README.md) · [Mathematical operations](README.md#start-with-a-mathematical-operation) · [Editions](README.md#find-a-textbook)

# Which length or time belongs in the equation?

Look for the time interval in the trace or the dimension in the photograph that the equation actually uses. The relevant period can run over several breaths. The relevant diameter can belong to an embryo.

* [The blowflies keep time](#the-blowflies-keep-time)
* [The slow wave in a breathing trace](#the-slow-wave-in-a-breathing-trace)
* [Two currents in one squid axon](#two-currents-in-one-squid-axon)
* [Straightening a potassium trace](#straightening-a-potassium-trace)
* [A resting voltage that changes stability twice](#a-resting-voltage-that-changes-stability-twice)
* [Grey squirrels crossing East Anglia](#grey-squirrels-crossing-east-anglia)
* [The genet has a spotted body and a ringed tail](#the-genet-has-a-spotted-body-and-a-ringed-tail)

## The blowflies keep time

**Can more food fix a model that gets the period wrong?**

Nicholson's Australian sheep blowflies showed a basic cycle of about 35–40 days. The delay model is N′(t) = rN(t)[1 − N(t − T)/K], where T represents a maturation delay and K depends on the food supply. Replace N by K times a fraction. K vanishes from the equation for that fraction.

Murray reports that doubling K left the timing essentially unchanged. At rT = 2.1 the model period is about 4.54T, so a 40-day cycle points to T ≈ 8.8 days. The independent estimate was closer to 11. Refitting K cannot resolve this discrepancy at fixed r and T with comparable scaled histories. It can make the peaks look the right height.

*Non-dimensionalisation of a delay equation* · [Murray I, §1.3, eq. 1.12 and Fig. 1.12](https://doi.org/10.1007/b98868)

> Food is represented by capacity alone in this comparison.

## The slow wave in a breathing trace

**Which period should be compared with the circulation delay?**

In Murray's Cheyne–Stokes spirogram the height of successive breaths waxes and wanes. The delay equation concerns this slow envelope. Timing adjacent breaths would test the wrong claim.

For a linearised CO₂ disturbance u, write u′ = −Au(t) − Bu(t − T), with positive A and B. At a purely oscillatory root the real and imaginary parts require cos(ωT) = −A/B and ω = B sin(ωT). If B ≤ A no positive frequency works. At the first crossing when B > A, π/2 < ωT < π.

So the envelope period at that crossing lies **between twice and four times the delay**. Changing feedback gain can shift it within that interval. A period outside it rules out this particular onset calculation, even if delayed feedback is involved.

*First imaginary root of a delayed feedback law* · [Murray I, §1.5, Fig. 1.13, eqs. 1.28–1.37](https://doi.org/10.1007/b98868)

> A local prediction for onset in the model, with no diagnostic interpretation.

## Two currents in one squid axon

**When do two total-current traces fail to separate the ions?**

A voltage clamp reports a total. In the two-current calculation let the sodium and potassium contributions at one instant be N and K after accounting for other currents. Two records have values N + K and cN + K. Their difference isolates (1 − c)N.

The determinant is 1 − c. If c = 1, a second perfect trace has added no information. If c = 0.98, an error in the difference is magnified fiftyfold in the inferred N. The second obstacle comes after separation. At the reversal potential the voltage factor V − Vᵢ vanishes, so a zero current there gives no conductance estimate by division.

*Rank and conditioning* · [Keener & Sneyd, §4.1, pp. 122–123, eqs. 4.7–4.9](https://doi.org/10.1007/b98841)

> The comparison assumes a known change in one current with the other unchanged.

## Straightening a potassium trace

**Which transformation of a curved conductance trace should look exponential?**

Voltage has settled, but the inferred potassium conductance still rises in an S-shape. The Hodgkin–Huxley description takes g = G n⁴ and τn′ = n∞ − n. During one fixed voltage step the rates, τ and G are constant.

Take the fourth root before subtracting the final value. Away from zero difference, $\log|g(t)^{1/4}-g_\infty^{1/4}|$ should be a straight line of slope −1/τ. Taking the fourth root **after** subtracting would test a different assertion. A bent line can expose a bad endpoint estimate or the inadequacy of a single relaxation time.

*Linearising a measured output* · [Keener & Sneyd, §4.1, Fig. 4.3 and eqs. 4.9–4.12](https://doi.org/10.1007/b98841)

> A successful exponent fit by itself cannot count physical gates.

## A resting voltage that changes stability twice

**If there is only one resting voltage, must a small disturbance die away?**

For x′ = y + x − x³/3 + I and y′ = −x + a − by, take 0 < b < 1 as in the exercise. Steady input satisfies I = x³/3 + (1/b − 1)x − a/b. This curve rises strictly. There is exactly one equilibrium at every input.

Now perturb that equilibrium. The determinant 1 − b + bx² stays positive while the trace 1 − b − x² changes sign twice as the input increases. Small disturbances decay on the outer ranges and grow on the middle one. A graph showing only the number of resting states would stay flat through both transitions.

*Trace and determinant along a branch* · [Hirsch, Smale & Devaney, §12.5, pp. 272–273, FitzHugh–Nagumo exploration](https://www.sciencedirect.com/science/book/9780123820105)

> The two variables represent excitation and recovery in a reduced model.

## Grey squirrels crossing East Anglia

**What can two dated range maps tell us about dispersal?**

The 1965–1981 maps give a mean advance of about 7.7 km per year. In the minimum-speed Fisher model, speed = 2√(rD). Taken alone, that number fixes the product rD at about 14.8 km²/year².

Imagine growth twice as fast and diffusion half as large. The edge still advances at 7.7 km/year. But the length scale √(D/r) halves. A density transect across the edge could distinguish those populations even if their range maps coincide. Competition with red squirrels, landscape barriers and a curving front complicate that inference.

*Travelling waves and parameter identifiability* · [Murray II, §1.3, Table 1.1 and Fig. 1.5](https://doi.org/10.1007/b98869)

> Assumes a minimal Fisher wave with comparable density thresholds.

## The genet has a spotted body and a ringed tail

**Why do spots give way to rings on a narrow tail?**

Murray juxtaposes the spotted body and ringed tail of a genet with a leopard whose spots reach nearly to the tip. The genet's fluffy adult tail is misleading. The diameter that matters in this hypothesis is the one **when pattern forms**.

Unroll a locally cylindrical piece of embryonic skin. The edges must match. With radius R, an angular pattern must fit an integer number m of cycles around the circumference. A mode with axial wavenumber k has squared wavenumber k² + m²/R².

Suppose growing modes occupy a finite band with upper squared limit B. If 1/R² > B, every m ≠ 0 is excluded. What can remain is a pattern varying along the tail and constant around it, hence rings, provided an axial mode fits. A tapered tail can cross that threshold at a different point along its length.

*Discrete transverse modes and wavelength selection* · [Murray II, §3.1, eq. 3.6 and Fig. 3.2, pp. 147–149](https://doi.org/10.1007/b98869)

> The geometry restricts a proposed mechanism and cannot establish its biological cause.

[All 51 cases](README.md) · [Exemplia gratia](../README.md)
