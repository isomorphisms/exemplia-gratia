[Differential equations in use](README.md) · [Mathematical operations](README.md#start-with-a-mathematical-operation) · [Editions](README.md#find-a-textbook)

# What does the bench test establish?

A frequency peak, a coastdown and a voltage trace each tell you less than a complete set of parts and parameters. Change the experiment to tell the rival explanations apart.

* [When a weight changes the clamp](#when-a-weight-changes-the-clamp)
* [The reaction wheel coasts down](#the-reaction-wheel-coasts-down)
* [The shaker peak moves](#the-shaker-peak-moves)
* [The recorder has a peak of its own](#the-recorder-has-a-peak-of-its-own)
* [Six readings on a three-branch loop](#six-readings-on-a-three-branch-loop)
* [The last volt of capacitor charging](#the-last-volt-of-capacitor-charging)
* [The laser at threshold](#the-laser-at-threshold)
* [A drum dumped into a surge tank](#a-drum-dumped-into-a-surge-tank)
* [The Tacoma Narrows disagreement](#the-tacoma-narrows-disagreement)

## When a weight changes the clamp

**Did the added weight also change stiffness?**

Hallauer reports an aluminium cantilever ringing at 34.0 Hz. Add a tip weight of 0.254 lb. The calculation using the original stiffness predicts 15.5 Hz. The measured value is 15.85 Hz. Hallauer points out a slight gap at the clamp in the photograph.

Accept the model's new effective mass provisionally. Since k scales as frequency squared at fixed mass, the measured frequency implies (15.85/15.5)² ≈ **1.046 times the expected stiffness**. With k proportional to 1/L³, shortening the effective free span by about 1.5% would do it.

The downward load can close the gap and shift where support starts. Compare static load–deflection slopes at the two preloads. That tests the proposed boundary change independently of the assumed vibrating mass.

*Boundary conditions under load* · [Hallauer, §7-6, Example 7-3, p. 7-16](https://vtechworks.lib.vt.edu/server/api/core/bitstreams/ae1fe444-5c69-4d0a-93e0-4ba983fe26de/content#page=146)

> A frequency alone identifies a ratio and cannot prove that contact moved.

## The reaction wheel coasts down

**What could a tachometer tell you if the inertia label were missing?**

The textbook tachometer falls from 4,000 to 1,010 rpm in 20 seconds. The exercise gives the rotor inertia. Cover that line with your thumb. Jω′ = −cω determines c/J = log(4000/1010)/20 ≈ 0.0688 per second. Doubling c and J preserves every coastdown observation.

During a known applied torque M from rest, the initial acceleration instead gives J = M/ω′(0). A steady speed under the same torque gives c = M/ω∞. First look for equal **fractional** speed losses over equal coastdown intervals. Nearly equal absolute losses would suggest a different friction law.

*Structural identifiability* · [Hallauer, §3-8, problems 3.1 and 3.2](https://vtechworks.lib.vt.edu/server/api/core/bitstreams/ae1fe444-5c69-4d0a-93e0-4ba983fe26de/content#page=79)

> Constant viscous bearing drag is an assumption to test.

## The shaker peak moves

**Which frequency survives a change of viscous damping?**

On a shaker sweep, a mass on a spring with viscous drag has displacement divided by force equal to 1/(k − mω² + icω). At ω = √(k/m) the real part of the denominator vanishes. Displacement lags force by exactly one quarter cycle for every c > 0.

Write ωₙ = √(k/m) and ζ = c/(2√(km)). For 0 < ζ < 1/√2 the displacement peak is lower in frequency, at ωₙ√(1 − 2ζ²). Once ζ ≥ 1/√2 there is no positive-frequency peak. If an accelerometer supplied the trace, the numerator has changed. Identify what the meter measures before applying the peak rule.

*Frequency response and phase* · [Hallauer, §10.3, displacement response](https://eng.libretexts.org/Bookshelves/Electrical_Engineering/Signal_Processing_and_Modeling/Introduction_to_Linear_Time-Invariant_Dynamic_Systems_for_Students_of_Engineering_%28Hallauer%29/10%3A_Second_Order_Systems/10.03%3A_Frequency_Response_of_Mass-Damper-Spring_Systems)

> This phase test uses displacement relative to force for one ideal mode.

## The recorder has a peak of its own

**Does a peak in the recording require an oscillatory mode?**

An RC instrument can reject slow drift and fast fluctuations. Its transfer function is τ₁s/[(1 + τ₁s)(1 + τ₂s)]. Both poles are negative real numbers, yet the magnitude has a peak at ω = 1/√(τ₁τ₂).

Quadruple one time constant. The filter peak halves in frequency. If the suspected mechanical resonance moves with the recorder setting, compare a trace upstream of the filter. The same hump in a display can come from quite different differential equations.

*Real poles and a band-pass peak* · [Hallauer, §10.4, RC band-pass response](https://eng.libretexts.org/Bookshelves/Electrical_Engineering/Signal_Processing_and_Modeling/Introduction_to_Linear_Time-Invariant_Dynamic_Systems_for_Students_of_Engineering_%28Hallauer%29/10%3A_Second_Order_Systems/10.04%3A_Frequency-Response_Function_of_an_RC_Band-Pass_Filter)

> This calculation assumes the stated two-stage transfer function.

## Six readings on a three-branch loop

**How many independent instantaneous readings can the circuit have?**

With the arrows in the diagram, i_R = i_L = −i_C and v_R + v_L − v_C = 0. A single-valued resistor law v_R = f(i_R) leaves two free numbers, for instance i_L and v_C. Moreover the sum of the three signed products iv vanishes because it is i_L times the voltage sum.

Reverse an arrow in the description and both of its signed coordinates have to change. Add a leakage path in the device itself and the old current relation can fail. This is the discrete version of [adding pressure differences around a loop](../ocean.md#when-can-pressure-drive-the-return). The topology of the wiring decides which readings must agree.

*Cycle space and exact potentials* · [Hirsch, Smale & Devaney, §12.1, pp. 257–261, Fig. 12.1](https://www.sciencedirect.com/science/book/9780123820105)

> The sign convention and the absence of an extra branch matter.

## The last volt of capacitor charging

**Does a monotone charging curve have a time constant?**

Drive a capacitor C through a nonlinear resistor with current g(v). Let e be the gap between supply and capacitor voltage. Then Ce′ = −g(e). For a smooth increasing characteristic through zero the voltage approaches the supply without overshoot.

If g′(0) > 0, the late exponential time constant is C/g′(0). The large-signal resistance at switch-on answers a different question. Put g(e) = ke³ instead. Now 1/e² rises linearly with slope 2k/C. The voltage still settles monotonically, but the waiting time for another halving grows fourfold after each halving.

*Linearisation at a flat equilibrium* · [Strogatz, Example 2.2.2 and exercise 2.2.12](https://books.google.com/books?vid=ISBN9780813349107)

> The model uses a memoryless element and one charge state.

## The laser at threshold

**How could a light trace distinguish balance from slightly excessive loss?**

In the reduced photon equation n′ = (GN₀ − k)n − αGn², the gain and loss coefficients agree at GN₀ = k. Prepare the model with a positive seed. Exactly there, 1/n rises linearly at slope αG. Just below threshold the eventual decay is exponential.

There is a second reading of the factor n. With exactly zero starting photons the model stays dark even above threshold. A real turn-on from an apparently dark cavity exposes what the stimulated-emission equation omitted. Compare the [capacitor tail](#the-last-volt-of-capacitor-charging), where the first surviving power is cubic.

*Loss of exponential relaxation* · [Strogatz, §3.3, pp. 54–56, laser threshold](https://books.google.com/books?vid=ISBN9780813349107)

> Spontaneous emission and the full gain dynamics are absent from this reduction.

## A drum dumped into a surge tank

**Can a wider tank halve the peak without changing the area under the level trace?**

The example adds 50 US gallons almost instantly to a tank 4 ft in diameter. The volume is about 6.684 ft³. Divide by the cross-section 4π ft² and the immediate rise is 0.532 ft.

For level above baseline z, area A and excess outflow z/R, the equation after the dump is Az′ = −z/R. Doubling A halves the jump and doubles the decay time AR. Integrating until z returns to zero gives ∫z dt = RΔV in both tanks. The same result holds for a finite pour of equal volume if the whole event is observed. A square-root outlet law generally loses this identity.

*Impulse response and an integral invariant* · [Woolf et al., §6.1, Example 3](https://eng.libretexts.org/Bookshelves/Industrial_and_Systems_Engineering/Chemical_Process_Dynamics_and_Controls_%28Woolf%29/06%253A_Modeling_Case_Studies/6.01%253A_Surge_Tank_Model)

> The outlet relation is linear in height and the perturbation fully drains.

## The Tacoma Narrows disagreement

**Where did the frequency of the destructive torque come from?**

The [OpenStax calculus passage reproduced on LibreTexts](https://math.libretexts.org/Bookshelves/Calculus/Calculus_%28OpenStax%29/17%3A_Second-Order_Differential_Equations/17.03%3A_Applications_of_Second-Order_Differential_Equations) attributes the collapse to wind forces near a natural frequency. Lebl warns against using this bridge as the stock example of forced resonance. [Billah and Scanlan](https://ketchum.org/billah/Billah-Scanlan.pdf#page=5) distinguish the destructive torsional motion from earlier oscillations.

A prescribed periodic torque has a frequency someone can specify independently of deck motion. In a simplified flutter model the wind exerts a torque that changes with the deck's twist and twist rate. A term proportional to twist rate can feed in more energy per cycle than mechanical damping removes. In that case a steady mean wind can maintain growing oscillations.

Ask what observation established an independent forcing frequency. Inferring it from the deck's own periodic motion would assume precisely what is in dispute.

*External forcing versus self-excitation* · [Lebl, §2.6, forced oscillations, Tacoma Narrows discussion](https://jirka.org/diffyqs/diffyqs.pdf#page=113)

> Distinguish the earlier vertical motion from the final torsional instability.

[All 51 cases](README.md) · [Exemplia gratia](../README.md)
