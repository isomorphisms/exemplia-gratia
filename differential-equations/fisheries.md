[Differential equations in use](README.md) · [Mathematical operations](README.md#start-with-a-mathematical-operation) · [Editions](README.md#find-a-textbook)

# What does it mean to keep fishing the same way?

Hold the catch fixed, hold the effort fixed, or keep the calendar fixed. All three sound like continuing last year’s practice. Each gives a different answer when the stock falls. The last two cases change the available habitat instead.

* [One catch in two fishing seasons](#one-catch-in-two-fishing-seasons)
* [The same catch on opening day](#the-same-catch-on-opening-day)
* [What do boats catch when fish get scarce](#what-do-boats-catch-when-fish-get-scarce)
* [Sharks on the quay at Fiume](#sharks-on-the-quay-at-fiume)
* [A forest grows into an outbreak](#a-forest-grows-into-an-outbreak)
* [Two woodlands of equal area](#two-woodlands-of-equal-area)

## One catch in two fishing seasons

**Can two schedules with equal annual catch have different sustainability?**

Scale the stock by carrying capacity and the year to length one. The book proposes x′ = ax(1 − x) − h(1 + sin 2πt). A manager compares this seasonal catch to the constant catch h. The annual totals agree.

If the stock repeats each year, it ends where it started. Average the equation over the year, writing μ for mean stock. Since mean square = square of mean + variance,

$$
h=a\left[\mu(1-\mu)-\operatorname{Var}_t(x)\right].
$$

**At a given mean stock, fluctuations cut sustainable annual catch by $a$ times the temporal variance.** At h = a/4, the constant schedule permits x ≡ ½. A genuine seasonal schedule cannot sustain any positive annual orbit at that rate. Equality would force zero variance, and constant stock cannot meet a changing removal rate. This necessary condition does not guarantee survival at smaller quotas.

There is another test. Record the stock on the same date each year. Uniqueness preserves the order of two solutions, so the annual return map is increasing. It cannot exchange a high stock and a low stock in a two-cycle. A persistent alternate-year pattern calls for investigating delays, age classes or forcing that itself changes from year to year.

Compare [the average elbow](https://github.com/isomorphisms/exemplia-gratia/blob/exemplia-gratia/Elbow.html). There the same mean-square identity measures the apparent shortening of a rigid arm.

*Period averages and variance* · [Hirsch, Smale & Devaney, §§1.4–1.5, pp. 10–15](https://www.sciencedirect.com/science/book/9780123820105)

> The model prescribes removals until depletion and assumes a scalar stock.

## The same catch on opening day

**Which fleet would see the stock recover after a bad year?**

At stock K/2, logistic growth rN(1 − N/K) can sustain a catch of rK/4 per unit time. Compare two ways of running the same fleet. Hold the quota there, or hold effort fixed so that the catch is rN/2. The landing records agree today.

Drop the stock to 0.4K. Its growth is 0.24rK. The quota fleet takes 0.25rK and stock falls at 0.01rK. The effort fleet takes 0.20rK and stock recovers at 0.04rK. Under the quota the exact net rate is −(r/K)(N − K/2)². Approach from above and the stock slows to a stop. Approach from below and the same equilibrium repels it.

If boats can track the last dense schools, catch per unit effort may fail to track total abundance. That is an observation about fishing practice the stability analysis needs.

*Fold and one-sided stability* · [Murray I, §1.6, Fig. 1.20, eqs. 1.52–1.53](https://doi.org/10.1007/b98868)

> Effort is assumed to remove a fixed fraction per unit time.

## What do boats catch when fish get scarce

**Which part of the catch curve determines recovery from rarity?**

Take stock N with unharvested growth rN(1 − N/K). Under a constant catch H, the differential equation at zero stock still orders H fish to be removed. Stop the calculation there. The next exercise replaces that term with HN/(A + N), where A is the abundance at half the limiting catch.

At low abundance the net per-capita rate approaches r − H/A. Two fleets can have the same maximum H and have opposite effects when fish are rare. The telling measurement is the slope of the catch curve near zero. For the limiting case r = H/A, the leading quadratic coefficient of net growth is r(1/A − 1/K). Carrying capacity has reappeared in a question from which the first derivative had removed it. If also A = K, the net rate is negative and cubic to leading order.

*Linearisation at extinction* · [Strogatz, Exercises 3.7.3–3.7.4, pp. 89–90](https://books.google.com/books?vid=ISBN9780813349107)

> The borderline case needs the next term in the rate law.

## Sharks on the quay at Fiume

**Why might less fishing increase the predator share of the catch?**

The fraction of sharks, skates and rays landed at Fiume rose from 11.9% in 1914 to 36.4% in 1918. It was 10.7% by 1923. A larger catch share could mean more predators, fewer other fish, or a change in how the fleet sampled them.

In a simple two-species model write x′/x = a − by − F and y′/y = cx − d − G. Here x is prey, y predators and F,G fishing mortality rates. Along a positive periodic orbit the mean of each logarithmic derivative is zero. Hence mean prey = (d + G)/c and mean predators = (a − F)/b. Reducing both mortalities **lowers mean prey and raises mean predators** on these cycles.

The ratio of these means needs a catch model before it can explain a port ledger. War can change the fleet at the same time as it changes mortality.

*Time averages of logarithmic derivatives* · [Braun, §4.10, pp. 443–450, Fiume catch table](https://doi.org/10.1007/978-1-4612-4360-1)

> The fraction landed depends on gear, effort and which species were counted.

## A forest grows into an outbreak

**What can drive an abrupt outbreak while insect growth physiology stays fixed?**

Birds take relatively few budworms when larvae are scarce and saturate when larvae abound. In the book's scaled equation x′ = rx(1 − x/k) − x²/(1 + x²), both r and k contain information about the trees. If carrying capacity K and the abundance A at half-maximal predation grow in proportion to branch area, then k = K/A stays fixed. But r = RA/B rises even with insect growth rate R and maximum predation B fixed.

A forest can thus move to the end of its low-density equilibrium branch just by growing. Look for a loss of the low state in a plot against foliage. A sudden jump in larvae does not, by itself, date a sudden change in R. See also the [original forest model](https://doi.org/10.2307/3939).

*Slow parameter drift and a fold* · [Strogatz, §3.7, pp. 74–80, spruce budworm](https://books.google.com/books?vid=ISBN9780813349107)

> The one-variable passage treats foliage as slowly varying and omits migration.

## Two woodlands of equal area

**Could a square support an insect that dies out in a long strip?**

A small population diffuses with coefficient D through a rectangle of length a and width b. Individuals lost at the edges never return. The slowest surviving spatial mode has initial growth rate

$$
f'(0)-D\pi^2(a^{-2}+b^{-2}).
$$

Keep the area A fixed. A square loses 2π²D/A from the growth rate. A 4-to-1 rectangle loses 4.25π²D/A. With f′(0) = 3π²D/A the square permits growth from rarity and the strip does not. Those dimensions and rates are a constructed comparison.

Replace the hostile boundary by a reflecting fence. A spatially constant mode now survives diffusion and the shape test disappears. The ecological question is what happens to an insect crossing the woodland edge.

*Principal eigenvalue and boundary conditions* · [Murray II, §§2.7–2.8, pp. 125–126, eqs. 2.88–2.90](https://doi.org/10.1007/b98869)

> This comparison concerns growth from rarity with completely hostile edges.

[All 51 cases](README.md) · [Exemplia gratia](../README.md)
