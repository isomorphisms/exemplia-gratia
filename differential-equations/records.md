[Differential equations in use](README.md) · [Mathematical operations](README.md#start-with-a-mathematical-operation) · [Editions](README.md#find-a-textbook)

# What did the instrument erase?

An old painting and an oscillating mixture both present a history through a single reading. For the pigment, running the clock backwards gives a check against the ore. For the mixture, taking an average can erase the oscillation.

* [The white in a disputed Vermeer](#the-white-in-a-disputed-vermeer)
* [Alabama hybrid corn](#alabama-hybrid-corn)
* [Alligator nest sites](#alligator-nest-sites)
* [An oscillating reaction that reads steady](#an-oscillating-reaction-that-reads-steady)
* [Water hidden from a wheel axle](#water-hidden-from-a-wheel-axle)
* [A glider in equilibrium](#a-glider-in-equilibrium)
* [Two traces on a Chua circuit](#two-traces-on-a-chua-circuit)
* [A very close orbital pass](#a-very-close-orbital-pass)

## The white in a disputed Vermeer

**Could the white pigment already be 300 years old?**

In the paint sample from *Disciples at Emmaus*, the reported polonium-210 and radium-226 activities were 8.5 and 0.8 disintegrations per minute per gram of white lead. Braun uses the short-lived daughter as a proxy for lead-210 activity. Radium keeps supplying some of the lead. What halves every 22 years in the approximation is the **excess over that supply**.

Run the clock backwards 300 years. The required initial activity is $0.8 + (8.5 - 0.8) \times 2^{300/22}$ ≈ **98,050** in those units. Compare that with the ore measurements in Table 1. The original activity is unknown, so an exact date is out of reach. The implausible initial activity is enough to challenge the proposed age of that paint layer. A restored layer would change which historical claim the test bears on.

*Inverse problem and bounds* · [Braun, §1.3, pp. 11–19, Tables 1–2](https://doi.org/10.1007/978-1-4612-4360-1)

> An old pigment does not establish who painted with it.

## Alabama hybrid corn

**Could publicity account for an adoption curve that keeps accelerating past halfway?**

Braun puts two American farm surveys side by side. Iowa's weed-spray graph counts adopters. The hybrid-corn graph reports the fraction of **acreage** planted to hybrids. In Alabama, growth in that fraction appears to slow only around 60%.

Scale the adopter fraction to x. Peer influence plus a constant outside source, such as farm magazines, gives x′ = (a x + b)(1 − x), with a > 0 and b ≥ 0. The derivative of the right side is a − b − 2ax. The fastest growth therefore occurs at or before ½, possibly right at the start. **Adding publicity moves the peak the wrong way.**

Before inventing a new mechanism, recover acreage per adopter and the lag from learning to planting. A handful of large late adopters can move the acreage curve while leaving the count almost unchanged.

*Inflection and the unit of observation* · [Braun, §1.6, Figs. 1–2, eq. 4 and exercise 3](https://doi.org/10.1007/978-1-4612-4360-1)

> Acreage weights large growers more heavily than a count of farms.

## Alligator nest sites

**Can equal censuses put different fractions of nests in wet marsh?**

For Louisiana alligators, incubation temperature matters to hatchling sex. The wet marsh has limited nesting space. Consider just the females themselves hatched in wet marsh. A headcount would treat an immature animal as one more competitor for that space.

Weight the age distribution f(a,t) by the model's age-specific participation q(a). The quantity entering the wet-marsh allocation is Q = ∫q(a)f(a,t) da. With capacity parameter k the fraction of this group allocated to wet marsh is k/(k + Q). Q = k gives half. Q = 3k gives a quarter. Rearranging ages can move this share while preserving ∫f da.

Those are modelled **nest allocations**. Deriving a sex ratio also needs the temperature distribution in the other sites and how each affects development.

*Weighted projection of an age distribution* · [Murray I, pp. 131–133, eqs. 4.11–4.12](https://doi.org/10.1007/b98868)

> The model assigns temperature regimes to nest areas.

## An oscillating reaction that reads steady

**Would an integrating iodide meter detect the oscillation?**

The variable x represents iodide and y represents chlorite in a model of the chlorine dioxide–iodine–malonic acid reaction. Both rate equations contain the same nonlinear reaction term.

$$
x'=a-x-4xy/(1+x^2),\qquad y'=bx\big(1-y/(1+x^2)\big).
$$

Subtract four times the second equation divided by b from the first. All the nonlinear chemistry drops out of the balance. The derivative of x − 4y/b is a − 5x. After a complete oscillation that combination is back where it started, so **mean iodide = a/5**, exactly the equilibrium reading.

At a = 10, the equilibrium (2,5) has Jacobian trace (7 − 2b)/5 and determinant 2b. It is a local sink at b = 4 and a source at b = 3. Yet a full-period mean on a cycle would still be 2. Ask for a time trace, its variance, or a peak-to-trough reading. A window cutting off mid-cycle need not average to 2.

*A balance over a periodic orbit* · [Hirsch, Smale & Devaney, §10.7, pp. 228–229, chemical oscillator](https://www.sciencedirect.com/science/book/9780123820105)

> The cancellation applies to full cycles of this scaled model.

## Water hidden from a wheel axle

**Can two different bucket loads give exactly the same future rotation?**

Two leaky waterwheels can look different from the front while their axle encoders agree forever. In the continuum model, let a and b be the first sine and cosine coefficients of the load around the rim, ω the wheel speed and K the leakage rate. Only a contributes to gravitational torque. For the symmetric feed in the book,

$$
a'=\omega b-Ka,\qquad b'=-\omega a-Kb+q_1,\qquad I\omega'=-\nu\omega+\pi g r a.
$$

Those three readings determine their own derivatives. Add a small amount proportional to cos(2θ) to the initial distribution, keeping all loads nonnegative. With the same starting speed and feed, both wheels give **exactly the same rotation**, even through reversals. Keeping only the initial torque and speed allows a different b to change a′ immediately when the wheel turns.

![Two distinct loads with identical first harmonics](wheel.svg)

In the drawing, the two profiles differ by the same amount at opposite points, so the torque changes there cancel in pairs. The equations explain why this cancellation persists as the wheel moves.

If the holes leak nonlinearly, two different loads can project to different rates of loss in the first harmonic. Then the axle may reveal what it previously hid.

*Invariant projection and Fourier modes* · [Strogatz, §9.1, pp. 315–317, eqs. 8–9](https://books.google.com/books?vid=ISBN9780813349107)

> Fixed inertia and a leakage law linear in the water load are essential.

## A glider in equilibrium

**How far is a fixed point travelling?**

The phase portrait keeps speed v and flight direction θ. The glider's coordinates on the map have disappeared. Its scaled equations are θ′ = (v² − cos θ)/v and v′ = −sin θ − Dv². Equilibrium gives tan θ = −D, with cos θ positive. For D > 0 the craft travels **1/D horizontal units for each unit of height lost**. Its location never comes to rest.

A [flying-squirrel study, §3.2 and Fig. 6](https://ross.aoe.vt.edu/papers/yeaton-socha-ross-2017.pdf#page=10) lets aerodynamic coefficients depend on angle of attack. In one airfoil model the shallow glide vanishes at a saddle-node near 2° of body pitch. Body pitch and the angle of the path through the air are distinct measurements. The value 2° belongs to that model.

*Equilibrium after discarding position* · [Hirsch, Smale & Devaney, §13.10, p. 301, motion of a glider](https://www.sciencedirect.com/science/book/9780123820105)

> The coefficients in the classroom model are constant and the air is still.

## Two traces on a Chua circuit

**Does a pair of symmetric lobes mean one run must visit both?**

The nonlinear element in the book has characteristic φ(x) = x³/16 − x/6. The rest of the three equations is linear and homogeneous. Reverse every initial state coordinate. Since F(−u) = −F(u), the whole new trace must be the sign reversal of the old one at every common time.

That statement compares **two preparations**. It permits an attractor with a distinct reflected partner. It does not require a single trace to wander from one lobe to the other. Check the offset in the characteristic before treating unmatched lobes as evidence against the equations. The pictured homoclinic trajectories come from numerical investigation. The symmetry deduction stands independently.

*Equivariance and uniqueness* · [Hirsch, Smale & Devaney, §16.5, pp. 381–382, cubic Chua circuit](https://www.sciencedirect.com/science/book/9780123820105)

> A bias in one circuit equation can break the symmetry.

## A very close orbital pass

**Can a body leave along almost the same ray after winding all the way round?**

Two photographs taken before and after a near collision can have nearly the same bearing. Their difference modulo a turn conceals what happened in between.

For the planar inverse-square problem multiply radial and tangential velocities by √r and slow the approach with $dt/d\tau = r^{3/2}$. At finite energy the limiting scaled velocity lies on a circle. Retain the bearing θ too, and the new collision surface is a torus. In the book's angular coordinate ψ for scaled velocity, dψ/dθ = ½ on its moving branches. A half-turn between incoming and outgoing radial directions takes a **full turn of the bearing** on the limiting branch.

Follow the unwrapped angle on a near pass. An actual finite body may hit the surface before completing anything like that turn. The torus records limiting directions only.

*Blowing up a collision and winding number* · [Hirsch, Smale & Devaney, §13.7, pp. 295–298, Figs. 13.4–13.5](https://www.sciencedirect.com/science/book/9780123820105)

> The limiting surface belongs to the point-mass inverse-square problem.

[All 51 cases](README.md) · [Exemplia gratia](../README.md)
