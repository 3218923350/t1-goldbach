import T1Goldbach.Spec
import T1Goldbach.Subproblems
import T1Goldbach.Proofs.Warmup

/-!
# T1Goldbach: Goldbach Conjecture & Chen's Theorem Modular Lemma Tree (T1)

Root module of the verified library.
Only `T1Goldbach.Spec` (frozen, `sorry`-free definitions and theorem propositions),
`T1Goldbach.Subproblems` (maintainer-protected decomposition subproblems), and
verified `sorry`-free modules under `T1Goldbach.Proofs.*` may be imported here.
`T1Goldbach.Suggested` is intentionally NOT imported so `lake build T1Goldbach` stays 0-`sorry`.
-/
