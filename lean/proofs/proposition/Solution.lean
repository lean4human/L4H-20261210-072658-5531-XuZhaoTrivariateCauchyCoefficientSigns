-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.AnalyticClosure.Polylogarithm.FiniteSlitAdmissibleSmoothing

open D5.S3.AnalyticClosure.Polylogarithm

theorem wishpool_solution : wishpool_target_prop := by
  intro head tail ell
  have h := FiniteSlitAdmissibleSmoothing.full_result head tail ell
  refine ⟨h.1, h.2.1, ?_⟩
  intro hHead j hj
  have hZeta : xuZhaoZeta head tail = CompositionBoundary.zeta head tail :=
    (CompositionBoundary.result head tail hHead).2.2.1
  rw [hZeta]
  exact h.2.2 hHead j hj
