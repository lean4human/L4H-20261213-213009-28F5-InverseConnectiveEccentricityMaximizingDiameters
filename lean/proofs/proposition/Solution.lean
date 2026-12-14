-- trureturing-ref: 6f26302efe1eebff1dffa3247566146fd76a0698
import Target
import D5.S3.Combinatorics.Graph.Eccentric.Poklukar.MaximizingDiameters

open scoped Classical

theorem wishpool_solution : wishpool_target_prop := by
  intro n Δ hΔ hn d
  change
    (∃ T : SimpleGraph (Fin n), T.IsTree ∧ T.maxDegree = Δ ∧
      (T.diam : ℤ) = d ∧ Poklukar.Classification.IsMaximizer T) ↔
    Poklukar.Classification.CandidateScoreComparison n (Δ - 2 : ℕ)
      (fun e : ℤ => Poklukar.score n (Δ - 2 : ℕ) e)
      (fun e : ℤ => Poklukar.score n (Δ - 2 : ℕ) e) d
  exact Poklukar.Classification.maximizing_diameter_iff (n := n) hΔ hn d
