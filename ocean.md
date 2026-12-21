# What does topology say about the ocean conveyor?

[Exemplia gratia](README.md) · [Myles Allen, Gresham College, 31 January 2023](https://www.gresham.ac.uk/watch-now/ocean-zero) · [Daniel Litt, second Bott lecture, Harvard, 21 October 2026](https://cmsa.fas.harvard.edu/event/bott20262/)

Allen's [objection to the animation, page 3](https://www.gresham.ac.uk/sites/default/files/transcript/2023-01-31-1800_Allen-T.pdf#page=3) is a good place to start. He describes concentrated deep-water formation and a much more diffuse ascent. In a steady closed volume beneath a horizontal surface, with no other sources or losses, the amount going down must balance the amount coming up. A hundred metres per year over one unit of area can balance one metre per year over a hundred units. Those are illustrative rates. Conservation alone says nothing about the number of sites on either side.

So what *does* count sites? First specify what the instrument measures.

## Where does the current stop?

Imagine a planet covered entirely by water, with a spherical floor. At a fixed instant, set an instrument to report east–west and north–south velocity at one interior depth. These two components describe a tangent vector field on a sphere. Even where the compass frame breaks down at the poles, the vector itself makes sense.

A continuous field of this kind must vanish somewhere. For a smooth field with isolated zeros, [Poincaré–Hopf](https://pi.math.cornell.edu/~ckfok/Fun_with_spheres.pdf#page=21) says

$$
\sum_p \operatorname{ind}_p(u_\mathrm{horizontal})=\chi(S^2)=2.
$$

Go round a little circle about the zero, comparing arrows in a smooth local frame. How many turns did the arrow make? Both a converging pattern and a diverging one contribute $+1$. A simple saddle contributes $-1$. If all zeros are nondegenerate there must be two more positive-index points than saddles. The index alone cannot tell whether the water at a horizontal zero is rising or sinking.

**Switch on the vertical channel.** The horizontal zeros need not be places where a water parcel stops. Here is an entire incompressible overturning flow in which *no interior parcel ever stops*.

### A conveyor you can check by hand

Let $a<r<b$ be the wet spherical shell, $\lambda$ longitude and $s=\sin(\mathrm{latitude})$. Use a vertical coordinate $h=(r^3-a^3)/(b^3-a^3)$ running from 0 at the floor to 1 at the surface. In these coordinates equal boxes have equal volume, because $r^2\,dr$ is a constant times $dh$. Choose units of time and set

$$
\dot\lambda=\omega,\qquad
\dot s=(1-s^2)(2h-1),\qquad
\dot h=-2s\,h(1-h),\qquad \omega\ne0.
$$

- Above mid-depth the water moves north. Below it the water moves south. In the northern hemisphere it descends and in the southern hemisphere it rises.
- The two derivatives $\partial_s\dot s$ and $\partial_h\dot h$ cancel. The longitude term is constant. Volume is conserved and no water crosses the top or bottom.
- Off the polar axis the water always has an eastward component if $\omega>0$. At the poles the horizontal velocity vanishes, while $\dot h=\mp2h(1-h)$ stays nonzero in the interior. In ordinary space the longitude term is a rotation and the meridional term is proportional to the surface gradient of $s$. Both are smooth at the poles.

Now stop the eastward rotation by setting $\omega=0$. At the equator halfway up the shell, a whole ring of water stands still. Turn the rotation back on and it moves. **The meridional overturning diagram is identical in the two experiments.** It discarded the coordinate in which the answer changed.

### How much of the ocean can be rising?

There is a simple way to change where the water sinks. Keep $\dot\lambda=\omega\ne0$ and use

$
\dot s=F(s)(2h-1),\qquad
\dot h=F'(s)h(1-h).
$

The same cancellation still conserves volume. First take $F(s)=1-s^2$ as above. Half of every interior level is sinking. Now choose

$
F(s)=(1-s^2)\exp\!\left(\frac{40}{9}(s-1)\right).
$

The derivative changes sign at $s=4/5$, because its sign is that of $40(1-s^2)-18s$. Water sinks only north of about $53.1^\circ$ N. On a sphere, area is uniform in $s$, so that cap occupies **10%** of the level. The remaining **90%** rises. The net vertical flux is still zero since $F(1)=F(-1)=0$. The mean descent speed over the sinking cap must therefore be nine times the mean ascent speed elsewhere.

![Two calculated meridional sections. The first has equal areas of ascent and descent. In the second, descent occupies just the northernmost tenth of the area.](overturning.svg)

You can draw these curves without solving the equations. Differentiate $F(s)h(1-h)$ along the flow and the two terms cancel. Each drawn curve is a level set of that product. The contours use 0.5%, 8%, 32%, 65% and 90% of each panel's maximum. Dividing each $F$ by its own maximum would even make the total descending volume per unit time equal in the two models, leaving the area fractions and curves unchanged.

Both flows have the same two horizontal zeros with the same indices, and neither has an interior three-dimensional zero. Allen's asymmetry is perfectly compatible with the topology. The percentages describe the constructed flows alone.

On the two bounding spheres these examples also have polar zeros of the full velocity. Earth's continents, shelves and islands cut actual depth surfaces into regions with boundaries. Applying the sphere count after filling the land with zeros would introduce whole regions of zeros.

## Where is the missing saddle?

An Atlantic overturning plot has latitude on one axis and depth on the other. [Kanzow et al., equation 1 and figure 1](https://www.aoml.noaa.gov/phod/docs/2010_Kanzow_etal_JClimate.pdf#page=2) use the northward velocity $v$, integrated across the basin and from a chosen elevation up to the surface. In their sign convention,

$$
\Psi(y,z)=\int_z^0\int_{x_W}^{x_E} v(x,y,\zeta)\,dx\,d\zeta .
$$

Freeze the time or averaging interval. Draw one **simple closed regular contour** on that plot. Check that it bounds a disk of valid, smooth data with no gaps. Follow the tangent arrows $(-\partial_z\Psi,\partial_y\Psi)$ round the contour. They turn once when the contour is traversed counterclockwise. Each interior maximum or minimum contributes $+1$ and each ordinary saddle $-1$.

If every critical point inside is nondegenerate,

$$
\#\text{maxima}+\#\text{minima}-\#\text{saddles}=1.
$$

**If that one contour contains exactly two extrema, find the saddle.** Near it the contours change their connections. Failure to see one gives a reason to inspect the mask, smoothing, resolution or the claim that the contour closes. A maximum over depth at *one latitude* need not be a critical point on the two-dimensional map. There is no assertion here that the two cells in the published figure share such a contour.

A critical point describes derivatives of an integrated transport. Strong local currents may cancel in the integral. Multiplying every transport by any positive constant preserves the index pattern, even if the overturning becomes very weak.

Oceanographers have used this count explicitly. In [Berloff, McWilliams & Bracco, appendix, equation A1](https://www.ma.imperial.ac.uk/~pberloff/berloff_et_al_JPO_2002.pdf#page=31), the object is an idealised wind-driven double gyre. Two boundary saddles change the formula to $C-S-2/2=1$. Seven centres then require five interior saddles. The authors report those maxima. Their boundary term is exactly the detail lost by just calling the ocean a sphere.

## When can pressure drive the return?

Move to the Southern Ocean. The wind drives a net northward surface transport there. Could a southward geostrophic flow along the same latitude return the water at some chosen depth?

Take a level, constant-latitude circuit that is wet all the way around. Let $x$ increase eastward and $v_g$ be the **northward** geostrophic velocity. In Boussinesq geostrophic balance, with reference density $\rho_0$ and fixed nonzero Coriolis parameter $f$,

$$
\rho_0 f v_g=\frac{\partial p}{\partial x}.
$$

Accumulate the predicted changes in pressure as you go east. When you return to the first instrument, it has to have the same pressure in the same snapshot.

$$
\rho_0 f\oint v_g\,dx=\oint dp=0.
$$

That rules out a net geostrophic return across this latitude at this depth. There can be strong southward flow in one sector, provided northward flow elsewhere cancels it. A contribution outside geostrophic balance remains possible.

**The first Betti number counts exactly what must be checked here.** On this circle $b_1=1$. A proposed smooth $v_g$ gives a one-form $\rho_0 f v_g\,dx$. In one dimension it is automatically closed. There is just one independent obstruction to writing it as $dp$, its integral around the circle. If that integral vanishes, integrate from a base point. The result closes and gives a pressure on the circle, unique up to a constant. This is sufficient for this one pressure equation alone.

Lower the instruments until rock interrupts the latitude. On a wet interval the same integral gives $p_\mathrm{east}-p_\mathrm{west}$. Rock can support different pressures at the two faces. A geostrophic return is now possible. It still takes observations to show whether it occurs. With several wet intervals, add their endpoint differences. A detour at a different latitude changes $f$ and the direction of the section.

See [Jörn Callies, §3.1, equations 3.4–3.5](https://jcallies.com/wp-content/uploads/2024/03/notes-131.pdf#page=34) for the physical argument and the alternatives involving deep topography or ageostrophic flow. This calculation concerns **north–south flow across** a latitude circle. The strong **eastward current along** the channel is a different measurement.

### Keep the readings and change the route

For a small arithmetic example take three bands of relative widths 2, 1 and 1. Use widths in kilometres and mean northward speeds in centimetres per second for the calculation. The miniature distances keep the sums legible. Let $q=p/(\rho_0 f)$, measured relative to the first point.

| Speeds | Successive $q$ in m²/s | Same point at both ends | Different rock faces |
| --- | --- | --- | --- |
| −1, −2, +3 | 0, −20, −40, −10 | Impossible | Requires a change of −10 |
| −1, −2, +4 | 0, −20, −40, 0 | Possible | Requires equal endpoint pressures |

The first three speeds sum to zero. Using that fact to accept the loop would be wrong. The first instrument represents twice as much distance. The pressure equation forces you to ask how the observations were spaced.

[PressureLoop.idric](examples/autogenerated/pressure-loop/PressureLoop.idric) takes the route and the observations as inputs. In the circle case it asks for evidence of closure. On an interval it returns the endpoint difference with evidence for the value. [Checked examples and controls](examples/autogenerated/pressure-loop/attempt.md). Real readings also require error bounds and a physically justified split into geostrophic and other velocities.

## Where did the other cycle go?

[Daniel Litt's example](https://youtu.be/omiABcfwcsA) starts with a smooth projective complex variety. In degree one,

$$
H^1(X;\mathbb C)=H^{1,0}(X)\oplus H^{0,1}(X),
\qquad H^{0,1}=\overline{H^{1,0}}.
$$

Conjugation pairs equal dimensions, so $b_1=2h^{1,0}$. The [same pairing works in odd degrees on compact Kähler manifolds](https://www2.math.uni-wuppertal.de/~ruelling/GRK-SpecialLecture-deRham/lecture5-hodge-decomposition.pdf#page=3). Merely having differential equations for ocean motion gives us no such structure.

Idealise the open channel around Antarctica as a periodic strip with two impermeable coasts. Its surface is an annulus with $b_1=1$. Cut across it from one coast to the other. That crossing is open. Its endpoints matter.

![An eastward circuit and a south-to-north section in the channel. The return leg through a mirror copy closes the section on a torus.](channel.svg)

Glue a reflected copy of the strip to the original along both coasts. The resulting [Schottky double](https://link.springer.com/article/10.1007/s00332-022-09822-9) is a torus. In the flat model, take $x$ modulo $L$ and $y$ modulo $2W$. With $z=x+iy$ this is a complex elliptic curve, precisely a space to which the parity argument applies.

- One loop travels the long way around Antarctica.
- The other runs from one coast to the other and returns through the reflected strip. These loops meet once transversely.

The real classes $dx,dy$ give a basis. The two complex summands are spanned by $dx+i\,dy$ and $dx-i\,dy$. **The two sailing directions are real coordinates. Each complex summand uses both.** On returning to the physical strip, the second loop leaves a coast-to-coast measuring section. There is no prediction of a second ocean current.

### What the crossing measures

Suppose the depth-integrated horizontal volume transport $U=(U_x,U_y)$ has zero divergence and no flow through either coast. Define the flux form

$$
\alpha=U_x\,dy-U_y\,dx,\qquad
d\alpha=(\partial_x U_x+\partial_y U_y)\,dx\wedge dy=0.
$$

Its restriction to each coast vanishes. Integrating $\alpha$ along an oriented coast-to-coast section measures net transport across that section. Join two such cuts by bits of coast. Stokes' theorem says the difference of their transports is zero. The ideal hypotheses give a reason why two surveys should agree.

Here the complementary objects in the actual channel are an ordinary loop and a relative crossing. More precisely, the perfect pairing uses $H^1(A)$ and $H^1(A,\partial A)$, each one-dimensional over the reals. The loop generates ordinary homology and the crossing generates relative homology. For a uniform transport $U=(Q/W,0)$ the form is $(Q/W)\,dy$. It is exact on the ordinary strip, yet its integral across the strip is $Q$. Its primitive has different values on the two coasts when $Q\ne0$, so it is nontrivial in relative cohomology. Forget the boundary and you lose the measurement.

See [Gustafsson, §9, the curves on the double](https://doi.org/10.1007/s00332-022-09822-9) and [Kessler & Cravatte, §3.1, island streamfunctions](https://doi.org/10.1002/2013JC009117). The channel construction is our application of these ideas. It deliberately simplifies the geography of the Southern Ocean.

## What if two ships disagree?

The DRAKE and cDrake programmes estimated **141 and 173.3 sverdrups** through Drake Passage. The difference is 32.3 million cubic metres per second. These were separate observational estimates. The two sections did not measure a complete common instantaneous field.

[Xu et al. (2020), §§3.3 and 4](https://doi.org/10.1029/2020JC016365) compared both arrays with a high-resolution model. They found evidence that cDrake undersampled a deep recirculation southwest of the Shackleton Fracture Zone. Missing a westward current can make an eastward total too large. They also found that the DRAKE estimate missed some near-surface eastward transport.

The topological calculation gives a reason to compare the sections. It cannot decide which mooring missed what. That requires the geometry of the ridge, the sampling and the data. For a real control volume one must also account for storage, any lateral leakage and surface sources. The eastward Drake transport is distinct from the strength of the Atlantic overturning.

[Continue to three stirring rods](stirring.md) · [Try the index on a branching artery](artery.md)
