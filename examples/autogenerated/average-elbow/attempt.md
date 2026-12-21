# Can the two elbow observations be averaged into a pose?

## Question and type sketch, before implementation

With the shoulder, wrist and two link lengths fixed, does the midpoint of two admissible elbow positions satisfy those same constraints? Can changing two inputs together make a pose possible when changing either one alone cannot?

- A Point has three whole coordinates in a common frame. Use a nonnegative grid for exact witnesses. The underlying geometry is Euclidean.
- A Reach specifies shoulder, wrist, upper arm length and forearm length.
- Fits : Reach → Point → Type. The two obligations are distance² from shoulder = upper length² and distance² from wrist = forearm length².
- A pose for r pairs a point e with evidence of Fits r e. A coordinate observation needs no such evidence.
- Deciding Fits may construct that evidence or report failure. Keep both squared distances so a rejected proposal remains inspectable. Do not infer that satisfying both constraints establishes joint mobility.

## Predictions

The shoulder is (0,0,0). With wrist (3,0,0) and lengths (5,4), (3,4,0) and (3,0,4) both fit. Their mean (3,2,2) gives squared distances 17 and 8, instead of 25 and 16. Changing wrist x from 3 to 6 together with forearm length from 4 to 5 preserves the first observed elbow. Each change alone invalidates it. Altering just the upper length must also fail. These are constructed inputs, independent of Faraway's data.

## Execution boundary

Target the Idriç .idric frontend at isomorphisms/Idric revision 2bce7677f513d711875e978bd6f5ad28b9e54d58. Check positive and rejected terms separately. Try edric --emit-one-step, and compile and run a small report with the host Chez backend. No device target, real-valued inversion, or automatic extraction from prose is assumed. Only the report may use output effects.

## Result

The [Idriç frontend](https://github.com/isomorphisms/Idric/tree/2bce7677f513d711875e978bd6f5ad28b9e54d58) checked [Elbow.idric](Elbow.idric), including the proof by impossibility. The compiled Chez program ran on the host. The report in [checks/report.txt](checks/report.txt) is its stdout. No fallback. The newer [5601ad3](https://github.com/isomorphisms/Idric/commit/5601ad395c852602f680c953903ddfb019b6ae7f) was inspected separately and was not built here. No portable backend or physical device was tested.

There are two dependencies. Answer selects a type from the question. Pose then pairs an elbow coordinate with evidence specific to the reach and coordinate. A second reach may admit the same point. The program retains the point, recomputes both equalities for the revised reach and returns a new dependent pair if they hold. It makes no claim that the point is the most likely posture.

The whole-number grid is a restriction on the examples. Certifying a mean by doubling avoids rounding. An input pair with a nonintegral mean would need a wider coordinate domain. The handwritten argument in [Elbow.html](../../../Elbow.html) handles real positions and the general variance identity. The program checks the two shortfalls of 8 and the squared separation of 32 on this pair. It does not read Faraway's data, infer a model from prose, or generate the article.

## Reproducing the check

Use the already bootstrapped Idriç checkout at revision 2bce7677f513d711875e978bd6f5ad28b9e54d58. The compiler identified itself as 0.8.0-2bce7677f. Its idris2.so SHA-256 was ddd950bb6a66b61b4ea3d252c531ca0d02817dbdaa9ef07f6c99f59fc7af9d71. The pinned Chez Scheme was 10.4.1.

These are command records. E stands for the absolute checkout path and T for a fresh absolute scratch directory with an empty bin subdirectory. The working directory was the absolute directory of Elbow.idric. The environment used the checkout's private _/.tools/bin first on PATH, CHEZ at that bin's scheme, IDRIS2_PREFIX at _/bootstrap-build and IDRIS2_PATH pointing to the checkout's _/libs/{prelude,base,linear,network,contrib,test}/build/ttc directories in that order. IDRIS2_CG was unset.

- `"$E/idris2" --check --build-dir "$T/final" Elbow.idric` exited 0.
- `"$E/_/edric" --emit-one-step Elbow.idric -o "$T/Elbow.one-step"` exited 0. [The first six lines](checks/emission.txt) record the source and emitted body digests.
- `"$E/idris2" --cg chez --build-dir "$T/chez" --output-dir "$T/bin" -o elbow Elbow.idric` exited 0.
- `"$T/bin/elbow"` exited 0.

The first typecheck of an earlier draft could not infer which projection to use in a type referring to unqualified lowercase first_pose and second_pose. The frontend warned it would bind fresh variables. Qualifying the references with Elbow resolved the ambiguity.

## Independent declarations

For each check, form a separate copy named Elbow.idric with a blank line and the matching checks/*.term appended. In that copy's own fresh directory, run `"$E/idris2" --check Elbow.idric`. The sibling .log files show the compiler responses. A rejected test counts only for a type mismatch in the appended claim.

| Appended claim | Expected reason | Exit |
| --- | --- | --- |
| valid | Both original lengths agree | 0 |
| revised | Both new lengths agree | 0 |
| wrong-upper | Only the shoulder equality fails | 1 |
| wrong-lower | Only the wrist equality fails | 1 |
| wrong-mean | The mean cannot satisfy the original arm | 1 |
| wrong-wrist | Wrist moved alone | 1 |
| bad-pair | Both inputs changed, with incompatible values | 1 |
| reuse-old-proof | A pose for the original reach supplied as a pose for the revised one | 1 |

## What remains for reify

The [unmodified sketch](https://github.com/walnut-burgundy/reify/blob/0163a846e4b71d6495deb857447512001ced5197/docs/examples/coupled-substitution.idric) is explicitly provisional. Running `"$E/idris2" --check --build-dir "$T/final_reify" coupled-substitution.idric` in a fresh directory exited 1 at the ↦ constructor, line 5. [Diagnostic](checks/reify.log). Neither replacement ran.

I ran the [repository regression](https://github.com/walnut-burgundy/reify/blob/0163a846e4b71d6495deb857447512001ced5197/tests/check_coupled_substitution.sh) on the unchanged input and on a temporary copy missing the right-hand replacement. It reported success on both. [Diff and results](checks/reify-controls.txt). The test reads source fragments and exercises a plain sed comparison. It cannot tell if the paired edit executes. The experiment in Elbow.idric is independent of that repository.

The elbow case needs no frontend extension. For the existing sketch, first give the pair a named, accepted constructor and test actual output for both matches, either missing match and a swap. Require the single-edit mutant to fail. For the next [change of interpretation](https://github.com/walnut-burgundy/reify/issues/18), retain a binding for the original observation and recheck the revised relationship. The two revised pairs (6,5) and (7,5) must give different verdicts although both change two inputs. The [reverse translation](https://github.com/walnut-burgundy/reify/issues/13) still needs someone to say which things are fixed and which question the result must answer.
