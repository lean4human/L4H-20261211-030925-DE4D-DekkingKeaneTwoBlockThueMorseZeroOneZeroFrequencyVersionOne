import Frequency
namespace Averages

def approxWord : ℕ → ℕ → Bool :=
  Nat.rec (motive := fun _ => ℕ → Bool)
    (fun _ => false)
    (fun _ word i =>
      let q := i / 3
      if i % 3 = 0 then word (2 * q)
      else if i % 3 = 1 then word (2 * q + 1)
      else !(word (2 * q + 1)))

def diag (i : ℕ) := approxWord i i

theorem zero (k : ℕ) : approxWord k 0 = false := by
  induction k with
  | zero => rfl
  | succ k ih => exact ih

theorem one (k : ℕ) : approxWord k 1 = false := by
  induction k with
  | zero => rfl
  | succ k ih => exact ih

theorem stable (k i : ℕ) (h : i ≤ k) : approxWord k i = diag i := by
  suffices diff : ∀ n j, j ≤ n → approxWord (n+1) j = approxWord n j by
    induction k with
    | zero =>
      have : i=0 := by omega
      subst i; rfl
    | succ k ih =>
      rcases h.eq_or_lt with e|e
      · subst i; rfl
      exact (diff k i (by omega)).trans (ih (by omega))
  intro n
  induction n with
  | zero =>
    intro j h
    have : j = 0 := by omega
    subst j; rfl
  | succ n ih =>
    intro j hj
    by_cases l : j < 2
    · rcases (show j=0 ∨ j=1 by omega) with e|e <;> subst j <;> simp [zero,one]
    have step (m : ℕ) : approxWord (m+1) j =
        if j%3=0 then approxWord m (2*(j/3))
        else if j%3=1 then approxWord m (2*(j/3)+1)
        else !approxWord m (2*(j/3)+1) := rfl
    rw [step (n+1),step n]
    split_ifs <;> rw [ih _ (by omega)]

theorem fixedDiag : Rule diag := by
  intro n
  have point (r : ℕ) (h : r < 3) :
      diag (3*n+r) = approxWord (3*n+3) (3*n+r) := (stable _ _ (by omega)).symm
  have e (i : ℕ) : approxWord (3*n+3) i =
      if i%3=0 then approxWord (3*n+2) (2*(i/3))
      else if i%3=1 then approxWord (3*n+2) (2*(i/3)+1)
      else !approxWord (3*n+2) (2*(i/3)+1) := rfl
  refine ⟨?_,?_,?_⟩
  · rw [← stable (3*n+3) (3*n) (by omega),e,ite_eq_left (by omega),show (3*n)/3=n by omega]
    exact stable _ _ (by omega)
  · rw [point 1 (by omega),e,ite_eq_right (by omega),ite_eq_left (by omega),
      show (3*n+1)/3=n by omega]
    exact stable _ _ (by omega)
  · rw [point 2 (by omega),e,ite_eq_right (by omega),ite_eq_right (by omega),
      show (3*n+2)/3=n by omega,stable (3*n+2) _ (by omega)]
end Averages
