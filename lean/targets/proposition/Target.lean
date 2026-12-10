import Mathlib

open MeasureTheory

/-- The moment of a weight density extended by zero to the real line. -/
noncomputable def JanssenAnnealedPotts.moment (f : ℝ → ℝ) (n : ℕ) : ℝ :=
  ∫ w, w ^ n * f w

/-- The order parameter in equation (1). -/
noncomputable def JanssenAnnealedPotts.F0 (f : ℝ → ℝ) (q t : ℝ) : ℝ :=
  (∫ w, w * ((Real.exp (t * w) - 1) / (Real.exp (t * w) + q - 1)) * f w) /
    JanssenAnnealedPotts.moment f 1

/-- The criticality function in equation (6). -/
noncomputable def JanssenAnnealedPotts.K (f : ℝ → ℝ) (q t : ℝ) : ℝ :=
  (∫ w, Real.log ((Real.exp (t * w) + q - 1) / q) * f w) /
    JanssenAnnealedPotts.moment f 1 -
    (q - 1) / (2 * q) * t * JanssenAnnealedPotts.F0 f q t - t / q

/-- The proposed lower inequality of equation (86) in arXiv:2508.21409v3. -/
def wishpool_target_prop : Prop :=
  ∀ (q : ℝ), 2 < q → ∀ f : ℝ → ℝ,
    Integrable f →
    (∀ w, 0 ≤ f w) →
    (∀ w, w ≤ 0 → f w = 0) →
    (∫ w, f w) = 1 →
    Integrable (fun w => w ^ 4 * f w) →
    (∃ s : ℝ, 0 < s ∧
      (∀ t, 0 < t → t < s → 0 < iteratedDeriv 2 (JanssenAnnealedPotts.F0 f q) t) ∧
      (∀ t, s < t → iteratedDeriv 2 (JanssenAnnealedPotts.F0 f q) t < 0)) →
    (∃! t : ℝ, 0 < t ∧ JanssenAnnealedPotts.K f q t = 0) →
    ∀ t : ℝ, 0 < t → JanssenAnnealedPotts.K f q t = 0 →
      2 * (JanssenAnnealedPotts.moment f 3 / JanssenAnnealedPotts.moment f 4) *
        Real.log (q - 1) < t
