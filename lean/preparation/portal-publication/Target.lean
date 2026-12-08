import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.Polynomial.Degree.Domain
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Dynamics.PeriodicPts.Defs
import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure

open Function Polynomial

/-- The universal positive answer to Asgarli–Ghioca Question 9.9. -/
def wishpool_target_prop : Prop :=
  ∀ (p : ℕ) [Fact p.Prime],
    ∀ (g : (AlgebraicClosure (ZMod p))[X]),
      2 ≤ g.natDegree →
      (¬ ∀ x y : AlgebraicClosure (ZMod p), g.eval (x + y) = g.eval x + g.eval y) →
      ∀ α₁ α₂ β : AlgebraicClosure (ZMod p),
        Set.Infinite {parameter : AlgebraicClosure (ZMod p) |
          ∃ m n : ℕ, 0 < m ∧ 0 < n ∧
            (fun z => g.eval z + parameter)^[m] α₁ = β ∧
            (fun z => g.eval z + parameter)^[n] α₂ = β}
