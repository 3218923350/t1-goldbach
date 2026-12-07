# T1Goldbach Roadmap — Goldbach Conjecture & Chen's Theorem (1 + 2)

| ID | Milestone | Target File | Depends On | Status |
|---|---|---|---|---|
| **M0** | Warmup Calibration (`4`, `6`, `Goldbach ⇒ Chen`, ternary shift) | `T1Goldbach/Proofs/Warmup.lean` | — | `DONE` |
| **M1** | Goldbach Counting Equivalence (`0 < goldbachCount n ↔ IsGoldbachDecomp n`) | `T1Goldbach/Proofs/M1_Counting.lean` | — | `OPEN` |
| **M2** | Binary ⇒ Ternary Goldbach Reduction | `T1Goldbach/Proofs/M2_BinaryToTernary.lean` | `M0` | `OPEN` |
| **M3** | Bounded Goldbach Verification (`4 ≤ n ≤ 1000`, kernel-verified without `native_decide`) | `T1Goldbach/Proofs/M3_Bounded1000.lean` | `M0` | `OPEN` |
| **M4** | Chen's Theorem (陈景润定理: linear sieve + Bombieri–Vinogradov + switching) | `T1Goldbach/Proofs/M4_ChenTheorem.lean` | `M1` | `OPEN` |
| **M5** | Strong Goldbach Conjecture (`∀ n ≥ 4 even, n = p + q`) | `T1Goldbach/Proofs/M5_MainTheorem.lean` | `M4` | `OPEN` |
