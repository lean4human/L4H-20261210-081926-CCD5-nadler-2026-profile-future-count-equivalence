-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Nadler.NadlerProfiles

open D5.S3.Combinatorics.Nadler.NadlerProfiles

theorem wishpool_solution : wishpool_target_prop := by
  intro m hm xs ys hx hy
  change PaperProfile m xs at hx
  change PaperProfile m ys at hy
  change (∀ t : Nat, paperWalks m t xs = paperWalks m t ys) ↔ xs = ys
  constructor
  · intro h
    exact (paper_bounded_equivalence_iff xs ys hm hx hy).mp (fun t _ => h t)
  · rintro rfl t
    rfl
