import T1Goldbach.Spec

/-!
# T1Goldbach.Proofs.M1_Counting

The filtered pair count is positive exactly when a Goldbach decomposition exists.
-/

namespace T1Goldbach.Proofs

open Classical in
theorem m1_goldbach_count_pos_iff : M1_GoldbachCountPosIffProp := by
  intro n
  constructor
  · intro h
    rw [goldbachCount, Finset.card_pos] at h
    rcases h with ⟨p, hp⟩
    rw [Finset.mem_filter] at hp
    rcases hp with ⟨hp_range, hp, hn_sub⟩
    refine ⟨p, n - p, hp, hn_sub, ?_⟩
    exact Nat.add_sub_cancel' (Nat.le_of_lt_succ (Finset.mem_range.mp hp_range))
  · rintro ⟨p, q, hp, hq, rfl⟩
    rw [goldbachCount, Finset.card_pos]
    refine ⟨p, Finset.mem_filter.mpr ⟨?_, hp, ?_⟩⟩
    · exact Finset.mem_range.mpr (Nat.lt_succ_of_le (Nat.le.intro rfl))
    · simpa using hq

end T1Goldbach.Proofs
