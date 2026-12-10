-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Residue.ParametricExponentialSquareCongruence

open PowerSeries
open D5.S1.Recurrence.Residue.ParametricExponentialSquareCongruence

theorem wishpool_solution : wishpool_target_prop := by
  intro f hf n
  change mk (fun j => (f j : ℚ)) =
    (exp ℚ).subst (exponent 3 (fun j => (f j : ℚ))) at hf
  have hRat : (f n : ℚ) = (a 3 n : ℚ) :=
    (source_iff 3 (by decide) (fun j => (f j : ℚ))).mp hf n
  have hInt : f n = a 3 n := by
    exact_mod_cast hRat
  rw [hInt]
  exact parity_q3 n
