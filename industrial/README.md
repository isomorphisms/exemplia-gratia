# Can a belt walk uphill?

[Exemplia gratia](../README.md) · [Screws](threads.md) · [Chains and differentials](returns.md) · [Index by operation](uses.tsv)

Stand facing a vertical sheet coming down toward a straight guide roll. The right bearing is a little higher than the left. Suppose the upstream roll is level, the wrap is small and there is enough traction to steer the incoming span.

**The sheet can walk to the right, uphill, while the paper is going down.**

The [seam](#does-the-same-face-come-back) determines the topology of a closed belt. The [placement of a roller](#the-roller-on-the-other-side) and the running direction give a local kinematic constraint once grip is assumed. To predict tracking we will also need the geometry of entry, wrap, tension and traction. On an open paper web there need not even be a seam.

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

Here uphill means **increasing radius**. Reverse the running direction and the crown can still centre the belt. A fixed skew in the plane of travel can reverse its steering effect. A transverse stiffness so high that the belt bridges the taper can defeat the crown. See [Habasit, pp. 19–21](https://www.habasit.com/-/media/Project/Habasit/NewWebsite/Downloads/Products/General-conveyor-belts/Fabric-Conveyor-Belts-Engineering-Guide.pdf#page=19) and [p. 32](https://www.habasit.com/-/media/Project/Habasit/NewWebsite/Downloads/Products/General-conveyor-belts/Fabric-Conveyor-Belts-Engineering-Guide.pdf#page=32).

## Same splice, different tracking

Keep the same two-sided belt. Change just the pulleys and their alignment in a model of a fabric conveyor.

| Arrangement | Prediction and missing evidence |
| --- | --- |
| Square, level, uniform cylinders with clearance at both edges | Translate a centred solution slightly sideways. In the ideal uniform part the contact problem is unchanged. There is no preferred centre there. |
| Same cylinders with an adjustable guiding roller skewed in the incoming plane | Reflection of the entire layout from left to right preserves the seam and reverses any lateral drift. Which sign occurs on the original machine needs the entry geometry and traction. |
| Symmetric crown | Moving off centre changes the radii sampled across the width. The translation symmetry is gone. Centring still depends on contact and flexibility. |

[Habasit, pp. 24–26](https://www.habasit.com/-/media/Project/Habasit/NewWebsite/Downloads/Products/General-conveyor-belts/Fabric-Conveyor-Belts-Engineering-Guide.pdf#page=24) distinguishes a skewed cylinder from a self-centring crown. The effect of a guiding pulley depends on friction and wrap. A large transverse force can overwhelm the crown. A useful check on a real claim is the [HydroClean HC200 product sheet, p. 1](https://qcconveyors.com/wp-content/uploads/qc-conveyors-HC200-product-sheet.pdf#page=1). It specifies crowned pulleys **and** V-guided belts, particularly relevant in wet service. A straight run on that conveyor would leave their individual contributions unresolved.

## The roller on the other side

Keep a dashed line on the top face of a belt moving right. Compare two idlers at a horizontal tangent, seen from the same side of the frame.

![A roller below turns clockwise against the plain underside. One above turns counterclockwise against the marked face. Both surface velocities point right at contact.](contact.svg)

For a positive counterclockwise turn in the drawing the top point moves left and the bottom point moves right. A fixed-axis roll of contact radius R must therefore turn at −v/R below the belt and +v/R above it for the contacting belt surface to move at speed v to the right without slip. For v = 1 m/s and R = 50 mm the two speeds are −20 and +20 rad/s. A slipping roll can violate this equality. This is a local tangency calculation. It says nothing about which span is tight.

[Gates, *Light Power and Precision Drive Design Manual*, p. 67, §V A–B](https://www.gates.com/content/dam/documents-library/catalogs/light-power-and-precision-manual.pdf#page=69) considers the inside or backside of a synchronous belt separately from the tight or slack run. In that application the backside idler is flat and uncrowned. The [Reify contact edit](https://github.com/walnut-burgundy/reify/blob/8457f10c60d5be544a9785cd3311348dd4fb8f2a/examples/autogenerated/mechanics/rows/above.tsv) changes both the contact face and spin for the particular rightward view drawn here.

## Which side carries the tension?

Follow one ink dot around an **S-wrap**. On the outside of the first bend the ink has farther to go than the middle layer. On the inside of the next bend it has less far to go. The bending contribution to the strain has changed sign on the very same face.

For a simple bonded strip bent through an angle θ in radians, two layers a distance h apart differ in path length by hθ. Take a 1 mm strip around a quarter circle. Its outer face travels about 1.57 mm farther than its inner face over that bend. Reverse the curvature and the other face takes the longer path. A lengthwise pull can keep both faces in tension throughout. This is the [geometry of pure bending](https://emweb.unl.edu/NEGAHBAN/Em325/11-Bending/Bending.htm) applied to a strip. A woven belt can also slip internally. [Habasit treats backward bending separately, p. 17](https://www.habasit.com/-/media/Project/Habasit/NewWebsite/Downloads/Products/General-conveyor-belts/Fabric-Conveyor-Belts-Engineering-Guide.pdf#page=17).

In a two-pulley drive let the upper run travel right. With the right pulley supplying power, it draws in the upper run under higher tension. Have the left pulley supply power at the **same belt velocity** and it draws in the lower run. The tight span has changed places. The same inner face still touches both pulleys.

At a steady drive the torque magnitude is radius times the difference of the two span tensions. At an ideal freely turning idler with no resisting torque the two tensions agree. An extra roller can touch the back of the belt without interchanging tight and slack. [Drive balance, eq. 10.10.1](https://mechanics.ju.se/MachineElements/belts.html) · [Idlers, p. 19](https://www.habasit.com/-/media/Project/Habasit/NewWebsite/Downloads/Products/General-conveyor-belts/Fabric-Conveyor-Belts-Engineering-Guide.pdf#page=19)

Across the **width** there is a different comparison. One edge can be tighter than the other on a single incoming span. In the crown model just described the belt tends toward the tighter edge. For a high-wrap stretch roll [Valmet, p. 2](https://www.valmet.com/globalassets/media/downloads/white-papers/process-improvements-and-parts/wpp_fabricshistoryforming.pdf#page=2) describes steering toward the slacker edge. Knowing which span pulls hardest leaves that question open.

## Does the same face come back?

A mill has a reason to care. In [one forming fabric, p. 8](https://www.valmet.com/globalassets/media/downloads/white-papers/process-improvements-and-parts/wpp_fabricshistoryforming.pdf#page=8), fine yarns on the sheet side support fibres. The wear side has extra material for abrasion. In a [Fourdrinier case, pp. 3–4](https://www.valmet.com/globalassets/media/downloads/white-papers/process-improvements-and-parts/wpp_fabricshistoryforming.pdf#page=3), Valmet traced a roughly inch-wide ridge running around the fabric to damage on the wear side. A speck of rust about 1/16 inch across was embedded in a spreader roll cover. The dry sheet showed a light streak where the stock had rolled off the ridge.

Imagine a red line along one edge of that endless fabric. Trace the edge once around. In the ordinary untwisted loop it closes on itself. The other edge makes a separate loop. A face that points up on the working run can point down on the return. A reverse bend can put the other face against the next roll. Neither event swaps the two material faces.

Cut the idealised fabric across and lay it flat. Let s count distance along it from the cut, and y measure distance across from the centre, with a sign. The length is L. How the ends are sewn determines what happens to a mark.

| End identification | Where a trace along the edge goes | Surface |
| --- | --- | --- |
| (L, y) ∼ (0, y) | Back to its own start after one circuit | Annulus, two boundary circles |
| (L, y) ∼ (0, −y) | To the other end of the width after one circuit, home after two | Möbius strip, one boundary circle |

For the paper mill the half twist is a thought experiment. In the second seam rule the crosswise increment dy changes sign. Consequently ds ∧ dy cannot serve as a consistent signed area element all round that strip. A positive, unsigned area density still makes sense.

There is another difference a counter could detect. The paper web leaves the machine. The fabric comes back. On the uncut annulus one can add up the little length increments ds all the way around a longitudinal lap and get L. Any single-valued real coordinate would have final value minus initial value zero. **The increments are well defined even though the metre reading needs a lap count.** This is a closed one-form with a nonzero period.

## Which loop did the counter count?

Imagine a pen tracing one boundary until it gets back to its starting mark. A second pen, always directly across from the first on the centreline, records laps. An ordinary belt gives **one** centre lap. The half-twisted ribbon gives **two**. Can the first Betti number tell these belts apart?

Shrink every transverse coordinate y to (1 − t)y while t runs from 0 to 1. This commutes with either seam rule, even the one that negates y. The centreline stays put throughout. Both surfaces therefore retract by deformation onto a circle, and **both have first Betti number 1**.

What the pens measure is the map from an individual boundary circle to the centre circle. Include the edge in the strip, then collapse across the width. Counting forward along s, this sends one winding to one on either ordinary edge, and one winding to two on the Möbius boundary. In terms of integer first homology, the two maps are multiplication by 1 and by 2. Integrating the same ds over the edge gives L and 2L respectively. The counters record the winding. Actual edge lengths in a stretched or bent belt need separate measurements.

[Harvard Math 131, solution 5](https://people.math.harvard.edu/~ctm/home/text/class/math131/html/home/final/solns-final.pdf#page=3) uses this doubling to rule out retracting the Möbius band onto its edge. The next design exploits it at a print head.

## The printer ribbon

There is a machine design where the half twist does useful work. In [EP0017961A1, Fig. 1, Figs. 3a–b and claim 1](https://patents.google.com/patent/EP0017961A1/en), rollers 21 and 22 present inked ribbon 11 at print position 32. On successive circuits a different half of the width is available to the printer. Even the lap joint matters. The designers arrange the overlapping ends so an exposed edge trails on the half in use. This is a patent disclosure. It supplies neither a wear test nor a measured service life.

Stand at position 32. Give the local upper half positive y and distinguish the side toward the paper from the side away from it. For a numerical example assume a ribbon wider than 8 mm, negligible lateral wander and no crosswise stretch. After one path circuit a mark at **(+4 mm, front)** appears at **(−4 mm, back)**. After two it returns. The machine labels stay fixed. On the centreline the first coordinate alone would say it came home on the first lap. Compare the centre records [before](https://github.com/walnut-burgundy/reify/blob/8457f10c60d5be544a9785cd3311348dd4fb8f2a/examples/autogenerated/mechanics/rows/centre.tsv) and [after one lap](https://github.com/walnut-burgundy/reify/blob/8457f10c60d5be544a9785cd3311348dd4fb8f2a/examples/autogenerated/mechanics/rows/reverse.tsv).

The seam map reverses the crosswise tangent and keeps the forward tangent. To keep a right-handed spatial frame, the local normal must reverse too. This explains the paired edit. A smooth nowhere-zero ordinary area form would have to pass continuously from one sign to its opposite on a centreline circuit, which is impossible. A mass density survives because its coordinate change uses the **absolute** area factor. Burke's [*Applied Differential Geometry*, §§22, 28–29](https://api.pageplace.de/preview/DT0400.9781316042830_A23888924/preview-9781316042830_A23888924.pdf#page=10) treats ordinary forms, twisted forms and integration. In two dimensions a twisted top form describes such a density. The ribbon is our application.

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

## Around the roller

A camera looking down sees a painted rectangle disappear edge-on, then the apparent direction of the paint reverses. Did any material area vanish? Follow the same small piece of the web over a half-cylinder. Use x to the right, w across the width into the page and z upward. The material coordinates are s along the web and w across it.

![Three equal lengths of web at the top, side and bottom of a roller. The local downstream projection has factors +1, zero and −1.](projection.svg)

On the wrapped portion take θ = (s + vt)/R. The placement at time t is **Xₜ(s,w) = (R sin θ, w, R cos θ)**. The longitudinal tangent is (cos θ, 0, −sin θ). The transverse tangent is (0, 1, 0). These are perpendicular unit vectors, so the true area of a small material rectangle is unchanged.

Pulling a form back means giving it the motions of the two sides of that rectangle and reading the result in material coordinates. The overhead plane counts signed area with dx ∧ dw. With t held fixed, dx = cos θ ds. The camera therefore measures

**Xₜ⁎(dx ∧ dw) = cos θ ds ∧ dw.**

The factor vanishes at the side. At the bottom it is −1. The minus sign records the reversal of projected direction. An unsigned footprint uses |cos θ|, and overlapping patches or an opaque roll may prevent a camera from seeing the return at all. This projection differs from the signed area on the oriented surface itself. The model takes the surface at radius R as inextensible. A finite-thickness belt has the [different layer lengths](#which-side-carries-the-tension) calculated above.

## Weigh the same patch twice

[Erhardt+Leimer's ELTIM, “Same spot measurement”](https://www.erhardt-leimer.com/global/en/products/measuring-technology/eltim-basis-weight-measurement-systems.html) uses two or more frames to compare basis weight at corresponding locations. A concrete application appears in [Thermo Fisher's double-sided battery electrode line, p. 2, Fig. 3](https://documents.thermofisher.com/TFS-Assets/CAD/Reference-Materials/linspector-edge%20-white-paper-03.2024.pdf#page=2). Follow the foil from the base gauge past coating and drying, then back for the second face. Matching a patch across stations matters even if its width and length are unchanged. An adjacent patch might have started heavier.

Suppose two matched readings **both give 10 mg/cm²**. The first footprint represents 10 cm² of material, the second 12 cm² after stretching. If each reading is the mean over its patch, the mass went from 100 to 120 mg. The difference of readings was zero. The added mass was **20 mg**. This deliberately large stretch is an arithmetic example. Neither manufacturer supplies these numbers.

| Same original patch | Area | Total mass | Mean basis weight |
| --- | ---: | ---: | ---: |
| Before | 10 cm² | 100 mg | 10 mg/cm² |
| After stretch alone | 12 cm² | 100 mg | 8⅓ mg/cm² |
| After stretch and deposition | 12 cm² | 120 mg | 10 mg/cm² |

Write J for actual final area divided by original area locally. Let ρ denote mass per current area. To compare the two densities, pull the later one back along the motion F. The extra mass per **original** area is

**(ρ_after ∘ F) J − ρ_before.**

Indeed, an original area element dA becomes J dA. Integrating the expression over the original patch gives the net mass added. With no exchange, the pullback of the mass form equals the initial mass form on every material patch. In the table, J = 1.2 and the last row gives 2 mg per original cm², or 20/12 mg per final cm². Point samples alone require a uniformity assumption or a spatial integral. Drying can remove solvent, so a net change need not equal the amount deposited.

This is the conservation question in [Burke, §§11, 28–29 and 33](https://api.pageplace.de/preview/DT0400.9781316042830_A23888924/preview-9781316042830_A23888924.pdf#page=9) applied to the web. Using the overhead |cos θ| in place of J would predict a spurious loss at the side of the roller. [Reify's area edit](https://github.com/walnut-burgundy/reify/blob/8457f10c60d5be544a9785cd3311348dd4fb8f2a/examples/autogenerated/mechanics/rows/stretch.tsv) holds mass fixed. The [coated record](https://github.com/walnut-burgundy/reify/blob/8457f10c60d5be544a9785cd3311348dd4fb8f2a/examples/autogenerated/mechanics/rows/coated.tsv) needs another observation.

## What would an edge guide know?

The bow example leaves both edges in exactly the same lateral positions. In the [FIFE-200 manual, Fig. 1, p. 3-2](https://www.maxcessintl.com/wp-content/uploads/2022/05/Fife-FIFE-200-Web-Guiding-System-with-Servo-Sensors-Installation-Guide-and-Service-Manual.pdf#page=12), the arrangement compatible with an SE-22 has separate inputs for the edge of the web and the centre of the guide mechanism. The guide can be centred while the edge is off target. Both indications can be on target while the trade line bows. Those are three different observations. The Fife diagram and the press-felt patent describe separate systems.

[Follow a single gripper or a marked gear through a circuit →](returns.md)
