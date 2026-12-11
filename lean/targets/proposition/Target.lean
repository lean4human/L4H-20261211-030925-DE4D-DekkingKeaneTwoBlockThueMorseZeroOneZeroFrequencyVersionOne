import Mathlib

def wishpool_target_prop : Prop :=
  let approximants : ℕ → ℕ → Bool :=
    Nat.rec (motive := fun _ => ℕ → Bool)
      (fun _ => false)
      (fun _ word i =>
        let q := i / 3
        if i % 3 = 0 then word (2 * q)
        else if i % 3 = 1 then word (2 * q + 1)
        else !(word (2 * q + 1)))
  let x : ℕ → Bool := fun i => approximants i i
  Filter.Tendsto
    (fun N : ℕ =>
      (((Finset.range (N - 2)).filter (fun i =>
        x i = false ∧ x (i + 1) = true ∧ x (i + 2) = false)).card : ℝ) / (N : ℝ))
    Filter.atTop (nhds ((5 : ℝ) / 24))
