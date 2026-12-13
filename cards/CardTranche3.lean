import Minimal.Main
import Minimal.Tower
import Mathlib

-- ==== Card_C1_2.lean ====
/- Card C1.2 — the paper's Theorem 1.1 *with* its norm clause (paper §1).

Paper: Theorem 1.1, paper.tex:32-34, and the clause at paper.tex:36: "The operator is
constructed in Section 4 and has ‖T‖ ≤ 1".

Artefact: IspMinimal.exists_no_invariant_subspace (Minimal/Main.lean:30) states Theorem 1.1
*without* the norm clause; the norm clause lives one level down, in the limit operator:
IspMinimal.exists_limit (Minimal/Limit.lean:391) produces T with 𝔗.IsLimit J T, and
IsLimit.norm_le (Minimal/Limit.lean:342) is the field `‖T‖ ≤ 1`.

What this card does: it states the paper's theorem as the paper writes it — with the norm
clause — and proves it, showing that the clause is available in the artefact even though the
artefact's headline theorem does not carry it.

What this card does NOT establish: that the artefact's *main theorem* states the norm clause.
It does not: the card supplies it by re-deriving the limit operator the way Main.lean does.

Evidence label: KERNEL_CHECKED (this file). -/

namespace CardC12

open Polynomial Module
open scoped InnerProductSpace

/-- The paper's Theorem 1.1 (paper.tex:32-34) together with the clause of paper.tex:36,
"the operator is constructed in Section 4 and has ‖T‖ ≤ 1". -/
def PaperThm11WithNorm : Prop :=
    ∃ T : IspMinimal.ℓ2 →L[ℂ] IspMinimal.ℓ2, ‖T‖ ≤ 1 ∧
      ∀ M : Submodule ℂ IspMinimal.ℓ2,
        IsClosed (M : Set IspMinimal.ℓ2) → (∀ x ∈ M, T x ∈ M) → M = ⊥ ∨ M = ⊤

/-- **C1.2.**  The paper's Theorem 1.1, with its norm clause, holds on ℓ². -/
theorem card_thm11_with_norm : PaperThm11WithNorm := by
  obtain ⟨J, hJ⟩ := IspMinimal.exists_embed IspMinimal.tower.K IspMinimal.tower.V
    IspMinimal.tower.rank_lt
  obtain ⟨T, hT⟩ := IspMinimal.tower.exists_limit J hJ
  refine ⟨T, hT.norm_le, ?_⟩
  intro M hM hinv
  exact IspMinimal.tower.no_invariant_subspace J hJ T hT M hM hinv

end CardC12
-- ==== Card_C4_2.lean ====
/- Card C4.2 — paper §4: the estimate (3) and the embeddings, lifted from the Tower.

Paper, §4, eq. (3): "With V_m^± : K_m → K_{m−1} the maps V^± of the step to level m,
V_m^± b = b (b ∈ K_{m−1}), ½ Σ_± ‖V_m^± v‖² = ‖v_0‖² + ‖v_{D−1}‖² ≤ ‖v‖² (v ∈ K_m)."
(paper.tex:95)

Artefact: the Tower record (Minimal/Tower.lean:60) carries the fields Vm_V (Tower.lean:92),
Vp_V (Tower.lean:94) and pyth (Tower.lean:97), each with the paper's (3) in its docstring.

What this card does: it lifts the paper's (3) out of the artefact's record.  The paper's
*equality* ½ Σ_± ‖V_m^± v‖² = ‖v_0‖² + ‖v_{D−1}‖² has **no** Lean counterpart: the artefact
formalises only the inequality.  That is a *partial* row of the concordance table, and it is
recorded as such rather than smoothed over.

Evidence label: KERNEL_CHECKED (this file); the missing equality is SOURCE_LOCATED (read of
Minimal/Tower.lean:97). -/

namespace CardC42

open Polynomial Module
open scoped InnerProductSpace

variable {𝔗 : IspMinimal.Tower}

/-- **C4.2a.**  Paper (3): ½ Σ_± ‖V_m^± v‖² ≤ ‖v‖². -/
theorem card_pyth (n : ℕ) (v : 𝔗.K (n + 1)) :
    (‖𝔗.Vm n v‖ ^ 2 + ‖𝔗.Vp n v‖ ^ 2) / 2 ≤ ‖v‖ ^ 2 :=
  𝔗.pyth n v

/-- **C4.2b.**  Paper (3): V⁻_m b = b for b ∈ K_{m−1}. -/
theorem card_Vm_V (n : ℕ) (b : 𝔗.K n) : 𝔗.Vm n (𝔗.V n b) = b :=
  𝔗.Vm_V n b

/-- **C4.2c.**  Paper (3): V⁺_m b = b for b ∈ K_{m−1}. -/
theorem card_Vp_V (n : ℕ) (b : 𝔗.K n) : 𝔗.Vp n (𝔗.V n b) = b :=
  𝔗.Vp_V n b

end CardC42
-- ==== Card_C5_3.lean ====
/- Card C5.3 — paper §5: the Splitting step and the budget ρ_N, lifted from the Tower.

Paper, §5 "Splitting": "For any family A_s ∈ I₁(T_n), with C = E_s(V^s)*A_sV^s, there is
A ∈ I₁(T_N) with ‖A − C‖ ≤ ρ_N := Σ_{n<m≤N} γ_m."

Artefact: IspMinimal.splitting (Minimal/Tower.lean:374) is the paper's sentence — its docstring
reads "**Splitting** (paper): for any family A_s ∈ I₁(T_n) there is A ∈ I₁(T_N) with
‖A − C‖ ≤ ρ_N" — and IspMinimal.rho (Minimal/Tower.lean:365) is the paper's budget, with its
own docstring "Paper: ρ_N := Σ_{n<m≤N} γ_m with n = b, N = b + k".

What this card does: it lifts the paper's Splitting sentence out of the artefact's record, and
unfolds ρ_N so that the paper's *sum* is visible in the card rather than hidden behind a def.

Evidence label: KERNEL_CHECKED (this file). -/

namespace CardC53

open Polynomial Module
open scoped InnerProductSpace

variable {𝔗 : IspMinimal.Tower}

/-- **C5.3a.**  The paper's Splitting step: for any family A_s ∈ I₁(T_n), with C the averaging,
there is A ∈ I₁(T_N) with ‖A − C‖ ≤ ρ_N. -/
theorem card_splitting (b k : ℕ) (A : (Fin k → Bool) → (𝔗.K b →L[ℂ] 𝔗.K b))
    (hA : ∀ s, A s ∈ IspMinimal.I1 (𝔗.T b)) :
    ∃ A' ∈ IspMinimal.I1 (𝔗.T (b + k)), ‖A' - 𝔗.Cop b k A‖ ≤ 𝔗.rho b k :=
  𝔗.splitting b k A hA

/-- **C5.3b.**  The paper's budget ρ_N := Σ_{n<m≤N} γ_m, with n = b and N = b + k, unfolded. -/
theorem card_rho (b k : ℕ) :
    𝔗.rho b k = ∑ j ∈ Finset.range k, 𝔗.gam (b + 1 + j) := rfl

end CardC53
-- ==== axiom audit ====
#print axioms CardC12.card_thm11_with_norm
#print axioms CardC42.card_pyth
#print axioms CardC42.card_Vm_V
#print axioms CardC42.card_Vp_V
#print axioms CardC53.card_splitting
#print axioms CardC53.card_rho
