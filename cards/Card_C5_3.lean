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
import Minimal.Tower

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
