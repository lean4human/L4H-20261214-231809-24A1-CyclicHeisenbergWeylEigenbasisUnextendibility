import Mathlib

noncomputable def mcnultyWeigertWeylRoot (d : ℕ) : ℂ :=
  Complex.exp (2 * (Real.pi : ℂ) * Complex.I / (d : ℂ))

noncomputable def mcnultyWeigertWeylOperator (d : ℕ)
    (b : Fin (Nat.minFac d + 1)) : Matrix (Fin d) (Fin d) ℂ :=
  fun i j =>
    if b.val = 0 then
      if i = j then mcnultyWeigertWeylRoot d ^ j.val else 0
    else
      if i.val = (j.val + 1) % d then
        mcnultyWeigertWeylRoot d ^ ((b.val - 1) * j.val)
      else 0

def mcnultyWeigertInner {d : ℕ} (u v : Fin d → ℂ) : ℂ :=
  Finset.univ.sum (fun k : Fin d => star (u k) * v k)

def mcnultyWeigertOrthonormal {d : ℕ} (basis : Fin d → Fin d → ℂ) : Prop :=
  ∀ i j, mcnultyWeigertInner (basis i) (basis j) = (if i = j then 1 else 0)

def mcnultyWeigertEigenbasis {d : ℕ} (operator : Matrix (Fin d) (Fin d) ℂ)
    (basis : Fin d → Fin d → ℂ) : Prop :=
  mcnultyWeigertOrthonormal basis ∧
    ∀ j, ∃ eigenvalue : ℂ, ∀ i,
      Finset.univ.sum (fun k : Fin d => operator i k * basis j k) =
        eigenvalue * basis j i

def mcnultyWeigertUnbiased {d : ℕ} (first second : Fin d → Fin d → ℂ) : Prop :=
  ∀ i j, Complex.normSq (mcnultyWeigertInner (first i) (second j)) = (1 : ℝ) / (d : ℝ)

def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d → (¬ ∃ p k : ℕ, Nat.Prime p ∧ 0 < k ∧ d = p ^ k) →
    ∃ bases : Fin (Nat.minFac d + 1) → Fin d → Fin d → ℂ,
      (∀ b, mcnultyWeigertEigenbasis (mcnultyWeigertWeylOperator d b) (bases b)) ∧
      (∀ b c, b ≠ c → mcnultyWeigertUnbiased (bases b) (bases c)) ∧
      ¬ ∃ extra : Fin d → Fin d → ℂ,
        mcnultyWeigertOrthonormal extra ∧
          (∀ b, mcnultyWeigertUnbiased (bases b) extra)
