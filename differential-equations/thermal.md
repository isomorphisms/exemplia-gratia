[Differential equations in use](README.md) · [Mathematical operations](README.md#start-with-a-mathematical-operation) · [Editions](README.md#find-a-textbook)

# Which temperature are we talking about?

A sensor can lag a changing temperature or settle at the wrong one. A hot sphere can have two temperatures that matter. Two places in the ocean can exchange water in opposite directions under the same imposed forcing.

* [A thermometer on a rising ramp](#a-thermometer-on-a-rising-ramp)
* [Hot walls and a cold airstream](#hot-walls-and-a-cold-airstream)
* [The quench trace that tests itself](#the-quench-trace-that-tests-itself)
* [The first layer of pipe insulation](#the-first-layer-of-pipe-insulation)
* [The same sunlight over two planets](#the-same-sunlight-over-two-planets)
* [The direction of the ocean conveyor](#the-direction-of-the-ocean-conveyor)

## A thermometer on a rising ramp

**Can a sensor stay a fixed number of degrees behind after the transient dies?**

A mixing chamber starts cold. Increase the outlet temperature T steadily at b degrees per second. A first-order thermometer obeys τy′ + y = T. After the initial exponential dies out the displayed y still trails T by bτ. Waiting during a continuing ramp never removes that difference.

Reverse the ramp and allow the new transient to decay. With a fixed calibration offset d, the errors y − T on the two ramps approach d − bτ and d + bτ. Their mean estimates the offset. Half their difference estimates the lag in degrees. Use a separate reference for the actual ramp and keep the speed magnitude fixed.

*Particular solution and persistent lag* · [Lienhard & Lienhard, §5.2, Example 5.1, Fig. 5.4](https://bpb-us-e1.wpmucdn.com/sites.mit.edu/dist/6/1810/files/2024/04/AHTTv600.pdf#page=213)

> The comparison assumes the same time constant on both ramps.

## Hot walls and a cold airstream

**Why can a settled thermocouple read 28.4°C in 20°C air?**

In this chamber the walls are at 100°C. They radiate energy to the thermocouple bead while the surrounding air cools it. When its temperature stops changing, a steady heat current still passes through it.

With h = 75 W/(m² K), a black bead and black walls, the balance is h(T − T_air) = σ(T_wall⁴ − T⁴), using absolute temperatures. The book obtains 28.4°C. Make the bead less emissive or change its view of the walls and the reading shifts. A faster thermometer would merely reach its own equilibrium sooner. Compare [the mixing chamber](#a-thermometer-on-a-rising-ramp).

*Equilibrium of competing fluxes* · [Lienhard & Lienhard, §1.3, Examples 1.5–1.6, pp. 32–34](https://bpb-us-e1.wpmucdn.com/sites.mit.edu/dist/6/1810/files/2024/04/AHTTv600.pdf#page=46)

> The quoted result uses black surfaces and the specified convection coefficient.

## The quench trace that tests itself

**Can the centre thermocouple stand in for the surface of a copper ball?**

The book supplies an actual temperature trace at the centre of a one-inch copper sphere quenched in saturated water at 211°F. Suppose the whole sphere has that temperature T. Its stored heat then gives an implied coefficient

$$
h(t)=\frac{-\rho c V\,T'(t)}{A\,[T(t)-T_{\rm sat}]}.
$$

Here V is volume and A surface area. Use consistent units. Check the largest inferred value of h(V/A)/k, where k is the copper conductivity. That Biot number must remain small for internal gradients to be negligible. The inferred coefficient can therefore undermine the very assumption used to obtain it. Differentiating a noisy curve can mimic such failure, particularly near the end.

*Inverse heat transfer and consistency* · [Lienhard & Lienhard, Chapter 5, problem 5.6, Fig. 5.29, pp. 253–254](https://bpb-us-e1.wpmucdn.com/sites.mit.edu/dist/6/1810/files/2024/04/AHTTv600.pdf#page=267)

> An inverse calculation becomes sensitive to noise as the temperature difference shrinks.

## The first layer of pipe insulation

**When does adding insulation stop making heat loss worse, and when does it help?**

A copper steam tube has an outside diameter of 5 mm. Insulation adds a resistive path but also gives the air a larger surface to cool. Integrating (rT′)′ = 0 through the cylindrical layer and adding the convective resistance gives

$$
2\pi L R=\frac{\log(r/r_0)}{k}+\frac{1}{hr}.
$$

Here r₀ = 2.5 mm, k = 0.074 W/(m K), h = 20 W/(m² K). Resistance reaches its minimum at r = k/h = 3.7 mm. Heat loss is now at its **maximum**. Solve R(r) = R(r₀) on the far side of that minimum and the outer radius is about 5.8 mm.

The first number says when a further increase in thickness starts helping. The second says when the insulated line finally beats the bare pipe. In thicknesses those are about 1.2 and 3.3 mm.

*Radial conduction and a minimum of resistance* · [Lienhard & Lienhard, §2.3, Example 2.6, Fig. 2.14, pp. 69–71](https://bpb-us-e1.wpmucdn.com/sites.mit.edu/dist/6/1810/files/2024/04/AHTTv600.pdf#page=83)

> Holds the outside heat-transfer coefficient fixed and neglects pipe resistance.

## The same sunlight over two planets

**Can the same sunlight hold either an icy or a warm climate?**

Start two planets with different amounts of ice and the same incoming sunlight. In Stocker's energy balance, the rate of warming has the sign of absorbed sunlight minus emitted radiation. Let C be heat capacity. Then CT′ = [1 − α(T)]S/4 − εσT⁴.

At a crossing, a warmer perturbation decays if outgoing radiation rises faster than absorbed light. Melting can reverse this ordering in the middle range. The example has three equilibria at its reference sunlight, two attracting. With 15% less sunlight the plotted model has only a cold stable state.

Freeze the albedo α at one value. Absorbed sunlight becomes a horizontal line against T. Only one crossing at positive absolute temperature remains. This isolates the part of the law capable of producing the ambiguity.

*Feedback and multiple stable equilibria* · [Stocker, §9.3, eq. 9.6 and Fig. 9.5](https://climatehomes.unibe.ch/~stocker/papers/stocker14icm.pdf#page=150)

> The thresholds depend on the prescribed temperature–albedo curve.

## The direction of the ocean conveyor

**Why would the flow law need both a signed current and its absolute value?**

In the Stommel model a warm and a cold box exchange water. The density difference tells which way the surface water travels. But either direction of circulation **mixes away a salinity contrast**. Reversing the current switches which box supplies the surface water. The mixing still reduces the contrast.

Scale the opposing salt contrast to δ and the imposed freshwater forcing to E. Signed circulation is proportional to 1 − δ. At equilibrium the salt balance reads E = δ|1 − δ|. For E = 0.16, the direct-flow solutions are δ = 0.2 and 0.8. The reversed branch also has a solution at δ ≈ 1.1403. The two direct states meet at E = ¼. Dropping the absolute value erases the reversed state at positive forcing.

The [topology of the ocean conveyor](../ocean.md) limits possible spatial patterns. This calculation has discarded almost all spatial information. It asks a different question about the salt budget and direction of bulk exchange.

*Absolute value and a fold in salt transport* · [Stocker, §9.4, eqs. 9.7–9.12 and Figs. 9.6–9.8](https://climatehomes.unibe.ch/~stocker/papers/stocker14icm.pdf#page=152)

> Two mixed boxes with imposed temperature contrast cannot locate a real ocean tipping point.

[All 51 cases](README.md) · [Exemplia gratia](../README.md)
