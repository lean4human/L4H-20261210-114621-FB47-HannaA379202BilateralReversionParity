import Mathlib

open scoped BigOperators
open PowerSeries

noncomputable def hannaA379202Term (A : PowerSeries ℚ) (n : ℤ) : LaurentSeries ℚ :=
  (A : LaurentSeries ℚ) ^ n * ((A : LaurentSeries ℚ) ^ n + 2) ^ (n + 1)

noncomputable def hannaA379202BilateralSum (A : PowerSeries ℚ) : LaurentSeries ℚ :=
  HahnSeries.single (-1 : ℤ) (1 : ℚ) *
    HahnSeries.ofPowerSeries ℤ ℚ
      (mk fun j => ∑ n ∈ Finset.Icc (-(j : ℤ) - 2) ((j : ℤ) + 2),
        (hannaA379202Term A n).coeff ((j : ℤ) - 1))

def hannaA379202IsGF (A : PowerSeries ℚ) : Prop :=
  constantCoeff A = 0 ∧ coeff 1 A = 1 ∧
    ((X : PowerSeries ℚ) : LaurentSeries ℚ)⁻¹ = hannaA379202BilateralSum A

def wishpool_target_prop : Prop :=
  (∃ A, hannaA379202IsGF A) ∧
    ∀ A, hannaA379202IsGF A → ∀ n : ℕ, 1 < n → ∃ z : ℤ, coeff n A = z ∧ Even z
