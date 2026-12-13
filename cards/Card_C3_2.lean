/- Card C3.2 — the multiplier lemma (paper §3, Lemma 3.1) in the paper's own spelling.

Paper: Lemma 3.1 "multipliers", paper.tex:52-54 (statement at :53):
  "For d ≥ 1 and τ ∈ (0,1] there are D ≥ 2d+1 and complex u_0 = -1, u_{D-1} = 1,
   |u_j| ≤ τ otherwise, with ∏_j (1 - u_j z) ≡ 1 (mod z^d)."

Artefact: IspMinimal.exists_multipliers, Minimal/Lemma1.lean:297:
  exists_multipliers q r hr : ∃ d, 2 * q ≤ d ∧ 1 ≤ d ∧ ∃ u : Fin (d + 1) → ℂ,
    u 0 = -1 ∧ u (Fin.last d) = 1 ∧ (∀ t, t ≠ 0 → t ≠ Fin.last d → ‖u t‖ ≤ r) ∧
    (X : ℂ[X]) ^ q ∣ (∏ t, (1 - C (u t) * X)) - 1

What this card does:

  * It states the paper's Lemma 3.1 in the paper's own index convention
    (D ≥ 2d+1, u_0 = -1, u_{D-1} = 1, |u_j| ≤ τ otherwise, ∏_j (1 - u_j z) ≡ 1 (mod z^d)),
    using explicit Fin.mk indices so that no index arithmetic is hidden in the statement.
  * It proves it from the artefact's IspMinimal.exists_multipliers by the index conversion
    D := d + 1, and it proves a strictly stronger version: the paper's hypothesis
    d ≥ 1 is not needed and the paper's hypothesis τ ≤ 1 is not needed either.
  * It therefore *dissolves* the deviation recorded in DEVIATIONS.md R1 at the level of the
    statement.  The paper's proof route fixes an auxiliary integer ν ≥ d τ^{-d} and builds
    D = ν(d-1) + 2d + 1; the artefact's route uses ν > N' τ^{-2N'} with N' = ⌊(d-1)/2⌋ and
    a different D.  Neither ν nor that particular D occurs in the artefact's *statement*, so
    the paper's Lemma 3.1 is a corollary of what the artefact proves: the deviation is a
    difference of proof route, not of statement.

What this card does NOT establish: that the artefact's *proof* of exists_multipliers is the
paper's proof.  The artefact's route is the paper's argument re-run with a different
truncation order (it keeps the N' + 1 terms of degree < q of the series in z²); the
statement-level agreement proved here is compatible with either.

Evidence label: KERNEL_CHECKED for the two theorems below (this file elaborates with no
errors and no sorry); the "what does not transplant" note is SOURCE_LOCATED against
DEVIATIONS.md R1 and Minimal/Lemma1.lean:297. -/
import Minimal.Lemma1

namespace CardC32

open Polynomial

/-- The paper's Lemma 3.1 (multipliers) in the paper's own spelling, paper.tex:53:
for `d ≥ 1` and `τ ∈ (0,1]` there are `D ≥ 2d+1` and complex `u_0 = -1`, `u_{D-1} = 1`,
`|u_j| ≤ τ` otherwise, with `∏_j (1 - u_j z) ≡ 1 (mod z^d)`. -/
def PaperLemma31 : Prop :=
    ∀ (d : ℕ) (hd : 1 ≤ d) (τ : ℝ) (hτ : 0 < τ) (hτ1 : τ ≤ 1),
      ∃ (D : ℕ) (hD : 2 * d + 1 ≤ D) (u : Fin D → ℂ),
        u ⟨0, by omega⟩ = -1 ∧ u ⟨D - 1, by omega⟩ = 1 ∧
        (∀ j, j ≠ ⟨0, by omega⟩ → j ≠ ⟨D - 1, by omega⟩ → ‖u j‖ ≤ τ) ∧
        (X : ℂ[X]) ^ d ∣ (∏ j, (1 - C (u j) * X)) - 1

/-- The same statement without the two hypotheses the paper states and the artefact does not
need: `d ≥ 1` and `τ ≤ 1`.  The artefact's theorem is therefore *stronger* than the
paper's lemma. -/
def PaperLemma31Strong : Prop :=
    ∀ (d : ℕ) (τ : ℝ) (hτ : 0 < τ),
      ∃ (D : ℕ) (hD : 2 * d + 1 ≤ D) (u : Fin D → ℂ),
        u ⟨0, by omega⟩ = -1 ∧ u ⟨D - 1, by omega⟩ = 1 ∧
        (∀ j, j ≠ ⟨0, by omega⟩ → j ≠ ⟨D - 1, by omega⟩ → ‖u j‖ ≤ τ) ∧
        (X : ℂ[X]) ^ d ∣ (∏ j, (1 - C (u j) * X)) - 1

/-- The index transport, which is the whole content of the conversion: in `Fin (d+1)` the
paper's `u_{D-1}` (with `D = d+1`) is `Fin.last d`. -/
theorem idx_last (d : ℕ) : (⟨(d + 1) - 1, by omega⟩ : Fin (d + 1)) = Fin.last d := by
  apply Fin.ext
  simp only [Fin.last]
  omega

/-- **C3.2.**  The paper's Lemma 3.1 follows from the artefact's
`IspMinimal.exists_multipliers` (Minimal/Lemma1.lean:297). -/
theorem card_lemma31 : PaperLemma31 := by
  intro d hd τ hτ hτ1
  obtain ⟨D₀, hD₀, hD₀1, u, hu0, huLast, hunorm, hdiv⟩ :=
    IspMinimal.exists_multipliers d τ hτ
  refine ⟨D₀ + 1, by omega, u, ?_, ?_, ?_, ?_⟩
  · exact hu0
  · exact (congrArg u (idx_last D₀)).trans huLast
  · intro j hj0 hjL
    have hj0' : j ≠ 0 := by
      intro hj
      apply hj0
      exact hj
    have hjL' : j ≠ Fin.last D₀ := by
      intro hj
      apply hjL
      exact hj.trans (idx_last D₀).symm
    exact hunorm j hj0' hjL'
  · simpa using hdiv

/-- **C3.2 (strong form).**  The same conversion, without the hypotheses `d ≥ 1` and
`τ ≤ 1` that the paper states and the artefact does not need. -/
theorem card_lemma31_strong : PaperLemma31Strong := by
  intro d τ hτ
  obtain ⟨D₀, hD₀, hD₀1, u, hu0, huLast, hunorm, hdiv⟩ :=
    IspMinimal.exists_multipliers d τ hτ
  refine ⟨D₀ + 1, by omega, u, ?_, ?_, ?_, ?_⟩
  · exact hu0
  · exact (congrArg u (idx_last D₀)).trans huLast
  · intro j hj0 hjL
    have hj0' : j ≠ 0 := by
      intro hj
      apply hj0
      exact hj
    have hjL' : j ≠ Fin.last D₀ := by
      intro hj
      apply hjL
      exact hj.trans (idx_last D₀).symm
    exact hunorm j hj0' hjL'
  · simpa using hdiv

section APIFacts

/-- The API facts the card relies on, kept as executable statements. -/
example (a b : Fin 7) (h : a.val = b.val) : a = b := by
  exact Fin.ext h
example (n : ℕ) (h : 5 < n + 1) : (⟨5, h⟩ : Fin (n + 1)).val = 5 := by
  rfl
example (n : ℕ) : (Fin.last n : Fin (n + 1)).val = n := by
  rfl
example (n : ℕ) : ((0 : Fin (n + 1)) : ℕ) = 0 := by
  rfl
end APIFacts

end CardC32
