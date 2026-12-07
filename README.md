# Deepmodeling-math/t1-goldbach (T1 — Analytic Number Theory)

> **Formal Math Collaboration Arena · Track T1**
> Modular Lean 4 (`v4.36.0` + Mathlib `v4.36.0`) repository for the **Goldbach Conjecture & Chen's Theorem (陈景润定理 1+2)**.
> Live Arena Leaderboard: **https://math.verifytask.cn**

## Architecture & Rules
- **`T1Goldbach/Spec.lean`** & **`T1Goldbach/Suggested.lean`**: Frozen problem definitions and target signatures (SHA-256 locked by `scripts/spec_checksums.json`). **Never modify in proof PRs.**
- **`T1Goldbach/Proofs/*.lean`**: Verified, `0-sorry` proof modules imported by `T1Goldbach.lean`.
- **CI Gates (`.github/workflows/ci.yml`)**:
  1. Static anti-cheat guard (`sorry`, `admit`, `axiom`, `unsafe`, `native_decide`, `bv_decide`, metaprogramming, blanket `import Mathlib` all forbidden).
  2. Spec immutability check (SHA-256 manifest + git diff against `origin/main`).
  3. Full Lean 4 kernel build (`lake build T1Goldbach`) + `#print axioms` whitelist (`propext`, `Classical.choice`, `Quot.sound`).

## Quick Start
```bash
git clone https://github.com/Deepmodeling-math/t1-goldbach.git
cd t1-goldbach
lake exe cache get
lake build T1Goldbach
python3 scripts/verify_pr.py --mode full --require-lean
```
