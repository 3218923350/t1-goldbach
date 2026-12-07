import T1Goldbach.Spec

/-!
# T1Goldbach.Proofs.Warmup — Verified Calibration Lemmas (0 `sorry`)

Initial verified lemmas confirming `lake build T1Goldbach` and the CI axiom whitelist end-to-end.
-/

namespace T1Goldbach.Proofs

/-- `4 = 2 + 2` is a Goldbach decomposition. -/
theorem goldbach_four : IsGoldbachDecomp 4 :=
  ⟨2, 2, Nat.prime_two, Nat.prime_two, rfl⟩

/-- `6 = 3 + 3` is a Goldbach decomposition. -/
theorem goldbach_six : IsGoldbachDecomp 6 :=
  ⟨3, 3, Nat.prime_three, Nat.prime_three, rfl⟩

/-- Every Goldbach decomposition is automatically a Chen `1 + 2` decomposition. -/
theorem goldbach_implies_chen (n : ℕ) (h : IsGoldbachDecomp n) : IsChenDecomp n := by
  rcases h with ⟨p, q, hp, hq, hsum⟩
  exact ⟨p, q, hp, Or.inl hq, hsum⟩

/-- Shifting a binary Goldbach decomposition by `3` yields a ternary Goldbach decomposition. -/
theorem goldbach_shift_ternary (n : ℕ) (h : IsGoldbachDecomp n) :
    IsTernaryGoldbachDecomp (n + 3) := by
  rcases h with ⟨p, q, hp, hq, hsum⟩
  exact ⟨p, q, 3, hp, hq, Nat.prime_three, by rw [hsum]⟩

end T1Goldbach.Proofs
