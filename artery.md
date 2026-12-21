# An artery forks

[Exemplia gratia](README.md) · [See the carotid bifurcation in Mazzi et al., figure 6](https://www.mdpi.com/2227-7390/9/7/720#fig6)

Suppose you want to count zeros of a vector field on an artery wall. On a rigid wall with a no-slip condition the blood velocity is zero everywhere on the wall. You cannot draw little circles isolating its zeros.

What can you measure instead? The blood exerts a tangential traction on the wall. Its two tangential components form the wall shear stress vector. Average that vector at each wall position over a heartbeat. A zero can result from cancellation during the beat. Averaging its magnitude would lose that information.

Mazzi and colleagues locate fixed points with the Poincaré index and study the curves leaving saddles in the cycle-averaged wall shear field of a patient-specific carotid model. The following count is a conditional prediction for an idealised vessel. It does not assume their clinical geometry meets the end conditions.

## One new branch costs one unit of index

Cut out a straight section of vessel. Its inner wall is a cylinder with two open ends. Cut out a Y junction instead. The inner wall now has three ends. Assume a smooth field with isolated zeros, nonzero and transverse to each cut ring. It can point either way through each ring, with a consistent sign of the transverse component all the way around that ring.

Cap each opening with a disk. In a collar you can continuously turn the field toward the radial direction without hitting zero. A radial field on a cap contributes one zero of index $+1$, whichever way it points. The capped surface is a sphere. Its index sum is 2.

| Wall | Index contributed by the caps | Index left on the vessel |
| --- | ---: | ---: |
| Straight tube | 2 | 0 |
| Y junction | 3 | −1 |

If the zeros are nondegenerate, the Y must have **one more saddle than positive-index zeros**. If someone shows you two positive-index zeros on this patch, look for three saddles. The straight tube permits a nowhere-vanishing field. It can also contain cancelling pairs.

A reviewer with the actual wall data should first check the three rings. If the field becomes tangent or vanishes there, measure its boundary winding or change the cuts before using this argument. The argument places no saddle at a particular anatomical landmark.

[Back to the same index on an ocean map](ocean.md#where-is-the-missing-saddle) · [Mazzi et al., methods and applications](https://doi.org/10.3390/math9070720)
