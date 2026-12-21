# The same permutation every time

[Exemplia gratia](README.md) · [Look at the dye first, figure 2](https://people.clas.ufl.edu/boyland/files/stir.pdf#page=5)

Boyland, Aref and Stremler put three stirring rods in a cylinder of glycerol. Exchange the two rods on the right by turning them half a revolution around their midpoint. Now exchange the two rods on the left. Repeat. The rods move slowly enough for the fluid motion to die away between exchanges.

In the first experiment both exchanges go clockwise. In the second experiment reverse the sense of the left exchange. Label each rod. Photograph the apparatus from below after every step. Cover the dye in the pictures. **There is no way to tell which experiment is which from the rod positions alone.**

Uncover the dye. The second protocol produces much more stretching and much finer layers. Both experiments show chaotic advection.

## What did the permutation forget?

The two ways to exchange a pair trace different paths. A loop of material drawn around one rod has to move out of the way of the others. The part of its history erased by a transposition is exactly what the dye records.

If you follow the little loops around individual rods in first homology of the punctured disk, they just get permuted. The braid retains the path of the exchange. One can also make the distinction visible to **ordinary homology on a different surface**.

Treat the three rods and the outer boundary as four marked points on a sphere. Take the two-sheeted cover branched at those four points. Its Euler characteristic is $2\cdot 2-4=0$. It is a torus. Two independent winding numbers now suffice to distinguish the actions in this experiment.

In the conventions of [appendix A, pp. 299–302](https://people.clas.ufl.edu/boyland/files/stir.pdf#page=26), the two-step actions on those winding numbers have matrices

$$
LR=\begin{pmatrix}0&-1\\1&1\end{pmatrix},
\qquad
L^{-1}R=\begin{pmatrix}2&1\\1&1\end{pmatrix}.
$$

Try the winding vector $(1,0)$. After three periods the first matrix gives $(-1,0)$ and after six it returns to $(1,0)$. The second gives $(2,1)$, $(5,3)$, $(13,8)$ after one, two and three periods. This calculation takes the paths of the rods as input. It needs no viscosity or velocity grid.

## Back in the cylinder

The second matrix has determinant 1 and trace 3. Its larger eigenvalue is $(3+\sqrt 5)/2$. For the effectively two-dimensional model the braid is pseudo-Anosov. Its topology forces exponential stretching of essential material curves, with this dilatation per two exchanges. The first braid has finite order modulo boundary twists. It imposes no comparable positive lower bound on entropy. Actual stirring can still be chaotic, as it was in the photographs.

That eigenvalue is a constraint on asymptotic stretching. Using it as a measured ratio of dye lengths at each photograph would ignore diffusion, three-dimensional motion and the particular line traced.

The torus here came from a branched cover. The [ocean torus](ocean.md#where-did-the-other-cycle-go) came from reflection in the coasts. In both cases $b_1=2$. The effect on the glycerol comes from what the motion **does** to those two coordinates. No holomorphicity of the stirring map is required.

P. L. Boyland, H. Aref and M. A. Stremler, [*Topological fluid mechanics of stirring*](https://people.clas.ufl.edu/boyland/files/stir.pdf), Journal of Fluid Mechanics 403 (2000), 277–304, especially §1, figure 2, §5 and appendix A.

[Next, an artery forks](artery.md)
