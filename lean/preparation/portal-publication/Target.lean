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
  let occurs010 : ℕ → Prop := fun i =>
    x i = false ∧ x (i + 1) = true ∧ x (i + 2) = false
  letI : DecidablePred occurs010 := fun i => by
    dsimp only [occurs010]
    infer_instance
  Filter.Tendsto
    (fun N : ℕ =>
      (((Finset.range (N - 2)).filter occurs010).card : ℝ) / (N : ℝ))
    Filter.atTop (nhds ((5 : ℝ) / 24))
