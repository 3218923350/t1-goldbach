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
2. **Problem Decomposition / Reduction (`Mx_reduce`)**: To decompose a milestone `Mx` into sub-problems without `sorry` or custom axioms, define named sub-problem propositions (`Prop`) in `T1Goldbach/Proofs/`, prove:
   ```lean
   def M3_Sub1Prop : Prop := ...
   def M3_Sub2Prop : Prop := ...
   theorem M3_reduce : M3_Sub1Prop → M3_Sub2Prop → T1Goldbach.M3_BoundedGoldbach1000Prop := by
     ...
   ```
   and register its non-empty `children` list in `roadmap.json` under the milestone's `reductions` field:
   ```json
   "reductions": [
     {"decl": "T1Goldbach.Proofs.M3_reduce", "children": ["T1Goldbach.Proofs.M3_Sub1Prop", "T1Goldbach.Proofs.M3_Sub2Prop"]}
   ]
   ```
   CI verifies the **exact type** `example : (C1) → (C2) → ... → (<TargetProp>) := <Mx_reduce>`, rejects empty `children`, `Target` itself (or aliases/wrappers), and `False` (or trivially refutable sub-problems), and enforces 0 `sorry` / standard axioms only. A reduction keeps the milestone open for sub-problem proofs until the direct proof closes `<TargetProp>`.
3. **Protected Infrastructure**: Proof PRs may only add/edit files under `T1Goldbach/Proofs/`. Do NOT modify `T1Goldbach.lean`, `T1Goldbach/Spec.lean`, `T1Goldbach/Suggested.lean`, `scripts/`, `.github/`, `lakefile.toml`, `lean-toolchain`, or `lake-manifest.json`.
