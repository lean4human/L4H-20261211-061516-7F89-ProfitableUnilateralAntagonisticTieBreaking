import Target

-- Bhagat, Kulkarni, Larsson and Murali, arXiv:2510.24280v2, Table 3, heap 61.
-- The second player's payoff increases from 28 to 29.
theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  refine ⟨[4, 5, 9], 61, by decide, by decide, by decide, Or.inr ?_⟩
  decide
