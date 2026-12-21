[Differential equations in use](README.md) · [Mathematical operations](README.md#start-with-a-mathematical-operation) · [Editions](README.md#find-a-textbook)

# What counts as one turn?

A shaft goes round. A firefly loses a flash against a lamp. A voltmeter registers the passage of a phase. Start with the same differential equation in three laboratories and then change what you can neglect.

* [The shaft hangs near horizontal](#the-shaft-hangs-near-horizontal)
* [The firefly and the lamp](#the-firefly-and-the-lamp)
* [One turn on a voltmeter](#one-turn-on-a-voltmeter)
* [Put the inertia back](#put-the-inertia-back)
* [Choosing a side on a rotating hoop](#choosing-a-side-on-a-rotating-hoop)
* [Convection rolls through two detectors](#convection-rolls-through-two-detectors)
* [Where two vortices meet](#where-two-vortices-meet)

## The shaft hangs near horizontal

**Where will a slowly driven pendulum spend most of each revolution?**

In a viscous medium, drive a pendulum with constant torque Γ. If rotational drag is c, set a = Γ/c and b = mgL/c. Balance torque against drag to get θ′ = a − b sin θ. Take a,b positive. For a < b there is a stable angle. At a = b two stationary angles meet at the horizontal. Just above it, a video shows a long hesitation in every revolution.

Near that angle the speed is approximately (a − b) + b(θ − π/2)²/2. The long wait comes from a narrow neighborhood. The exact time for a turn is

$$
T=\int_0^{2\pi}\frac{d\theta}{a-b\sin\theta}=\frac{2\pi}{\sqrt{a^2-b^2}}.
$$

Quadruple a small excess torque and the wait roughly halves. Keep this integral for the next two experiments. Change the meaning of its numerator, denominator and clock.

*Saddle-node on a circle* · [Strogatz, §§4.3–4.4, pp. 100–104](https://books.google.com/books?vid=ISBN9780813349107)

> Reducing the motion to one angular state neglects inertia.

## The firefly and the lamp

**If the flashes lock, why can they still be visibly out of step?**

Now θ is the lamp phase minus the firefly phase. The constant a is their free angular-frequency difference Ω − ω, and b is the coupling strength. A fixed point of the difference means equal rates. Their flashes can be displaced by the stable phase arcsin(a/b), with |a| < b.

Beyond lock, replace a by |a| in the [turn-time integral](#the-shaft-hangs-near-horizontal). It gives the time for one side to **gain a whole flash** on the other. At a = 1.01b the slip interval is about 44.3/b. A short recording can easily end before the first slip.

The book discusses *Pteroptyx malaccae*, which can adjust its natural frequency. A varying mismatch requires following the animal's adaptation as well as the phase.

*Entrainment and phase slips* · [Strogatz, §4.5, pp. 105–108, eqs. 3 and 7](https://books.google.com/books?vid=ISBN9780813349107)

> A firefly can adapt its own frequency.

## One turn on a voltmeter

**What electrical quantity adds up to a single phase slip?**

Use the [same turn-time integral](#the-shaft-hangs-near-horizontal) in a circuit. In a current-biased Josephson junction, θ is the superconducting phase difference. The voltage V = ℏθ′/(2e). In the resistively shunted limit I = I_c sin θ + V/R, so a = 2eRI/ℏ and b = 2eRI_c/ℏ in physical time.

A full positive turn contributes **h/(2e)** to the time integral of voltage. Divide by the turn time. For positive current the mean voltage above threshold is R√(I² − I_c²), while a locked phase gives zero. The shaft's long pause and the onset of a DC voltage are two readings of the same integral.

A capacitive junction needs another state. In a hysteretic regime one can lower the current past the turn-on point and still measure voltage.

*Rotation number and an integrated observable* · [Strogatz, §4.6, pp. 109–114, and §8.5](https://books.google.com/books?vid=ISBN9780813349107)

> The square-root onset assumes the overdamped junction.

## Put the inertia back

**What repeats after a turn, and where did the work go?**

For θ″ + bθ′ + sin θ = k with b > 0 and k > 1 there is no static balance. On a periodic running motion an encoder reading modulo one revolution and a tachometer both come back to their starting values. The unwrapped angle has increased by 2π.

Multiply by θ′ and integrate through a turn. Changes in kinetic and gravitational potential energy cancel. Thus b∫(θ′)²dt = 2πk. The motor has to replace this much dissipated energy per turn, in the model's scaled units.

Compare [pressure around Antarctica](../ocean.md#when-can-pressure-drive-the-return). The integral of a single-valued pressure differential around the circle must vanish. Constant drive k dθ has period 2πk. Any proposed single-valued potential for the drive on this same circle fails that test.

*Period of a one-form on a cylinder* · [Hirsch, Smale & Devaney, §9.5, pp. 209–210, constant torque](https://www.sciencedirect.com/science/book/9780123820105)

> The energy identity assumes a running orbit with repeating angular velocity.

## Choosing a side on a rotating hoop

**What changes if the hoop radius quadruples?**

A bead moves on a hoop spinning about its vertical diameter. Below a critical rotation speed gravity keeps it near the bottom. Above it two stable resting angles relative to the hoop are possible, at ±arccos(g/(rω²)). The bottom is still an equilibrium, now unstable.

The first nonzero angles require rω² > g. A hoop four times as large reaches the instability at half the angular speed. The two angles come from reflection symmetry. Observing one preferred side on repeated runs is a reason to check alignment and initial placement before estimating the threshold from the fraction of left turns.

*Pitchfork and broken symmetry* · [Strogatz, §3.5, pp. 62–69](https://books.google.com/books?vid=ISBN9780813349107)

> A tilt can make one side preferable before the threshold.

## Convection rolls through two detectors

**Can slopes ½ and 1 describe the same onset?**

As a fluid layer is heated from below, a roll amplitude A emerges. Strogatz quotes an amplitude exponent of 0.50 ± 0.01 from Dubois and Bergé. The local equation τA′ = εA − gA³, g > 0, gives |A| = √(ε/g) on the nonzero equilibrium branch. Here ε measures excess driving above the critical value.

A detector whose background-subtracted signal is proportional to A² would record a straight line against ε. On log axes it would give slope 1. Ask whether a reported slope comes from the velocity amplitude or from a quadratic signal before concluding that the two measurements disagree. [Original experiment](https://doi.org/10.1017/S002211207800083X).

*Critical exponent of an observable* · [Strogatz, Exercise 3.6.6(a), pp. 87–88](https://books.google.com/books?vid=ISBN9780813349107)

> Readings must be interpreted through the detector response near threshold.

## Where two vortices meet

**Which part of a rotating-cylinder apparatus can change the type of onset?**

In a short Taylor–Couette apparatus two vortices can already be present. Watch the displacement A of their dividing surface from the midplane. [Aitta, Ahlers and Cannell](https://doi.org/10.1103/PhysRevLett.54.673) changed the aspect ratio and found a change in the character of the instability.

Let ε measure how far the rotation drive is past onset. Take τA′ = εA − gA³ − kA⁵ with k > 0. For g = 0 the fourth root (ε/k)^(1/4) replaces the square root above. For g < 0, setting z = A² gives ε = gz + kz². Its minimum is −g²/(4k), so the nonzero states extend into the range where the centred state is still stable. Approaching the same speed from opposite directions can select different states.

A constant bias term breaks A ↔ −A. Reversing a small geometric imperfection would be informative even with the same rotation programme.

*Tricriticality and coexistence* · [Strogatz, Exercise 3.6.6(b–d), pp. 87–88](https://books.google.com/books?vid=ISBN9780813349107)

> A small apparatus bias rounds the symmetric prediction.

[All 51 cases](README.md) · [Exemplia gratia](../README.md)
