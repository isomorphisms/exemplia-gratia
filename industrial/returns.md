# When does the mark come back?

[Exemplia gratia](../README.md) · [Belts and rollers](README.md) · [Index by operation](uses.tsv)

The trade line on a press felt comes back once a lap. Does the same patch of roller meet it? That question requires a second clock. A chain lets us count both clocks in whole numbers.

## The gripper and the tooth

In a thermoforming packaging machine, spring grippers hold the margins of plastic film as the chains carry it through the machine. [Regina, *Film Gripper Chains*, p. 2](https://www.reginachain.net/industrial/catalogues/GripperChains_webversion.pdf#page=2) shows the application. Its [GS 89 cam sprocket, p. 4](https://www.reginachain.net/industrial/catalogues/GripperChains_webversion.pdf#page=4) has 17 teeth and takes 126TFK chain at 12.70 mm pitch.

Suppose a defect appears only when one particular chain roller seats in one particular tooth space. Number the spaces in the order they pass the entry point, starting at zero when the marked pair meets. Compare two hypothetical lengths of chain on that sprocket, one tooth space per pitch, with no skipping.

| Loop | Tooth space at successive returns of the roller | First reunion |
| --- | --- | --- |
| 170 pitches | 0, 0, 0, … | 1 lap, 10 sprocket turns |
| 172 pitches | 0, 2, 4, …, 16, 1, 3, …, 15, 0 | 17 laps, 172 sprocket turns |

The two loops differ by 25.4 mm in nominal length. In the second case a fault requiring that pair could be absent for sixteen whole returns of the gripper. A fault due to the gripper alone could recur on every lap. The counts are constructed examples, with a suitable path length assumed in each case.

Each lap adds the pitch count N modulo the tooth count Z. The first reunion is the smallest positive k for which kN is divisible by Z, hence **Z / gcd(N, Z)** laps. Changing the number of links preserved the circle and changed the orbit of a mark on it.

With a smooth belt, replace teeth by an angular scale. In an ideal no-slip model the roller turns by belt length divided by roller circumference per lap. A rational ratio gives an exact repeat. An irrational one gives arbitrarily close returns without exact reunion. [Elastic creep](https://mechanics.ju.se/MachineElements/belts.html) can disturb that prediction. A projecting flaw can repeatedly strike the same **lane** without ever needing the same **patch**. Compare the [rust particle in the paper mill](README.md#does-the-same-face-come-back).

## Two axle marks hide half a turn

Imagine a paint dot on each half-shaft of a car differential and another on its carrier. Take the [open bevel differential in *Applied Mechanics*, Fig. 10.4.8](https://mechanics.ju.se/MachineElements/transmissions.html). The ring gear is bolted to the carrier. The carrier takes a cross pin around the axle. The small gears on that pin are the spiders.

Keep the right half-shaft stationary in the model and allow the carrier to turn. Turn the left shaft once. Both axle dots look exactly as they did at the start. **The carrier dot is on the far side.**

Ride with the carrier. The two equal side gears turn through opposite angles relative to you. In the fixed frame the carrier therefore splits the difference. Count both shafts positive about the same directed axle, in full turns from a common starting photograph. The motion satisfies

**carrier = (left + right) / 2.**

This equality holds for accumulated turns. Photographs give angles modulo one. Adding one full turn to the left shaft is invisible in its photograph and adds half a turn to the carrier. This is what goes wrong with taking the average of two dial readings.

Use C for carrier phase and D for left phase measured relative to the carrier. Each lives on a circle. The map from those two circles to the pair of axle dials is

**(C, D) → (C + D, C − D) modulo one.**

Every pair of readings has exactly two preimages. Adding ½ to both C and D gives the other. Twice C is fixed modulo one, and choosing C fixes D. This is a two-sheeted covering of one torus by another. The two carrier positions are physically distinguishable.

## One marked spider tooth

Now put a dot on one tooth of one spider and read it relative to the carrier. The same [figure and eq. 10.4.12](https://mechanics.ju.se/MachineElements/transmissions.html) give 16 teeth per side gear and 10 per spider. In the frame of the carrier a full relative turn of the side gear sends 16 tooth pitches past the mesh. The spider must turn 16/10 times in magnitude.

With the right shaft still fixed and the left shaft making n turns, the carrier makes n/2. The right gear therefore turns −n/2 relative to the carrier. With the text's sign convention the spider spins **−4n/5** on its pin.

| Left turns | Carrier turns | Spider turns on pin | Which marks have returned? |
| --- | --- | --- | --- |
| 1 | ½ | −4/5 | Both axle dots |
| 2 | 1 | −8/5 | Axle and carrier dots |
| 5 | 2½ | −4 | Axle dots and the tooth relative to the carrier |
| 10 | 5 | −8 | All four |

The carrier requires an even number of turns of the left shaft. The marked tooth requires a multiple of five. The first common return is ten. This counts just the marks named here, with ideal meshing. Adding a dot to the drive pinion would pose a further question.

## The Clifford torus in the differential

Forget the axle dots for a moment. Look only at the **orientation of one marked spider gear**. Give it a directed axis pointing out along the pin and a second arrow pointing to a particular tooth.

* With equal wheel speeds, the carrier takes the pin direction around a circle perpendicular to the axle. The tooth keeps its place relative to the carrier.
* With the carrier still and the wheels counter-rotating, the pin direction stays fixed while the tooth travels around it.

Allow both motions. The pin direction runs over the equator of the sphere of directions. Above each direction is a circle of possible tooth angles. The gear ratio determines how much wheel travel produces a given spin. It allows the whole spin circle if wheel travel is unrestricted.

There is a precise place for a **join of two circles** here. Represent a rotation from gear coordinates to machine coordinates by a unit quaternion q = w + xi + yj + zk. Choose the gear's local third axis along the pin and the machine's third axis along the axle. The map q → qkq⁻¹ remembers where the pin points and forgets the spin about it. This is the Hopf map. Its component along the axle is

**w² + z² − x² − y².**

The cross pin is perpendicular to the axle, so that component vanishes. The four squared coordinates sum to one. Together these say

**w² + z² = x² + y² = ½.**

Draw (w, z) in one plane and (x, y) in another. Both points run on circles of radius 1/√2. Their product is the **Clifford torus in S³**. This is the quaternion lift of the gear's possible orientations. Opposite quaternions q and −q describe the same physical orientation.

For the whole sphere let the two radii be cos t and sin t, from t = 0 to t = π/2. At one end the second circle shrinks to a point, at the other the first does. This is the join S¹ ∗ S¹. The angle between pin and axle has cosine cos²t − sin²t = cos 2t. **Machining the cross pin at 90° selects the middle torus, t = π/4.** A fixed non-right angle between 0° and 180° would select a torus with unequal radii.

There are two different doublings here. The two carrier positions above give different photographs. The two quaternion signs give identical photographs. Follow the quaternion continuously through the ten-turn calculation. Each full revolution about a fixed axis contributes a minus sign in the quaternion lift. The carrier contributes five revolutions in the machine frame and the spider contributes eight in its own frame. Their signs multiply to −1. All four dots are home, but the continuous lift ends at −q. It takes **twenty** left-shaft turns to recover the initial quaternion.

The [gear train](https://mechanics.ju.se/MachineElements/transmissions.html) and the [mean-speed equation](https://www.mathworks.com/help/sdl/ug/custom-gear-library.html) supply the mechanics. For the mathematics see [Baez on quaternion rotations](https://math.ucr.edu/home/baez/octonions/conway_smith/), [DeTurck and coauthors, Example 2.10](https://www2.math.upenn.edu/~deturck/papers/contactomorphisms-final-arXiv-version.pdf#page=9) and [the UC Irvine pictures of the Clifford torus](https://webapps.math.uci.edu/~vmm/Surface/clifford_torus/clifford_torus.html). The paint marks, the return counts and the application of the Hopf map to this gear are deductions here.

[Back to the trade line →](README.md#when-both-edges-agree)
