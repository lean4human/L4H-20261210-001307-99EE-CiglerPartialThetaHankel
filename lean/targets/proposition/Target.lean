import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Algebra.Polynomial.Degree.Defs
import Mathlib.Algebra.Polynomial.Eval.Defs

open Polynomial

/-- The coefficient `a(s, q)`. -/
noncomputable def CiglerPartialThetaHankel.coeffA (s : ℤ) : ℤ[X] := if 0 ≤ s then X ^ s.toNat.choose 2 else 0

/-- The Hankel determinant `D_{-m,N}(q)`. -/
noncomputable def CiglerPartialThetaHankel.hankel (m N : ℕ) : ℤ[X] :=
  (Matrix.of fun i j : Fin N => CiglerPartialThetaHankel.coeffA
    (-(m : ℤ) + (i : ℕ) + (j : ℕ))).det

/-- The Conjecture: for all `m, n`, `D_{0,n+1} ≠ 0` (so that (2) determines `r_{m,n}`), and the
    `r_{m,n}` of (2) is a monic integer polynomial with the stated degree and values. -/
def wishpool_target_prop : Prop :=
  ∀ m n : ℕ, CiglerPartialThetaHankel.hankel 0 (n + 1) ≠ 0 ∧
    ∃ r : ℤ[X],
      CiglerPartialThetaHankel.hankel m (n + m + 1) =
          (-1) ^ (m + 1).choose 2 * r * X ^ (m * n.choose 2) *
            CiglerPartialThetaHankel.hankel 0 (n + 1) ∧
        r.Monic ∧ r.natDegree = m * n * (n + m + 2) / 2 ∧ r.eval 1 = 1 ∧
        r.eval 0 = (-1) ^ (m * n)
