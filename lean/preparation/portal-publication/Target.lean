import Mathlib

open Polynomial

-- Source eq. (hermite) (DLMF 18.5.13): physicists' Hermite polynomial
-- H_n(x) = n! * sum_{k=0}^{floor(n/2)} (-1)^k (2x)^{n-2k} / (k! (n-2k)!).
-- (n - 2k is never truncated since k ≤ n/2.)
noncomputable def physHermite (n : ℕ) : Polynomial ℚ :=
  ∑ k ∈ Finset.range (n / 2 + 1),
    C ((n.factorial : ℚ) * (-1) ^ k * 2 ^ (n - 2 * k) /
        ((k.factorial : ℚ) * ((n - 2 * k).factorial : ℚ))) * X ^ (n - 2 * k)

-- j ∈ {0,…,n} is an exponent at which the signed coefficient [x^j] H_n is maximal.
def IsSignedMaxExp (n j : ℕ) : Prop :=
  j ≤ n ∧ ∀ i : ℕ, i ≤ n → (physHermite n).coeff i ≤ (physHermite n).coeff j

-- Source: a(n) is the least j ∈ {0,…,n} at which [x^j] H_n(x) is maximal (signed).
noncomputable def signedMode (n : ℕ) : ℕ := sInf {j : ℕ | IsSignedMaxExp n j}

def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    (∃! j : ℕ, IsSignedMaxExp n j) ∧
    ((signedMode n : ℤ) =
        (n : ℤ) - 4 * ⌊((2 * (n : ℝ) + 7) - Real.sqrt (8 * (n : ℝ) + 21)) / 8⌋) ∧
    IsLeast {j : ℕ | j % 4 = n % 4 ∧ 2 * n ≤ j ^ 2 + 7 * j + 7} (signedMode n) ∧
    ((signedMode (n + 1) : ℤ) - (signedMode n : ℤ) = 1 ∨
      (signedMode (n + 1) : ℤ) - (signedMode n : ℤ) = -3)
