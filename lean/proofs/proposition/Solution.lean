-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.ConceptDynamics.PatternAvoidance.ArcherBourneDecomposition

open D5.S1.Words.Patterns.DerangementRatioNonconvergence
open D5.S3.ConceptDynamics.PatternAvoidance.RotationSumPowerPatternAvoidance
open D5.S3.ConceptDynamics.PatternAvoidance.ArcherBourneDecomposition

private theorem archerBourneContains_eq {k n : ℕ} (pat : Equiv.Perm (Fin k))
    (pi : Equiv.Perm (Fin n)) :
    archerBourneContains pat pi ↔ Contains pat pi := by
  rfl

private theorem archerBourneContains2143_eq {n : ℕ} (p : Fin n → Fin n) :
    archerBourneContains2143 p ↔ Contains2143 p := by
  unfold archerBourneContains2143 Contains2143
  constructor
  · rintro ⟨a, b, c, d, h⟩
    exact ⟨a, b, c, d, by grind⟩
  · rintro ⟨a, b, c, d, h⟩
    exact ⟨a, b, c, d, by grind⟩

theorem wishpool_solution : wishpool_target_prop := by
  classical
  intro n _hn
  simpa only [Avoids312, Avoids321, archerBourneContains_eq,
    archerBourneContains2143_eq, archerBournePattern312,
    archerBournePattern321, pattern312, pattern321] using
    card_avoids_312_321_cube_2143_eq_compositions n
