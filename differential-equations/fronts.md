[Differential equations in use](README.md) · [Mathematical operations](README.md#start-with-a-mathematical-operation) · [Editions](README.md#find-a-textbook)

# What arrived first?

Track the material, the disturbance and the discontinuity separately. A traffic counter, a pressure transducer and a dye detector respond to different parts of a passing wave.

* [The ring under a tap](#the-ring-under-a-tap)
* [The bore outruns the dye](#the-bore-outruns-the-dye)
* [The back of a queue](#the-back-of-a-queue)
* [A ramp with nowhere to put the cars](#a-ramp-with-nowhere-to-put-the-cars)
* [The first water from an oil well](#the-first-water-from-an-oil-well)
* [A pressure gauge misses a gas boundary](#a-pressure-gauge-misses-a-gas-boundary)
* [A boundary with no echo](#a-boundary-with-no-echo)
* [A dry strip between two wet streams](#a-dry-strip-between-two-wet-streams)

## The ring under a tap

**Could a better ODE solver put the ring where Watson saw it?**

A jet hits a plate, spreads out in a thin fast sheet and suddenly deepens. Watson's largest ring had a radius of 6.95 inches, about 17.65 cm. The online chapter prints 355.76 cm for its idealisation of that run. A numerical integration warning appears alongside the prediction.

**We can settle the scale of the error just from the signs in the differential equation.** Here is a bound derived from the chapter's equations, independent of its numerical output.

Let Q be volume per second, a the jet radius, h the depth, u the outward speed and r the distance from the jet axis. The chapter takes the speed entering the sheet to be the jet speed $u_0=Q/(\pi a^2)$. In a steady, inviscid, circular sheet, mass conservation and the depth equation give

$$
rhu=\frac{Q}{2\pi},\qquad F=\frac{u}{\sqrt{gh}},\qquad
h'=\frac{h}{r}\frac{F^2}{1-F^2},\qquad
(rh)'=\frac{h}{1-F^2}.
$$

* **Inside the ring**, F exceeds one. Although the circumference grows, the cross-sectional area $2\pi rh$ shrinks. Water must speed up. The approach speed $u_1$ is at least $u_0$.
* **Outside**, F is below one. Depth rises outwards. If we prescribe depth H at an outer radius, the depth $h_2$ immediately after the jump is at most H, so $u_2<\sqrt{gH}$.

Momentum balance at the stationary jump of radius R now puts a lower bound on R.

$$
\frac{Q}{2\pi R}(u_1-u_2)=\frac{g}{2}(h_2^2-h_1^2)
\quad\Longrightarrow\quad
R>\frac{Q}{\pi gH^2}\left(\frac{Q}{\pi a^2}-\sqrt{gH}\right).
$$

Use the chapter's centimetre inputs with $g=980$ cm/s². The lower bounds below are rounded down. Watson reports his radius in the original paper. The other measured radii are the chapter’s values for two runs by Craik and colleagues.

| Run | Q (cm³/s) | a (cm) | H (cm) | R must exceed (cm) | Measured R (cm) |
| --- | ---: | ---: | ---: | ---: | ---: |
| Watson | 202 | 0.3175 | 0.343 | 345.48 | 17.65 |
| Craik et al., first | 4.48 | 0.1 | 0.18 | 5.80 | 1.2 |
| Craik et al., second | 26 | 0.215 | 0.33 | 12.48 | 2.3 |

What did H mean at the bench? [Watson, pp. 494–496](https://doi.org/10.1017/S0022112064001367) describes a moving, imperfect circle. He averaged its diameter. He placed a gauge near the apparent maximum depth just beyond the front and adjusted it until it spent half the time wet. The chapter assigns that depth to the outer boundary. It also neglects friction in a very thin layer.

The measurements rule out this combination of assumptions. The inequality does not allocate the error among them. A useful extra measurement would be the speed just **before** the ring. A value below the inlet estimate would already contradict the inner solution, whatever we decided about the outside gauge.

*Monotonicity and momentum across a stationary shock* · [Ketcheson, LeVeque & del Razo, Online supplement VI.3, Steady profiles and Comparison with experimental results](https://www.clawpack.org/riemann_book/html/Kitchen_sink_problem.html)

> The bound assumes inviscid radial flow, a particular inlet speed, an imposed outer depth and a single stationary jump.

## The bore outruns the dye

**Can a river gauge register a dam break while the water passing it still comes from downstream of the dam?**

Dye the reservoir and leave the channel below the dam clear. At release, a bore advances over still water of depth $h_R$. The new depth behind it is $h_\ast>h_R$ and the water there moves at $u_\ast>0$. The bore must supply only the **extra** depth. Volume balance per unit width gives

$$
s(h_\ast-h_R)=h_\astu_\ast.
$$

The bore speed s therefore exceeds the dye speed $u_\ast$. A gauge a distance x downstream rises at time $x/s$. Reservoir water reaches it at $x/u_\ast$. The intervening water was already in the channel. When the dye finally arrives, neither depth nor speed need change.

![Dye and depth reach the same station at different times when the depth doubles](arrivals.svg)

For example, if the depth doubles, the dye takes twice as long as the bore to arrive. This ratio is an illustrative choice. In the ideal model, two arrival times would let us infer the ratio $h_R/h_\ast=1-t_{\rm bore}/t_{\rm dye}$ even if the depth gauge could only detect a change. A dry bed removes the intervening supply of clear water.

*Rankine–Hugoniot speed versus a material trajectory* · [Ketcheson, LeVeque & del Razo, I.8, Shallow water with a tracer](https://www.clawpack.org/riemann_book/html/Shallow_tracer.html)

> A wet bed, a passive dye, negligible mixing and a constant intermediate state are essential.

## The back of a queue

**How many speeds does a roadside observer see?**

Scale jam density and free speed to one. With flow f(ρ) = ρ(1 − ρ), a road at density ¼ has cars moving forward at ¾. A small change in density travels forward at f′(¼) = ½. At the back of a stopped queue the density jumps from ¼ to 1. Dividing the change in flow by the change in density gives −¼. The queue grows towards approaching drivers.

Now turn the light green with a full queue on the left and empty road on the right. Both initial flows are zero, so conservation alone admits a stationary discontinuity. It would leave every car at the light forever. The entropy condition selects a spreading fan. The density at the light becomes ½ and the flow ¼. Here the choice among weak solutions decides whether a single car gets through.

*Characteristics, shocks and the entropy condition* · [Ketcheson, LeVeque & del Razo, I.5, Traffic flow](https://www.clawpack.org/riemann_book/html/Traffic_flow.html)

> The closure gives speed as a function of density alone and omits individual reaction times.

## A ramp with nowhere to put the cars

**What is the smallest backlog the merge must create?**

For the same normalised flow curve, an uncongested main road at density 0.2 carries 0.16. The road beyond the ramp can carry at most 0.25. With free road ahead, that leaves room for 0.09 from the ramp.

If ramp demand becomes 0.10, no choice of density downstream can balance the two inputs. During an interval T with those demands, at least 0.01 T units of traffic must accumulate or be held back. Metering might put the line on the ramp. Giving merging traffic priority can move it to the main road. A count downstream alone cannot say which drivers waited.

*A point source and the capacity of a flux function* · [Ketcheson, LeVeque & del Razo, Online supplement IV.1, Traffic flow with an on-ramp](https://www.clawpack.org/riemann_book/html/Traffic_with_ramps.html)

> The demand must persist and possible queues on both the ramp and the main road count.

## The first water from an oil well

**When injected water first reaches the producer, how much of the output is water?**

Two fractions are available. The water saturation q measures pore space occupied by water. The fractional flow f measures the share of the fluid coming out that is water. They need not agree.

Inject water into a region initially filled with oil. In this model the back of a spreading fan meets the leading jump. The characteristic reaching the jump travels at its speed. Geometrically, the line from the origin touches the flux curve.

$$
f(q)=\frac{q^2}{q^2+a(1-q)^2},\qquad
f'(q_*)=\frac{f(q_*)}{q_*},\qquad
q_*=\sqrt{\frac{a}{1+a}}.
$$

At a = ½ the local water saturation jumps from zero to about 58%. A sample of the outflow immediately after breakthrough would be about **79% water**. The geometry selects the saturation. The instrument measuring the output needs one more evaluation of f.

*A tangent to a nonconvex flux curve* · [Ketcheson, LeVeque & del Razo, I.6, Nonconvex scalar conservation laws, Buckley–Leverett example](https://www.clawpack.org/riemann_book/html/Nonconvex_scalar.html)

> These are ideal phase fractions with no residual saturations, capillary smoothing or gravity segregation.

## A pressure gauge misses a gas boundary

**Can the temperature jump after the pressure trace has gone flat?**

Burst a diaphragm between high-pressure gas on the left and low-pressure gas on the right. In the Sod problem a sensor on the right first sees the shock. Later a contact passes, separating gas originally on opposite sides of the diaphragm. It moves with the gas. Pressure and velocity match across it, although density jumps.

At the same pressure, the ideal gas law gives a temperature ratio equal to the inverse density ratio for the same gas. A fast thermometer could therefore see a second event that a perfect pressure transducer would miss. Compare the [dye front](#the-bore-outruns-the-dye). There the extra reading reports ancestry. Here density also enters the thermodynamics.

*A linearly degenerate characteristic family* · [Ketcheson, LeVeque & del Razo, I.9, Euler equations, the shock tube](https://www.clawpack.org/riemann_book/html/Euler.html)

> The temperature inference assumes the same ideal gas on both sides and negligible thermal diffusion.

## A boundary with no echo

**Can the transit time double without any echo at the interface?**

Send a pressure pulse from fluid 1 into fluid 2. For density ρ and bulk modulus K, the sound speed and impedance use different combinations of the same two properties.

$$
c=\sqrt{K/\rho},\qquad Z=\sqrt{K\rho},\qquad
\frac{p_{\rm reflected}}{p_{\rm incident}}=\frac{Z_2-Z_1}{Z_2+Z_1}.
$$

Double the density and halve the modulus. The impedance stays fixed. A receiver listening for a reflected pulse would miss the interface completely. A receiver at the far end of a known length of fluid 2 finds twice the travel time over that length. With both c and Z in hand we can recover ρ = Z/c and K = Zc.

At the opposite extreme, as the second impedance tends to infinity, incident and reflected particle velocities cancel at the wall. The pressure perturbations add to twice the incident amplitude.

*Impedance matching and wave speed* · [Ketcheson, LeVeque & del Razo, Online supplement III.2, Acoustics in heterogeneous media](https://www.clawpack.org/riemann_book/html/Acoustics_heterogeneous.html)

> Assume plane waves at normal incidence in lossless fluids.

## A dry strip between two wet streams

**How fast must two bodies of water separate to expose the bed between them?**

At a cut in a channel, give the water on either side different velocities along the channel, with $u_R>u_L$. Each side can spread into the opening. The left water can advance rightward at a limiting speed of $u_L+2\sqrt{gh_L}$ in the ground frame. The right water's left edge travels at $u_R-2\sqrt{gh_R}$.

Subtract the edge speeds. When

$$
u_R-u_L>2\big(\sqrt{gh_L}+\sqrt{gh_R}\big),
$$

the bed becomes exposed over a strip whose width grows by that excess speed times elapsed time. At equality the two edges touch at zero depth along one ray. Below threshold a positive intermediate depth remains. A numerical routine trying to assign one positive depth to the middle for every choice of velocities is asking for a state that sometimes does not exist.

*Rarefactions meeting vacuum* · [Ketcheson, LeVeque & del Razo, I.7, Shallow water equations, dry states](https://www.clawpack.org/riemann_book/html/Shallow_water.html)

> The flat-bed shallow-water idealisation omits wetting films, viscosity and any lateral supply.

[All 51 cases](README.md) · [Exemplia gratia](../README.md)
