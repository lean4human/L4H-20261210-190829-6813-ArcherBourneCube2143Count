import Mathlib

/-- Classical pattern containment via an increasing embedding of positions. -/
def archerBourneContains {k n : ℕ} (pat : Equiv.Perm (Fin k))
    (pi : Equiv.Perm (Fin n)) : Prop :=
  ∃ f : Fin k ↪o Fin n, ∀ i j : Fin k,
    pat i < pat j ↔ pi (f i) < pi (f j)

/-- Zero-based one-line representations of the two length-three patterns. -/
noncomputable def archerBournePattern312 : Equiv.Perm (Fin 3) :=
  Equiv.ofBijective (fun i : Fin 3 => ![2, 0, 1] i) (by decide)

noncomputable def archerBournePattern321 : Equiv.Perm (Fin 3) :=
  Equiv.ofBijective (fun i : Fin 3 => ![2, 1, 0] i) (by decide)

/-- The four positions occur in increasing order with relative ranks 2, 1, 4, 3. -/
def archerBourneContains2143 {n : ℕ} (p : Fin n → Fin n) : Prop :=
  ∃ a b c d : Fin n, a < b ∧ b < c ∧ c < d ∧
    p b < p a ∧ p a < p d ∧ p d < p c

open Classical in
noncomputable def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    (Finset.univ.filter fun pi : Equiv.Perm (Fin n) =>
      ¬ archerBourneContains archerBournePattern312 pi ∧
      ¬ archerBourneContains archerBournePattern321 pi ∧
      ¬ archerBourneContains2143 (⇑(pi ^ 3))).card =
    (Finset.univ.filter fun c : Composition n =>
      (Finset.univ.filter fun i : Fin c.length =>
        c.blocksFun i ≠ 1 ∧ c.blocksFun i ≠ 3).card ≤ 1).card
