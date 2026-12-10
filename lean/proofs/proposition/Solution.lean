-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.AnalyticClosure.Polylogarithm.FiniteSlitAdmissibleSmoothing

open D5.S3.AnalyticClosure.Polylogarithm

private theorem xuZhaoHarmonic_eq (ks : List ℕ+) (N : ℕ) :
    xuZhaoHarmonic ks N = CompositionDisk.H ks N := by
  induction ks generalizing N with
  | nil => simp only [xuZhaoHarmonic, CompositionDisk.H]
  | cons k ks ih => simp only [xuZhaoHarmonic, CompositionDisk.H, ih]

theorem wishpool_solution : wishpool_target_prop := by
  intro head tail ell
  have hCoeff : xuZhaoNormalizedCoeff head tail = CompositionDisk.coefficient head tail := by
    funext n
    simp only [xuZhaoNormalizedCoeff, CompositionDisk.coefficient, xuZhaoDepth,
      CompositionDisk.depth, xuZhaoHarmonic_eq]
  have hReciprocal :
      xuZhaoReciprocal head tail ell = FiniteSlitOrdinaryCoefficients.ordinary head tail ell := by
    rw [xuZhaoReciprocal, FiniteSlitOrdinaryCoefficients.ordinary, hCoeff]
  rw [hReciprocal]
  have h := FiniteSlitAdmissibleSmoothing.full_result head tail ell
  refine ⟨h.1, ?_, ?_⟩
  · simpa only [xuZhaoSmoothedCoeff, FiniteSlitOrdinarySmoothing.smooth] using h.2.1
  · intro hHead j hj
    have hZeta : xuZhaoZeta head tail = CompositionBoundary.zeta head tail := by
      rw [xuZhaoZeta, hCoeff]
      exact (CompositionBoundary.result head tail hHead).2.2.1
    rw [hZeta]
    simpa only [xuZhaoSmoothedCoeff, FiniteSlitOrdinarySmoothing.smooth] using h.2.2 hHead j hj
