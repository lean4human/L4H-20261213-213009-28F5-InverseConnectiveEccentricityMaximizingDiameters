import Mathlib

open scoped BigOperators Classical

noncomputable def poklukarInverseIndex {n : ℕ} (T : SimpleGraph (Fin n)) : ℚ :=
  ∑ v : Fin n, ((T.eccent v).toNat : ℚ) / (T.degree v : ℚ)

def poklukarIsMaximizer {n : ℕ} (T : SimpleGraph (Fin n)) : Prop :=
  ∀ H : SimpleGraph (Fin n), H.IsTree → H.maxDegree = T.maxDegree →
    poklukarInverseIndex H ≤ poklukarInverseIndex T

def poklukarAttachment (k : ℚ) : ℚ := k + 1 / (k + 2) - 1 / 2

def poklukarParity (d : ℤ) : ℚ := (d % 2 : ℤ)

def poklukarScoreCorrection (c q r d : ℤ) : ℚ :=
  poklukarAttachment c * ((q : ℚ) * d - (⌊((q : ℚ) + 1)^2 / 4⌋ : ℤ)) +
    poklukarAttachment r * (d - (⌈((q : ℚ) + 1) / 2⌉ : ℤ))

-- Equations (7) and (8) give the score of the canonical caterpillar.
def poklukarDiameterScore (n c d : ℤ) : ℚ :=
  let K := n - 1 - d
  3 * (d : ℚ)^2 / 8 + 3 * d / 2 + poklukarParity d / 8 + (K : ℚ) +
    poklukarScoreCorrection c (K / c) (K % c) d

def poklukarLeading (c : ℚ) : ℚ :=
  3 / 8 - poklukarAttachment c * (1 / c + 1 / (4 * c^2))

def poklukarLinear (c m r : ℚ) : ℚ :=
  1 / 2 + poklukarAttachment c * (m / c + (m + c) / (2 * c^2)) +
    poklukarAttachment r * (1 + 1 / (2 * c))

def poklukarFirstDiameter (n c : ℤ) : ℤ := ⌈((n : ℚ) + c - 1) / (c + 1)⌉

def poklukarLastDiameter (n c : ℤ) : ℤ := n - c - 1

def poklukarFirstIndex (n c s : ℤ) : ℤ :=
  ⌈((poklukarFirstDiameter n c : ℚ) - s) / (2 * c)⌉

def poklukarLastIndex (n c s : ℤ) : ℤ :=
  ⌊((poklukarLastDiameter n c : ℚ) - s) / (2 * c)⌋

-- The diameter is s + 2*c*k. Express the quadratic's vertex in the k coordinate.
def poklukarIndexVertex (n c s : ℤ) : ℚ :=
  let r := (n - 1 - s) % c
  let d := -poklukarLinear c (n - 1 - r : ℤ) r / (2 * poklukarLeading c)
  (d - s) / (2 * c)

def poklukarClampIndex (n c s k : ℤ) : ℤ :=
  max (poklukarFirstIndex n c s) (min (poklukarLastIndex n c s) k)

def poklukarDiameterAt (c s k : ℤ) : ℤ := s + (2 * c) * k

noncomputable def poklukarDiameterCandidates (n c : ℤ) : Finset ℤ :=
  let classes : Finset ℕ := (Finset.range (2 * c).toNat).filter fun s : ℕ =>
    let residue := Int.ofNat s
    poklukarFirstIndex n c residue ≤ poklukarLastIndex n c residue
  let floorCandidates : Finset ℤ :=
    Finset.image (fun s : ℕ =>
      let residue := Int.ofNat s
      poklukarDiameterAt c residue
        (poklukarClampIndex n c residue ⌊poklukarIndexVertex n c residue⌋)) classes
  let ceilCandidates : Finset ℤ :=
    Finset.image (fun s : ℕ =>
      let residue := Int.ofNat s
      poklukarDiameterAt c residue
        (poklukarClampIndex n c residue ⌈poklukarIndexVertex n c residue⌉)) classes
  floorCandidates ∪ ceilCandidates

def wishpool_target_prop : Prop :=
  ∀ n Δ : ℕ, 4 ≤ Δ → Δ ≤ n - 1 → ∀ d : ℤ,
    let c := Δ - 2
    (∃ T : SimpleGraph (Fin n), T.IsTree ∧ T.maxDegree = Δ ∧
      (T.diam : ℤ) = d ∧ poklukarIsMaximizer T) ↔
      d ∈ poklukarDiameterCandidates n (c : ℤ) ∧
        ∀ e ∈ poklukarDiameterCandidates n (c : ℤ),
          poklukarDiameterScore n (c : ℤ) e ≤ poklukarDiameterScore n (c : ℤ) d
