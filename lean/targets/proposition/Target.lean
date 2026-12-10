import Mathlib.Algebra.Ring.Parity
import Mathlib.RingTheory.PowerSeries.Exp

open PowerSeries

/-- The exponent in the defining equation of OEIS A397348. -/
noncomputable def a397348Exponent (f : ℕ → ℚ) : PowerSeries ℚ :=
  mk (fun n => if n = 0 then 0 else if n = 1 then 1 else
    (((3 : ℤ) : ℚ) * (n : ℚ) ^ 2 - 1) * f n / (((3 : ℤ) : ℚ) * (n : ℚ) ^ 2))

/-- The first conjecture in the comments of OEIS A397348. -/
def wishpool_target_prop : Prop :=
  ∀ a : ℕ → ℤ,
    mk (fun n => (a n : ℚ)) = (exp ℚ).subst (a397348Exponent (fun n => (a n : ℚ))) →
    ∀ n : ℕ, Odd (a n) ↔ ∃ k : ℕ, n + 1 = 2 ^ k
