import Mathlib.Data.Fin.Basic
import Mathlib.Data.Polynomial.Basic

open Polynomial

-- (1) Fin.ext with a val hypothesis
example (a b : Fin 7) (h : a.val = b.val) : a = b := by
  exact Fin.ext h

-- (2) Fin.mk_val
example (n : ℕ) (h : 5 < n + 1) : (⟨5, h⟩ : Fin (n + 1)).val = 5 := by
  simp only [Fin.mk_val]

-- (3) Fin.last unfolds to a structure literal
example (n : ℕ) : (Fin.last n : Fin (n + 1)).val = n := by
  rfl

-- (4) the OfNat instance on Fin (n+1)
example (n : ℕ) : ((0 : Fin (n + 1)) : ℕ) = 0 := by
  rfl

-- (5) the index transport used by the card
example (D₀ : ℕ) : (⟨(D₀ + 1) - 1, by omega⟩ : Fin (D₀ + 1)) = Fin.last D₀ := by
  apply Fin.ext
  simp only [Fin.mk_val, Fin.last]
  omega

-- (6) the OfNat index against an explicit Fin.mk index
example (D₀ : ℕ) (u : Fin (D₀ + 1) → ℂ) (h : u 0 = -1) : u ⟨0, by omega⟩ = -1 := by
  exact h

-- (7) ▸ orientation check
example (D₀ : ℕ) (u : Fin (D₀ + 1) → ℂ) (h : u (Fin.last D₀) = 1)
    (heq : (⟨(D₀ + 1) - 1, by omega⟩ : Fin (D₀ + 1)) = Fin.last D₀) :
    u ⟨(D₀ + 1) - 1, by omega⟩ = 1 := by
  rw [heq]
  exact h
