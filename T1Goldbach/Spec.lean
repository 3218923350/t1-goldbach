import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Range

/-!
# T1Goldbach.Spec — Frozen Specification (DO NOT MODIFY IN PROOF PRs)

Target problem family: **Goldbach Conjecture, Ternary Goldbach, and Chen's Theorem (1 + 2)**.

This file contains ONLY `sorry`-free definitions and proposition types.
PRs proving milestones must live in `T1Goldbach/Proofs/` and MUST NOT modify this file.
-/

namespace T1Goldbach

/-- `n` admits a binary Goldbach decomposition `n = p + q` with `p, q` prime. -/
def IsGoldbachDecomp (n : ℕ) : Prop :=
  ∃ p q : ℕ, Nat.Prime p ∧ Nat.Prime q ∧ p + q = n

/-- `m` is an almost-prime `P₂`: either prime or a product of two primes. -/
def IsAlmostPrime2 (m : ℕ) : Prop :=
  Nat.Prime m ∨ ∃ p q : ℕ, Nat.Prime p ∧ Nat.Prime q ∧ m = p * q

/-- `n` admits a Chen `1 + 2` decomposition `n = p + m` with `p` prime and `m ∈ P₂`. -/
def IsChenDecomp (n : ℕ) : Prop :=
  ∃ p m : ℕ, Nat.Prime p ∧ IsAlmostPrime2 m ∧ p + m = n

/-- `n` admits a ternary Goldbach decomposition `n = p + q + r` with `p, q, r` prime. -/
def IsTernaryGoldbachDecomp (n : ℕ) : Prop :=
  ∃ p q r : ℕ, Nat.Prime p ∧ Nat.Prime q ∧ Nat.Prime r ∧ p + q + r = n

/-- Number of ordered prime pairs `(p, n - p)` summing to `n`. -/
open Classical in
noncomputable def goldbachCount (n : ℕ) : ℕ :=
  ((Finset.range (n + 1)).filter (fun p => Nat.Prime p ∧ Nat.Prime (n - p))).card

/-- **M1 Target Prop (Counting Equivalence)**: `0 < goldbachCount n ↔ IsGoldbachDecomp n`. -/
def M1_GoldbachCountPosIffProp : Prop :=
  ∀ n : ℕ, 0 < goldbachCount n ↔ IsGoldbachDecomp n

/-- **M2 Target Prop (Binary ⇒ Ternary Reduction)**: Strong Goldbach implies Weak (Ternary) Goldbach for all odd `m ≥ 7`. -/
def M2_BinaryImpliesTernaryProp : Prop :=
  (∀ n : ℕ, 2 ∣ n → 4 ≤ n → IsGoldbachDecomp n) →
  (∀ m : ℕ, m % 2 = 1 → 7 ≤ m → IsTernaryGoldbachDecomp m)

/-- **M3 Target Prop (Bounded Verification)**: Every even integer `4 ≤ n ≤ 1000` is a sum of two primes. -/
def M3_BoundedGoldbach1000Prop : Prop :=
  ∀ n : ℕ, 2 ∣ n → 4 ≤ n → n ≤ 1000 → IsGoldbachDecomp n

/-- **M4 Target Prop (Chen's Theorem / 陈景润定理)**: Every sufficiently large even integer is `p + P₂`. -/
def M4_ChenTheoremProp : Prop :=
  ∃ N₀ : ℕ, ∀ n : ℕ, 2 ∣ n → N₀ ≤ n → IsChenDecomp n

/-- **M5 Main Theorem Statement (Binary Goldbach Conjecture)**: Every even integer `n ≥ 4` is a sum of two primes. -/
def MainTheoremStatement : Prop :=
  ∀ n : ℕ, 2 ∣ n → 4 ≤ n → IsGoldbachDecomp n

end T1Goldbach
