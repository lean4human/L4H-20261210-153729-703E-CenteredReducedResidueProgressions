import Mathlib

def centeredResidue (n : ℕ) (x : ℤ) : Prop :=
  -((n + 1) / 2 : ℤ) + 1 ≤ x ∧
    x ≤ -((n + 1) / 2 : ℤ) + n ∧
    x.gcd n = 1

def centeredProgressionLength (n s : ℕ) : Prop :=
  ∃ a : ℤ, ∃ h : ℕ, 0 < h ∧
    ∀ i : ℕ, i < s → centeredResidue n (a + (i * h : ℕ))

def centeredLargestPrimeFactor (n : ℕ) : ℕ :=
  n.primeFactors.sup id

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), Even n → Squarefree n →
    3 ≤ n.primeFactors.card →
    n / centeredLargestPrimeFactor n < 2 * centeredLargestPrimeFactor n →
    let p := centeredLargestPrimeFactor n
    let d := n / p
    IsGreatest {s : ℕ | centeredProgressionLength n s} (p - 1 - 2 * p / d) ∧
      ⌊(p : ℚ) - (2 * p : ℚ) / d⌋ = ((p - 1 - 2 * p / d : ℕ) : ℤ)
