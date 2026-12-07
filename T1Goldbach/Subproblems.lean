import T1Goldbach.Spec

/-!
# T1Goldbach.Subproblems — Maintainer-Protected Subproblem Registry (DO NOT MODIFY IN PROOF PRs)

This file defines frozen, `sorry`-free subproblem propositions (`Prop`) approved by
maintainers for decomposition reductions (`Mx_reduce`) in `Deepmodeling-math/t1-goldbach`.

Security Policy (P1 Anti-Cheat):
- Proof and reduction PRs MUST NOT define ad-hoc subproblems in `T1Goldbach/Proofs/` and
  register them as reduction `children` in `roadmap.json`.
- Every `child` listed in `roadmap.json` under `milestones[*].reductions[*].children`
  must be pre-registered in `scripts/subproblems.json`, verified by SHA-256 in
  `scripts/spec_checksums.json`, and definitionally matched (`rfl`) in Lean 4 against
  this protected file (or an authorized upstream milestone target in `T1Goldbach/Spec.lean`).
- To propose new decomposition subproblems, open a dedicated proposal Issue / PR for
  maintainer review; once approved, maintainers add the subproblem here and regenerate
  `scripts/spec_checksums.json`.
-/

namespace T1Goldbach.Subproblems

/-- **M1.1 Subproblem (Forward Counting Direction)**: Positive `goldbachCount n` yields a Goldbach decomposition. -/
def M1_CountPosImpliesDecompProp : Prop :=
  ∀ n : ℕ, 0 < T1Goldbach.goldbachCount n → T1Goldbach.IsGoldbachDecomp n

/-- **M1.2 Subproblem (Reverse Counting Direction)**: A Goldbach decomposition implies `0 < goldbachCount n`. -/
def M1_DecompImpliesCountPosProp : Prop :=
  ∀ n : ℕ, T1Goldbach.IsGoldbachDecomp n → 0 < T1Goldbach.goldbachCount n

/-- **M3.1 Subproblem (Lower Bounded Interval)**: Every even integer `4 ≤ n ≤ 500` is a sum of two primes. -/
def M3_BoundedGoldbach_4_500Prop : Prop :=
  ∀ n : ℕ, 2 ∣ n → 4 ≤ n → n ≤ 500 → T1Goldbach.IsGoldbachDecomp n

/-- **M3.2 Subproblem (Upper Bounded Interval)**: Every even integer `502 ≤ n ≤ 1000` is a sum of two primes. -/
def M3_BoundedGoldbach_502_1000Prop : Prop :=
  ∀ n : ℕ, 2 ∣ n → 502 ≤ n → n ≤ 1000 → T1Goldbach.IsGoldbachDecomp n

/-- **M5.1 Subproblem (Unbounded Tail)**: Every even integer `n > 1000` is a sum of two primes. -/
def M5_GoldbachAbove1000Prop : Prop :=
  ∀ n : ℕ, 2 ∣ n → 1000 < n → T1Goldbach.IsGoldbachDecomp n

end T1Goldbach.Subproblems
