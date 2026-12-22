# Why both ends of a turnbuckle go in

[Exemplia gratia](../README.md) · [Index by operation](uses.tsv) · [Belts and rollers](README.md) · [Chain turnbuckle drawing](https://www.revrobotics.com/content/docs/REV-21-3705-DR.pdf)

On the lower run of a chain between two sprockets, a short sleeve joins two threaded ends. Each end is pinned to the chain. Assume the chain keeps the ends from spinning about the length of the run but lets their spacing change. How can turning just the sleeve draw **both** ends in?

## Two pieces of the same rod

Cut a length of right-hand threaded rod in two. Turn one piece end for end. Screw the pieces into opposite ends of a coupling nut tapped right-hand all the way through. Imagine a pin through the outer end of each piece, with the chain keeping both pieces from spinning.

Watch from the nut. Choose the turn that draws the left piece in. It moves to the right. The other piece also moves to the right, which takes it **out**. The nut can travel along the two pieces without changing the distance between the pins.

Now give the right piece and its matching hole left-hand threads. Repeat the same turn. The left piece still goes right. The right piece goes left. At the two mouths of the sleeve, **“in” points in opposite directions.**

![The dashed lines mark the original pin centres. After one turn both pins move right in the coupling nut. In the turnbuckle they move towards one another.](turnbuckle.svg)

The *lead* is the axial advance in one relative revolution. For a multistart thread multiply the pitch between successive ridges by the number of starts. The sketch uses an illustrative lead of 1 mm at each end. [REV Robotics describes the opposite threads on a roller-chain turnbuckle](https://www.revrobotics.com/rev-21-3705/). The maker cites elevators and arms of limited travel. The rigid insert stays in a suitable straight run in our example. There is no reason to suppose it can follow the links around a sprocket.

## A mirror across the middle

Put a dab of paint on top of the sleeve near the left end. Imagine a mirror halfway along the sleeve, perpendicular to its axis. Viewed from the right end, the sleeve turns clockwise to draw the right-hand rod in from the left. Viewed from the side, the dab starts away from you. So does its image. Meanwhile the left pin moves right and its image moves left. The mirror gives the other half of the turnbuckle, **motion included**.

Now replace the mirror by a half-turn of the left assembly about a vertical axis through the middle. Again the left end lands on the right. This time the near side goes to the far side. The dab would start *towards* you. To make it follow the actual sleeve you have to reverse the copied motion. That reverses the pin travel a second time. Both pins go right.

William L. Burke gives a line segment a screw sense in [*Applied Differential Geometry*, p. 13, fig. 1.1](https://api.pageplace.de/preview/DT0400.9781316042830_A23888924/preview-9781316042830_A23888924.pdf#page=33), in his example of twisted vectors. The distinction shows up here at the tap. Turning a right-hand screw end for end preserves its hand. Its mirror image needs a hole cut with a left-hand tap. The comparison of the two fittings is ours.

Here is a way to check both sign changes. Use a right-handed frame with x to the right, y away from the observer and z up. On a helix of radius r, a point at angle θ has transverse coordinates (r cos θ, r sin θ) in the yz plane. A full turn adds a signed lead h along x, so **x = hθ/(2π)** up to an additive constant.

| Operation on the part | New coordinates | New transverse angle | New signed lead |
| --- | --- | --- | --- |
| Half-turn about the vertical | (−x, −y, z) | π − θ | h |
| Reflection in the middle plane | (−x, y, z) | θ | −h |

The rotation reverses the axial increment and the angular increment together. Their quotient survives. The reflection reverses only the axial increment. The two maps have determinants +1 and −1 respectively. Hand belongs to this oriented spatial geometry. An abstract interval tracing the ridge has no screw sense of its own.

## What the pins measure

Keep a single left-to-right axis. The span is the right pin's position minus the left pin's position. Its change is therefore the right pin's travel minus the left pin's travel, with rightward travel positive.

| Threads from left to right | Left pin relative to sleeve | Right pin relative to sleeve | Change in span |
| --- | ---: | ---: | ---: |
| Right, right | +1 mm | +1 mm | 0 mm |
| Right, left | +1 mm | −1 mm | −2 mm |

Hold the left pin still instead. Subtract 1 mm from both travels in the second row. The sleeve moves 1 mm left and the right pin moves **2 mm left**. Either way the pins finish 2 mm closer together.

More generally let n count turns of the sleeve, positive in the direction chosen above. Use signed leads hₗ and hᵣ, positive for right-hand. Let c be the common axial travel of the sleeve. The rods may translate but do not turn. Assume coaxial engagement on the same flanks with negligible compliance and backlash. A rigid rotation of the entire fitting contributes no relative turns.

- Left travel is c + n hₗ. Right travel is c + n hᵣ.
- The **change of separation** is n(hᵣ − hₗ). Any common translation drops out.
- The **change of midpoint** is c + n(hᵣ + hₗ)/2. This is the information the separation discarded.

Two fixed pins would impose zero separation change. For unequal signed leads the free-motion solution then cannot occur. A rod free to spin would also invalidate the common relative turn count.

The equal leads matter. Give the right end a lead of 1.25 mm. With two right-hand threads the span now grows by 0.25 mm per turn. With opposite hands it shrinks by 2.25 mm. So a change in length alone would be poor evidence for a left-hand thread.

The insert changes the distance between its attachment pins. The pitch of the ordinary chain links stays the same. How much tension follows depends on the slack and on what can stretch or move elsewhere in the machine.

## A positioning stage and a magnet adjuster

On the [Velmex Manual BiSlide left/right stage](https://velmex.com/product/bislide-left-right-screw-motion), the long screw turns and two carriages slide. The *Description* gives each carriage half the change of separation. The *Metric Thread Lead Screws* table lists an advance of 1 mm per revolution for M01. A closing turn therefore moves each carriage 1 mm, reducing their separation by 2 mm while keeping the midpoint fixed in the screw frame. The mechanism exchanges the roles of nut and screw. Choose the closing direction afresh. The table lists typical backlash of 0.005 mm. The ideal relation describes motion after take-up.

At the Swiss Light Source the useful motion is much smaller. In [*In-situ Magnetic Correction for Cryogenic Undulators*, IPAC 2010, p. 3148, Fig. 2](https://proceedings.jacow.org/IPAC10/papers/wepd026.pdf#page=2), the middle piece of an external shaft engages two **same-hand** threads labelled M30P1.2 and M30P1.0. The authors report 0.2 mm per revolution. That agrees with the difference of leads for single starts. A 54° turn would change the shaft length by (54/360) × 0.2 mm = **30 µm**. Inferring the magnet gap or field requires a separate mechanical and magnetic calibration.

The [REV specification](https://www.revrobotics.com/rev-21-3705/) supports the handedness example. Its listed pin distances give 82.55 − 50.8 = 31.75 mm, alongside a displacement of 19.1 mm. The [drawing](https://www.revrobotics.com/content/docs/REV-21-3705-DR.pdf) dimensions are 82.6 and 52.8 mm. Those figures do not establish a common stroke or the lead. The numbers in the first sketch are illustrative.

## Change the mating tap too

[Reify's screw record](https://github.com/walnut-burgundy/reify/blob/8457f10c60d5be544a9785cd3311348dd4fb8f2a/examples/autogenerated/mechanics/rows/equal.tsv) describes separate rod and socket hands and the travels in micrometres. [Mirror the right pair](https://github.com/walnut-burgundy/reify/blob/8457f10c60d5be544a9785cd3311348dd4fb8f2a/examples/autogenerated/mechanics/rows/opposed.tsv) and the right pin travel changes from +1000 to −1000. Retain its old socket and [this row](https://github.com/walnut-burgundy/reify/blob/8457f10c60d5be544a9785cd3311348dd4fb8f2a/examples/autogenerated/mechanics/rows/socket.tsv) must fail even though the reported gap change still equals right travel minus left travel. [Reverse the turn](https://github.com/walnut-burgundy/reify/blob/8457f10c60d5be544a9785cd3311348dd4fb8f2a/examples/autogenerated/mechanics/rows/opening.tsv) and both travels reverse while both hands stay put. See [the typed edits and tests](https://github.com/walnut-burgundy/reify/blob/8457f10c60d5be544a9785cd3311348dd4fb8f2a/examples/autogenerated/mechanics/attempt.md).

[Next, follow the marked side of a belt →](README.md#the-roller-on-the-other-side)
