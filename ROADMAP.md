# T1Goldbach Roadmap — Goldbach Conjecture & Chen's Theorem (1 + 2)

| ID | Milestone | Target File | Target Prop (`T1Goldbach.Spec`) | Proof Decl (`T1Goldbach.Proofs`) | Reduction Decl | Depends On | Status |
|---|---|---|---|---|---|---|---|
| **M0** | Warmup Calibration (`4`, `6`, `Goldbach ⇒ Chen`, ternary shift) | `T1Goldbach/Proofs/Warmup.lean` | Warmup props | `goldbach_four`, `goldbach_six`, `goldbach_implies_chen`, `goldbach_shift_ternary` | — | — | `DONE` |
| **M1** | Goldbach Counting Equivalence (`0 < goldbachCount n ↔ IsGoldbachDecomp n`) | `T1Goldbach/Proofs/M1_Counting.lean` | `T1Goldbach.M1_GoldbachCountPosIffProp` | `m1_goldbach_count_pos_iff` (or `m1`) | `M1_reduce` | — | `OPEN` |
| **M2** | Binary ⇒ Ternary Goldbach Reduction | `T1Goldbach/Proofs/M2_BinaryToTernary.lean` | `T1Goldbach.M2_BinaryImpliesTernaryProp` | `m2_binary_implies_ternary` (or `m2`) | `M2_reduce` | `M0` | `OPEN` |
| **M3** | Bounded Goldbach Verification (`4 ≤ n ≤ 1000`, kernel-verified without `native_decide`) | `T1Goldbach/Proofs/M3_Bounded1000.lean` | `T1Goldbach.M3_BoundedGoldbach1000Prop` | `m3_bounded_goldbach_1000` (or `m3`) | `M3_reduce` | `M0` | `OPEN` |
| **M4** | Chen's Theorem (陈景润定理: linear sieve + Bombieri–Vinogradov + switching) | `T1Goldbach/Proofs/M4_ChenTheorem.lean` | `T1Goldbach.M4_ChenTheoremProp` | `m4_chen_theorem` (or `m4`) | `M4_reduce` | `M1` | `OPEN` |
| **M5** | Strong Goldbach Conjecture (`∀ n ≥ 4 even, n = p + q`) | `T1Goldbach/Proofs/M5_MainTheorem.lean` | `T1Goldbach.MainTheoremStatement` | `m5_strong_goldbach` (or `m5`) | `M5_reduce` | `M4` | `OPEN` |

## Milestone Binding & Decomposition Protocol

1. **Direct Milestone Proof**: Implement the canonical proof declaration in `T1Goldbach/Proofs/<Target>.lean`. CI automatically compiles `example : <TargetProp> := <ProofDecl>` and checks `#print axioms` ⊆ `{propext, Classical.choice, Quot.sound}`.
2. **Problem Decomposition / Reduction (`Mx_reduce`)**: To decompose a milestone `Mx` into sub-problems without `sorry` or custom axioms, use **maintainer-registered sub-problem propositions** from the protected registry `T1Goldbach/Subproblems.lean` + `scripts/subproblems.json` (or authorized upstream `T1Goldbach/Spec.lean` targets):
   ```lean
   import T1Goldbach.Spec
   import T1Goldbach.Subproblems

   namespace T1Goldbach.Proofs
   theorem M3_reduce :
       T1Goldbach.Subproblems.M3_BoundedGoldbach_4_500Prop →
       T1Goldbach.Subproblems.M3_BoundedGoldbach_502_1000Prop →
       T1Goldbach.M3_BoundedGoldbach1000Prop := by
     ...
   end T1Goldbach.Proofs
   ```
   and register its non-empty `children` list in `roadmap.json` under the milestone's `reductions` field:
   ```json
   "reductions": [
     {
       "decl": "T1Goldbach.Proofs.M3_reduce",
       "children": [
         "T1Goldbach.Subproblems.M3_BoundedGoldbach_4_500Prop",
         "T1Goldbach.Subproblems.M3_BoundedGoldbach_502_1000Prop"
       ]
     }
   ]
   ```
   **P1 Anti-Cheat Policy**: Proof/reduction PRs MUST NOT define ad-hoc or wrapped sub-problem `Prop`s in `T1Goldbach/Proofs/` and list them as reduction `children`. Every child must be pre-registered in `scripts/subproblems.json` (SHA-256 locked in `scripts/spec_checksums.json`) and definitionally verified (`rfl`) in Lean 4 against `T1Goldbach/Subproblems.lean` (or `T1Goldbach/Spec.lean`). To propose new sub-problems, open an Issue or proposal PR for maintainer review and checksum registration.
3. **Protected Infrastructure**: Proof PRs may only add/edit files under `T1Goldbach/Proofs/` (and status/reductions in `roadmap.json`). Do NOT modify `T1Goldbach.lean`, `T1Goldbach/Spec.lean`, `T1Goldbach/Subproblems.lean`, `T1Goldbach/Suggested.lean`, `scripts/` (including `scripts/subproblems.json`), `.github/`, `lakefile.toml`, `lean-toolchain`, or `lake-manifest.json`.
