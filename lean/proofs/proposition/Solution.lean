import Target
import Approximation

theorem wishpool_solution : wishpool_target_prop := by
  have h := Averages.limitThree Averages.fixedDiag false true false
  rw [show Averages.rate false true false = 5/24 by norm_num [Averages.rate,Averages.sign]] at h
  exact h
