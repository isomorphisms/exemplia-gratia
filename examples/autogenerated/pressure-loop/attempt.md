# Can this velocity come from a pressure?

## Type sketch

At one latitude and depth, let the route be either a complete wet circle or an interval with two independently pressurised ends. Use the one-dimensional geostrophic equation for a fixed nonzero Coriolis parameter and constant reference density. Write q = p/(ρ₀ f), so dq/dx = v. A band records its width in km and signed mean northward speed in cm/s. Each band contributes 10 × width × speed in m²/s to the change in q. The widths and speeds below are invented. The bands can be unequal. All band arithmetic is integral.

- Input is a nonempty profile and a choice of route. Each band has strictly positive width.
- The primitive starts at an arbitrary zero and accumulates all contributions in order.
- The evidence required depends on the route and the profile. On the circle the total must be zero. On the cut, return the required difference in q between the two ends and a proof that it equals the integrated value.
- The intended decision has type (route : Route) → (profile : Profile) → Dec (Requirement route profile). No uncertainty estimate or data import. Only the report writes to stdout.

## Predictions made before implementation

Widths 2, 1, 1 and speeds −1, −2, 3 give levels 0, −20, −40, −10. Closure must fail. Between rock faces, the same evidence should imply a scaled endpoint difference of −10. Replacing 3 with 4 closes the profile despite nonzero local velocities. Adding a constant to every level cannot change the test. A rotated starting point cannot change it either.

Target the .idric frontend at isomorphisms/Idric 2bce7677f513d711875e978bd6f5ad28b9e54d58, the edric handoff and compiled host execution with Chez. The continuous one-dimensional sufficiency proof belongs in the accompanying derivation. There is no expectation that checking the sampled balance can prove the ocean is geostrophic.

## Checked behaviour

The Idriç compiler accepted [PressureLoop.idric](PressureLoop.idric), including the proof that the unbalanced profile cannot close. The same profile supplies an endpoint difference with equality evidence in the cut case. Rotation is checked here for one concrete permutation. No general rotation lemma or continuous ocean theorem is claimed.

Host execution gave

```text
southward   q = [0, -20, -40, -10]
circle   incompatible
cut      required change in q = -10
balanced   q = [0, -20, -40, 0]
circle   closes
cut      required change in q = 0
same loop, shifted start and datum   q = [100, 80, 110, 90]
circle   incompatible
cut      required change in q = -10
```

For each additional check, append the indicated declaration to a separate fresh copy of PressureLoop.idric. Each exited 1 for the intended reason, using the same compiler with `--check PressureLoop.idric`.

| Claim | Definition | Reason for rejection |
| --- | --- | --- |
| `false_closure : Requirement WetCircle PressureLoop.southward` | `false_closure = Refl` | 0 differs from −10 |
| `false_rejection : Requirement WetCircle PressureLoop.balanced → Void` | `false_rejection Refl impossible` | Closure is possible |
| `false_jump : Requirement BetweenRockFaces PressureLoop.southward` | `false_jump = (10 ** Refl)` | −10 differs from +10 |
| `null_span : Band` | `null_span = Across 0 1` | No proof of positive width |

## Reproduction

Host compiler [2bce7677f513d711875e978bd6f5ad28b9e54d58](https://github.com/isomorphisms/Idric/tree/2bce7677f513d711875e978bd6f5ad28b9e54d58), version 0.8.0-2bce7677f, with its private Chez runtime. The source SHA-256 was `1ded79902a48f17e104498302fc281cc67d4907015f8c50bd5fd2fb3c3a528fc`.

The following records use E for the absolute path to a bootstrapped checkout and T for a fresh output directory containing an empty bin directory. The working directory was the directory containing the source file. PATH began with the checkout's _/.tools/bin, CHEZ named its scheme executable, IDRIS2_PREFIX pointed to _/bootstrap-build and IDRIS2_PATH included the _/libs build/ttc directories for prelude, base, linear, network, contrib and test in that order. IDRIS2_CG was unset.

- `"$E/idris2" --check --build-dir "$T/check" PressureLoop.idric` passed.
- `"$E/_/edric" --emit-one-step PressureLoop.idric -o "$T/pressure.one-step"` reported core typecheck PASS.
- `"$E/idris2" --cg chez --build-dir "$T/objects" --output-dir "$T/bin" -o pressure-loop PressureLoop.idric` produced the host executable.
- `"$T/bin/pressure-loop"` produced the report above.

No fallback was needed. The mathematical quantity q is a pressure divided by a signed factor. Its change has the sign of the integrated northward velocity even in the southern hemisphere. A pressure change in pascals requires multiplication by ρ₀ f.

## Boundary of the implementation

The code starts from the supplied interpretation of the bands. It has no parser for oceanography prose. No language change was needed for these integer examples. To extend the physical use, the next test would supply widths, velocities and uncertainty bounds in named units and distinguish a residual interval that excludes zero from one containing zero. That requires a measurement model. The present exact test cannot justify a rejection of noisy observations.

[Read the continuous argument](../../../ocean.md#when-can-pressure-drive-the-return)
