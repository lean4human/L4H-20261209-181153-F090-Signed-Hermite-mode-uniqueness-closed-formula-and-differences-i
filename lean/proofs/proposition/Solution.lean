-- trureturing-ref: 79862bf46c550deb12b0e2558342eb02c1d3c0b3
import Target
import D5.S3.Analytic.Polynomial.HermiteSignedModeThreshold

open D5.S3.Analytic.Polynomial.HermiteSignedMode

private theorem Hermite.polynomial_eq (n : ℕ) :
    physHermite n = physicistsHermite n := by
  unfold physHermite physicistsHermite
  apply Finset.sum_congr rfl
  intro k _
  rw [Polynomial.C_mul_X_pow_eq_monomial]
  congr 1
  ring

theorem wishpool_solution : wishpool_target_prop := by
  change ∀ n : ℕ, _
  obtain ⟨unique_max, threshold, closed_form⟩ :=
    D5.S3.Analytic.Polynomial.HermiteSignedModeThreshold.result
  have leastMax (n : ℕ) : IsSignedMaxExp n (a n) := by
    refine ⟨Nat.sub_le _ _, fun k _ => ?_⟩
    by_cases hk : k = a n
    · rw [hk]
    · rw [Hermite.polynomial_eq]
      exact (unique_max n k hk).le
  have eqMax (n j : ℕ) (hj : IsSignedMaxExp n j) : j = a n := by
    by_contra hne
    have h := hj.2 (a n) (leastMax n).1
    rw [Hermite.polynomial_eq] at h
    exact (not_le_of_gt (unique_max n j hne)) h
  have modeEq (n : ℕ) : signedMode n = a n := by
    have hs : {j : ℕ | IsSignedMaxExp n j} = {a n} := by
      ext j
      simp only [Set.mem_ofPred_eq, Set.mem_singleton_iff]
      exact ⟨eqMax n j, fun h => h.symm ▸ leastMax n⟩
    unfold signedMode
    rw [hs, csInf_singleton]
  intro n
  rw [modeEq n, modeEq (n + 1)]
  refine ⟨⟨a n, leastMax n, fun j hj => eqMax n j hj⟩, closed_form n, ?_, result.2 n⟩
  obtain ⟨hmod, hthreshold⟩ := threshold n
  exact ⟨⟨hmod, (hthreshold (a n) hmod).mp le_rfl⟩,
    fun j hj => (hthreshold j hj.1).mpr hj.2⟩
