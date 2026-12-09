import Mathlib.Analysis.CStarAlgebra.CompletelyPositiveMap
import Mathlib.Analysis.CStarAlgebra.CStarMatrix
import Mathlib.Analysis.Matrix.Order

open scoped BigOperators CStarAlgebra ComplexOrder MatrixOrder

/-- The trace of the positive part of `ρ - γ • σ`. -/
noncomputable def HircheConditionalHockeyStick.divergence {n : Type} [Fintype n] [DecidableEq n]
    (γ : ℝ) (ρ σ : Matrix n n ℂ) : ℝ :=
  RCLike.re (Matrix.trace ((ρ - γ • σ)⁺))

/-- The marginal on the reference system, with the reference index first. -/
noncomputable def HircheConditionalHockeyStick.marginal {R A : Type} [Fintype A]
    (X : Matrix (R × A) (R × A) ℂ) : Matrix R R ℂ :=
  fun r s => ∑ a, X (r, a) (s, a)

/-- Apply the channel to each block indexed by two reference indices. -/
noncomputable def HircheConditionalHockeyStick.amplify {R A B : Type}
    [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]
    (Φ : CompletelyPositiveMap (CStarMatrix A A ℂ) (CStarMatrix B B ℂ))
    (X : Matrix (R × A) (R × A) ℂ) : Matrix (R × B) (R × B) ℂ :=
  fun i j => Φ (CStarMatrix.ofMatrix fun a b => X (i.1, a) (j.1, b)) i.2 j.2

open HircheConditionalHockeyStick

noncomputable def HircheConditionalHockeyStick.gap {R A : Type}
    [Fintype R] [DecidableEq R] [Fintype A] [DecidableEq A]
    (γ : ℝ) (ρ σ : Matrix (R × A) (R × A) ℂ) : ℝ :=
  divergence γ ρ σ - divergence γ (marginal ρ) (marginal σ)

/-- Conditional ratios over all finite reference dimensions. -/
noncomputable def HircheConditionalHockeyStick.ratios {A B : Type}
    [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]
    (Φ : CompletelyPositiveMap (CStarMatrix A A ℂ) (CStarMatrix B B ℂ))
    (γ : ℝ) (orthogonalOnly : Bool) : Set ℝ :=
  {x | ∃ (R : Type) (fR : Fintype R) (dR : DecidableEq R),
      letI := fR
      letI := dR
      ∃ ρ σ : Matrix (R × A) (R × A) ℂ,
        ρ.PosSemidef ∧ ρ.trace = 1 ∧ σ.PosSemidef ∧ σ.trace = 1 ∧
        (orthogonalOnly = true → ρ * σ = 0) ∧
        0 < gap γ ρ σ ∧
        x = gap γ (amplify Φ ρ) (amplify Φ σ) / gap γ ρ σ}

/-- Adjoin zero to implement the paper's empty-optimization convention. -/
noncomputable def HircheConditionalHockeyStick.coefficient {A B : Type}
    [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]
    (Φ : CompletelyPositiveMap (CStarMatrix A A ℂ) (CStarMatrix B B ℂ))
    (γ : ℝ) (orthogonalOnly : Bool) : ℝ :=
  sSup (insert 0 (ratios Φ γ orthogonalOnly))

/-- Conditional interpretation of the first question in Section 9. -/
def wishpool_target_prop : Prop :=
  ∀ (A B : Type) [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]
    (Φ : CompletelyPositiveMap (CStarMatrix A A ℂ) (CStarMatrix B B ℂ)),
    (∀ X : CStarMatrix A A ℂ, Matrix.trace (Φ X) = Matrix.trace X) →
    ∀ γ : ℝ, 1 ≤ γ →
      HircheConditionalHockeyStick.coefficient Φ γ false =
        HircheConditionalHockeyStick.coefficient Φ γ true
