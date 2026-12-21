# Can a belt walk uphill?

[Exemplia gratia](../README.md) · [Chains and differentials](returns.md) · [Index by operation](uses.tsv)

Stand facing a vertical sheet coming down toward a straight guide roll. The right bearing is a little higher than the left. Suppose the upstream roll is level, the wrap is small and there is enough traction to steer the incoming span.

**The sheet can walk to the right, uphill, while the paper is going down.**

## The high end of a straight roll

The right edge meets the roll first. Now imagine a second layout with the very same slope but the sheet coming up from below. The left edge meets the roll first. Keep left and right painted on the machine frame throughout.

![The higher right end meets a descending web first. The lower left end meets an ascending web first.](entry.svg)

[Valmet's fabric guide, p. 2, Fig. 1](https://www.valmet.com/globalassets/media/downloads/white-papers/process-improvements-and-parts/wpp_fabricshistoryforming.pdf#page=2) gives a rule for small wraps. The web tends to steer toward the end it meets first. The incoming span tends to approach at a right angle to the roll axis, to the extent that traction can overcome the span's resistance to bending. The two vertical layouts above are deductions from this rule.

Here is where we need **geometry**. Draw the axle in the plane of the incoming sheet. Count rightward and upward distances in the same units. For every unit to the right the axle rises by a small amount m. Its direction is (1, m). Rotate that vector a quarter turn to get the two possible directions of normal entry.

| Incoming run | Perpendicular direction | Sideways component for m > 0 |
| --- | --- | --- |
| Down | (m, −1) | Right |
| Up | (−m, 1) | Left |

The dot product is zero in both rows. The calculation gives a preferred approach angle. It supplies no drift speed. A point of ink is still going down in the first row. Watch successive lengths of paper arrive farther to the right along the roll.

Bring the web in **horizontally** instead. The same bearing height difference now twists the sheet out of its incoming plane. The two-dimensional calculation has lost its premise. [Valmet compares the measurements of level and square for these layouts](https://www.valmet.com/insights/articles/up-and-running/reliability/FRRollAlign/).

## The high part of a crown

Leave the shaft level. Give the pulley a slightly larger diameter in the middle. A flat belt displaced to the left can now climb rightward toward the crown. In the [flat-band model, Fig. 10.10.3](https://mechanics.ju.se/MachineElements/belts.html), the edge nearer the crown wraps farther per radian. That edge stretches more and the incoming belt bows toward it. Successive pieces settle closer to the crown.

Here uphill means **increasing radius**. Reverse the running direction and the crown can still centre the belt. A fixed skew in the plane of travel can reverse its steering effect. A transverse stiffness so high that the belt bridges the taper can defeat the crown. See [Habasit, pp. 19–21](https://www.stilesenterprises.com/Images/PDF/HabasitPDF2016/FabricBeltsEngGuide/0000007913.6039-en-1212.pdf#page=19) and [p. 32](https://www.stilesenterprises.com/Images/PDF/HabasitPDF2016/FabricBeltsEngGuide/0000007913.6039-en-1212.pdf#page=32).

## Which side carries the tension?

Follow one ink dot around an **S-wrap**. On the outside of the first bend the ink has farther to go than the middle layer. On the inside of the next bend it has less far to go. The bending contribution to the strain has changed sign on the very same face.

For a simple bonded strip bent through an angle θ in radians, two layers a distance h apart differ in path length by hθ. Take a 1 mm strip around a quarter circle. Its outer face travels about 1.57 mm farther than its inner face over that bend. Reverse the curvature and the other face takes the longer path. A lengthwise pull can keep both faces in tension throughout. This is the [geometry of pure bending](https://emweb.unl.edu/NEGAHBAN/Em325/11-Bending/Bending.htm) applied to a strip. A woven belt can also slip internally. [Habasit treats backward bending separately, p. 17](https://www.stilesenterprises.com/Images/PDF/HabasitPDF2016/FabricBeltsEngGuide/0000007913.6039-en-1212.pdf#page=17).

In a two-pulley drive let the upper run travel right. With the right pulley supplying power, it draws in the upper run under higher tension. Have the left pulley supply power at the **same belt velocity** and it draws in the lower run. The tight span has changed places. The same inner face still touches both pulleys.

At a steady drive the torque magnitude is radius times the difference of the two span tensions. At an ideal freely turning idler with no resisting torque the two tensions agree. An extra roller can touch the back of the belt without interchanging tight and slack. [Drive balance, eq. 10.10.1](https://mechanics.ju.se/MachineElements/belts.html) · [Idlers, p. 19](https://www.stilesenterprises.com/Images/PDF/HabasitPDF2016/FabricBeltsEngGuide/0000007913.6039-en-1212.pdf#page=19)

Across the **width** there is a different comparison. One edge can be tighter than the other on a single incoming span. In the crown model just described the belt tends toward the tighter edge. For a high-wrap stretch roll [Valmet, p. 2](https://www.valmet.com/globalassets/media/downloads/white-papers/process-improvements-and-parts/wpp_fabricshistoryforming.pdf#page=2) describes steering toward the slacker edge. Knowing which span pulls hardest leaves that question open.

## Does the same face come back?

A mill has a reason to care. In [one forming fabric, p. 8](https://www.valmet.com/globalassets/media/downloads/white-papers/process-improvements-and-parts/wpp_fabricshistoryforming.pdf#page=8), fine yarns on the sheet side support fibres. The wear side has extra material for abrasion. In a [Fourdrinier case, pp. 3–4](https://www.valmet.com/globalassets/media/downloads/white-papers/process-improvements-and-parts/wpp_fabricshistoryforming.pdf#page=3), Valmet traced a roughly inch-wide ridge running around the fabric to damage on the wear side. A speck of rust about 1/16 inch across was embedded in a spreader roll cover. The dry sheet showed a light streak where the stock had rolled off the ridge.

Imagine a red line along one edge of that endless fabric. Trace the edge once around. In the ordinary untwisted loop it closes on itself. The other edge makes a separate loop. A face that points up on the working run can point down on the return. A reverse bend can put the other face against the next roll. Neither event swaps the two material faces.

Cut the idealised fabric across and lay it flat. Let s count distance along it from the cut, and y measure distance across from the centre, with a sign. The length is L. How the ends are sewn determines what happens to a mark.

| End identification | Where a trace along the edge goes | Surface |
| --- | --- | --- |
| (L, y) ∼ (0, y) | Back to its own start after one circuit | Annulus, two boundary circles |
| (L, y) ∼ (0, −y) | To the other end of the width after one circuit, home after two | Möbius strip, one boundary circle |

The half twist is a thought experiment. In the second seam rule the crosswise increment dy changes sign. Consequently ds ∧ dy cannot serve as a consistent signed area element all round that strip. A positive, unsigned area density still makes sense.

There is another difference a counter could detect. The paper web leaves the machine. The fabric comes back. On the uncut annulus one can add up the little length increments ds all the way around a longitudinal lap and get L. Any single-valued real coordinate would have final value minus initial value zero. **The increments are well defined even though the metre reading needs a lap count.** This is a closed one-form with a nonzero period.

## When both edges agree

In the press section another endless fabric, the felt, carries the wet sheet through a nip. The manufacturer puts a line across its width, called a [trade line, TAPPI TIP 0404-64, definitions 1 and 3](https://webstore.ansi.org/preview-pages/TAPPI/preview_TAPPI%2BTIP%2B0404-64-2020.pdf#page=1). [Canadian patent CA2025447C, Figs. 3–6](https://patents.google.com/patent/CA2025447C/en) describes three optical pickups across the felt that time the passage of this line. The middle pickup earns its keep even when the two outer ones agree.

![A straight trade line and one bowed forward. The end pickups agree in both cases. In the second, the middle pickup fires two milliseconds early.](trade-line.svg)

Here is a constructed pass at 10 m/s, or 10 mm per millisecond. Place the sensors on one straight cross-machine line. The middle one is halfway between the others. Times are relative to the left pickup.

| Left | Middle | Right | What the three samples establish |
| --- | --- | --- | --- |
| 0 ms | 0 ms | 0 ms | The three sampled points are abreast. |
| 0 ms | −1 ms | −2 ms | The right edge leads by 20 mm. The middle lies on the chord. |
| 0 ms | −2 ms | 0 ms | The middle leads the chord by 20 mm. |

To measure bow, average the edge times, subtract the middle time and multiply by the speed. It cancels any straight slant. Even three readings miss a wrinkle between the pickups. The patent describes a design. The times here are examples.

## What moves with the ink?

Imagine extending [the painted trade line in Fig. 4](https://patents.google.com/patent/CA2025447C/en) into a whole printed grid. The lines s = constant run across the felt like the trade line. The lines y = constant follow the length. A little displacement on the cloth crosses a certain amount of each scale. Call those two readings a = ds and b = dy. Evaluated on a pair of displacements, a ∧ b gives the signed area they span in the printed grid.

Use x for distance downstream in the machine and keep y unchanged across the width. Over the observed straight span, suppose every lane moves at speed v. Let f(y) be its lead over the left edge, positive for a lane that is ahead. The position of a mark is then

**x = s + vt + f(y).**

A straight slant comes from a linear f. A bulge of 20 mm halfway across, zero at both edges, gives the third row. Read the ink at a fixed instant by solving for s. In machine coordinates the two readings become

**a = dx − f′(y) dy**  and  **b = dy.**

A sideways step now crosses some of the original transverse lines. Yet

**a ∧ b = (dx − f′(y) dy) ∧ dy = dx ∧ dy**

because dy ∧ dy = 0. Every little printed square can shear while retaining its area. **The middle sensor detects something the area form has discarded.**

Now print just one square red. Let ρ(s, y) be a smooth ink density concentrated there. At time t the coloured patch reads **ρ(x − vt − f(y), y) dx ∧ dy**. The coefficient moves and distorts even when the uniform area element looks the same everywhere.

Allow time to advance while reading the grid and the first reading gains the term −v dt. The full two-form a ∧ b is then dx ∧ dy − v dt ∧ dy. At a fixed station x is constant. Up to orientation, integrating there over a width W and a duration Δt counts vWΔt of passing material, including repeat passes. A fixed-time photograph and a fixed-station counter take different sections of the same moving pattern.

Change the model to x = λs + vt + f(y) with a constant positive length stretch λ. Now the printed area per unit machine area is 1/λ. Bending around a cylinder without stretching would preserve intrinsic area even where a camera looking straight down sees only a thin sliver.

## What would an edge guide know?

The bow example leaves both edges in exactly the same lateral positions. In the [FIFE-200 manual, Fig. 1, p. 3-2](https://www.maxcessintl.com/wp-content/uploads/2022/05/Fife-FIFE-200-Web-Guiding-System-with-Servo-Sensors-Installation-Guide-and-Service-Manual.pdf#page=12), the arrangement compatible with an SE-22 has separate inputs for the edge of the web and the centre of the guide mechanism. The guide can be centred while the edge is off target. Both indications can be on target while the trade line bows. Those are three different observations. The Fife diagram and the press-felt patent describe separate systems.

[Follow a single gripper or a marked gear through a circuit →](returns.md)
