import Mathlib

open scoped BigOperators

/-- A038548: the positive divisors at most the square root of n. -/
noncomputable def A369255.g (n : ℕ) : ℕ :=
  (n.divisors.filter (fun d => d * d ≤ n)).card

/-- A140773: inverse Möbius transform of A038548. -/
noncomputable def A369255.H (n : ℕ) : ℕ :=
  ∑ d ∈ n.divisors, A369255.g d

/-- A007875: unordered coprime positive factor pairs. -/
noncomputable def A369255.A (n : ℕ) : ℕ :=
  (n.divisorsAntidiagonal.filter (fun rs => rs.1 ≤ rs.2 ∧ rs.1.Coprime rs.2)).card

/-- A219009: the fourth-power Möbius sum. -/
noncomputable def A369255.B (n : ℕ) : ℤ :=
  ∑ d ∈ n.divisors, if d ^ 4 ∣ n then ArithmeticFunction.moebius (n / d ^ 4) else 0

/-- A355837: the multiplicative prime-power prescription. -/
noncomputable def A369255.C (n : ℕ) : ℤ :=
  ∏ p ∈ n.primeFactors,
    (2 : ℤ) * ((n.factorization p % 2 : ℕ) : ℤ) *
      (-1 : ℤ) ^ ((n.factorization p + 1) / 2)

/-- The two convolution conjectures reported in OEIS A369255 on 14 November 2024. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (((A369255.H n % 2 : ℕ) : ℤ) =
      ∑ d ∈ n.divisors, (A369255.A d : ℤ) * A369255.B (n / d)) ∧
    (((A369255.H n % 2 : ℕ) : ℤ) =
      ∑ d ∈ n.divisors, (A369255.H d : ℤ) * A369255.C (n / d))
