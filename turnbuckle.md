# Why both ends of a turnbuckle go in

[Exemplia gratia](README.md) · [Concept index](Turnbuckle.tsv) · [Chain turnbuckle drawing](https://www.revrobotics.com/content/docs/REV-21-3705-DR.pdf)

On the lower run of a chain between two sprockets, a short sleeve joins two threaded ends. Each end is pinned to the chain. The pins let the links bend around a sprocket, but the chain keeps the threaded ends from spinning about the length of the run. How can turning just the sleeve draw **both** ends in?

## Two pieces of the same rod

Cut a length of right-hand threaded rod in two. Turn one piece end for end. Screw the pieces into opposite ends of a coupling nut tapped right-hand all the way through. Imagine a pin through the outer end of each piece, with the chain keeping both pieces from spinning.

Watch from the nut. Choose the turn that draws the left piece in. It moves to the right. The other piece also moves to the right, which takes it **out**. The nut can travel along the two pieces without changing the distance between the pins.

Now give the right piece and its matching hole left-hand threads. Repeat the same turn. The left piece still goes right. The right piece goes left. At the two mouths of the sleeve, **“in” points in opposite directions.**

![The dashed lines mark the original pin centres. After one turn both pins move right in the coupling nut. In the turnbuckle they move towards one another.](turnbuckle.svg)

The *lead* is the distance a thread advances in one revolution. The sketch uses an illustrative lead of 1 mm at each end. [REV Robotics describes the opposite threads on a roller-chain turnbuckle](https://www.revrobotics.com/rev-21-3705/). On the machine we can see the fitting on the lower run, but the threads are hidden.

## A mirror across the middle

Put a dab of paint on top of the sleeve near the left end. Imagine a mirror halfway along the sleeve, perpendicular to its axis. Viewed from the right end, the sleeve turns clockwise to draw the right-hand rod in from the left. Viewed from the side, the dab starts away from you. So does its image. Meanwhile the left pin moves right and its image moves left. The mirror gives the other half of the turnbuckle, **motion included**.

Now replace the mirror by a half-turn of the left assembly about a vertical axis through the middle. Again the left end lands on the right. This time the near side goes to the far side. The dab would start *towards* you. To make it follow the actual sleeve you have to reverse the copied motion. That reverses the pin travel a second time. Both pins go right.

William L. Burke gives a line segment a screw sense in [*Applied Differential Geometry*, p. 13, fig. 1.1](https://api.pageplace.de/preview/DT0400.9781316042830_A23888924/preview-9781316042830_A23888924.pdf#page=33), in his example of twisted vectors. The distinction shows up here at the tap. Turning a right-hand screw end for end preserves its hand. Its mirror image needs a hole cut with a left-hand tap. The comparison of the two fittings is ours.

## What the pins measure

Keep a single left-to-right axis. The span is the right pin's position minus the left pin's position. Its change is therefore the right pin's travel minus the left pin's travel, with rightward travel positive.

| Threads from left to right | Left pin relative to sleeve | Right pin relative to sleeve | Change in span |
| --- | ---: | ---: | ---: |
| Right, right | +1 mm | +1 mm | 0 mm |
| Right, left | +1 mm | −1 mm | −2 mm |

Hold the left pin still instead. Subtract 1 mm from both travels in the second row. The sleeve moves 1 mm left and the right pin moves **2 mm left**. Either way the pins finish 2 mm closer together.

The equal leads matter. Give the right end a lead of 1.25 mm. With two right-hand threads the span now grows by 0.25 mm per turn. With opposite hands it shrinks by 2.25 mm. So a change in length alone would be poor evidence for a left-hand thread.

The insert changes the distance between its attachment pins. The pitch of the ordinary chain links stays the same. How much tension follows depends on the slack and on what can stretch or move elsewhere in the machine.
