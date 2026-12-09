import Mathlib

open Matrix
open scoped BigOperators ComplexOrder Matrix

/-- Computational-basis labels for n qubits. -/
abbrev WuRandomizedGraphNegativity.Qubits (n : ℕ) := Fin n → Bool

open WuRandomizedGraphNegativity

/-- The controlled-Z phase of an unordered edge at a computational-basis label. -/
def WuRandomizedGraphNegativity.czPhase {n : ℕ} (e : Sym2 (Fin n)) (x : Qubits n) : ℂ :=
  Sym2.lift ⟨fun a b => (-1) ^ ((x a).toNat * (x b).toNat), fun a b => by
    dsimp only
    rw [Nat.mul_comm]⟩ e

/-- The computational-basis amplitudes of the all-plus product state. -/
noncomputable def WuRandomizedGraphNegativity.plusState (n : ℕ) : Qubits n → ℂ :=
  fun _ => (((Real.sqrt 2)⁻¹ ^ n : ℝ) : ℂ)

/-- The pure graph state of the spanning subgraph with edge set F. -/
noncomputable def WuRandomizedGraphNegativity.graphState {n : ℕ}
    (F : Finset (Sym2 (Fin n))) : Qubits n → ℂ :=
  fun x => (∏ e ∈ F, czPhase e x) * plusState n x

/-- The mixture over spanning subgraphs with independent edge retention probability p. -/
noncomputable def WuRandomizedGraphNegativity.rgState {n : ℕ}
    (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (p : ℝ) :
    Matrix (Qubits n) (Qubits n) ℂ :=
  ∑ F ∈ G.edgeFinset.powerset,
    (((p ^ F.card * (1 - p) ^ (G.edgeFinset \ F).card : ℝ)) : ℂ) •
      vecMulVec (graphState F) (star (graphState F))

/-- Partial transpose on A exchanges the A coordinates of the row and column labels. -/
def WuRandomizedGraphNegativity.transposePart {n : ℕ}
    (A : Finset (Fin n)) (X : Matrix (Qubits n) (Qubits n) ℂ) :
    Matrix (Qubits n) (Qubits n) ℂ :=
  fun x y => X (A.piecewise y x) (A.piecewise x y)

/-- The trace norm from the trace of the positive square root of XᴴX. -/
noncomputable def WuRandomizedGraphNegativity.traceNorm {n : ℕ}
    (X : Matrix (Qubits n) (Qubits n) ℂ) : ℝ :=
  open MatrixOrder in
  RCLike.re (CFC.sqrt (Xᴴ * X)).trace

/-- Bipartite negativity in the normalization of Eq. (11). -/
noncomputable def WuRandomizedGraphNegativity.negativity {n : ℕ}
    (A : Finset (Fin n)) (ρ : Matrix (Qubits n) (Qubits n) ℂ) : ℝ :=
  (traceNorm (transposePart A ρ) - 1) / 2

/-- The positive statement of Wu et al.'s open question, Section V, p. 5. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj]
    (A : Finset (Fin n)) (p q : ℝ),
    0 ≤ p → p ≤ q → q ≤ 1 → negativity A (rgState G p) ≤ negativity A (rgState G q)
