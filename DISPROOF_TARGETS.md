# Disproof-target ledger — paper §§1, 3, 5, 6

*Artefact:* `/workspace/isp_lean/isp-hilbert-spaces` (commit `6bb031d7ecd6f25331359cd20e5d4333f389da9b`)
*Paper:* `paper.tex` (Claude/Anthropic, 14 Nov 2026)
*Cards:* `HEXAGON/cards/Card_D1_1.lean`, `Card_D3_1.lean`, `Card_D5_1.lean`, `cards/disproof_d6_scan.py`
*Date:* 2026-12-11

---

## 0. What a "disproof target" is here

A disproof target is a **falsification probe**: a load-bearing leaf of the paper's argument, paired
with a *concrete test* that could make it fail, and with the theorem card that realises the test.
The probe may end in three ways, and all three are successes:

| outcome | meaning |
|---|---|
| **DISPROVED** | the probe fired; the paper's claim (or the paper↔artefact correspondence) fails |
| **KILLED** | the probe was a candidate disproof and it does not fire — the claim survives it |
| **OPEN** | the probe did not fire, but only because the corresponding artefact statement is *weaker* than the paper's proof needs; the gap is recorded with a fix |

This follows the wormhole discipline (one interface; transplant a mechanism; **name what does not
transplant**; a disproof is a first-class success) and the DIFFO discipline (the copy must be named
explicitly, because the copy choice decides the verdict; a checker that cannot fail is worse than
no checker).

**The four layers are kept separate throughout** (never promoted):

* (i) *formal derivability* — the kernel accepts it;
* (ii) *statement ↔ paper fidelity* — the Lean statement says what the paper says;
* (iii) *Lean route ↔ paper analytic argument* — the proof is the paper's proof;
* (iv) *mathematical correctness* — the paper's argument is right.

A successful build is evidence for (i) only.

**Evidence labels:** `KERNEL_CHECKED`, `SOURCE_LOCATED`, `NEW_FORMALISATION`,
`REFUSAL_TO_CERTIFY`.  No label is ever promoted.

---

## 1. Summary

| # | Section | Probe | Card | Outcome |
|---|---|---|---|---|
| D1.1 | §1 | Which operator is the operator of Theorem 1.1? | `Card_D1_1.lean` | **CLOSED** at the interface level (transfer proved); the operator itself still not built |
| D1.2 | §1 | Is the tower real, or is the theorem vacuous? | — (source) | **KILLED**: the tower is constructed |
| D1.3 | §1 | Is the identification with ℓ² proved? | — (source) | **KILLED**: `exists_embed` proves it |
| D1.4 | §1 | The clause ‖T‖ ≤ 1 | `Card_C1_2/1_3` | **CLOSED** (earlier tranches) |
| D1.5 | §1 | The quantifier "only {0} and ℓ²" | `Card_C1_3` | **CLOSED** (earlier tranches) |
| D3.1 | §3 | Does Lemma 3.2's *statement* license the paper's *proof* of Reach? | `Card_D3_1.lean` | **OPEN**: the statement is genuinely weaker (firing control); the proof is sound; one-line fix |
| D3.2 | §3 | Is Reach proved, or assumed at the tower level? | — (source) | **KILLED**: proved at block level, discharged into the tower |
| D3.3 | §3 | Is Split proved, or assumed at the tower level? | — (source) | **KILLED**: same |
| D3.4 | §3 | Is the artefact's Lemma 3.1 the paper's Lemma 3.1? | `Card_D3_1.lean` | **CLOSED** (statement-equivalent; different proof route) |
| D5.1 | §5 | How much slack is there in the Fibers margin? | `Card_D5_1.lean` | **CLOSED with a certificate**: exact range ε < 1/(2+4√2) ≈ 0.130612 |
| D5.2 | §5 | Does the 2δ_N deviation break the Limit step? | `Card_D5_1.lean` | **KILLED**: δ_N ≥ µ/8 still contradicts δ_N → 0 |
| D5.3 | §5 | Is the paper's C (the mean) the artefact's Cop? | `Card_C5_2.lean` | **CLOSED** (earlier tranche) |
| D5.4 | §5 | The paper's extensions Â | — | **OPEN** (layer iii): not built; the compressed route replaces them |
| D5.5 | §5 | The paper's (4) second estimate, globally | — | **OPEN** (layer iii), recorded by the authors at paper.tex:113 |
| D6.1 | §6 | "It contains no sorry" — which scope? | `disproof_d6_scan.py` | **PARTLY REFUTED as written**: true of the import closure, false of the repository |
| D6.2 | §6 | "declares no axioms" | `disproof_d6_scan.py` | **CLOSED** (clean) |
| D6.3 | §6 | "depend on no axioms other than the three" | `disproof_d6_scan.py` | **CLOSED** (clean over 157 declarations) |
| D6.4 | §6 | "Lean 4.34.1 and Mathlib at commit d13f23b7" | `disproof_d6_scan.py` | **CLOSED** (matches the checkout) |
| D6.5 | §6 | "two external checkers … accepted the export" | `disproof_d6_scan.py` | **REFUSAL_TO_CERTIFY** (unverifiable here) |
| D6.6 | §6 | "The formalization follows this paper item by item" | — (copy census) | **PARTLY REFUTED**: four items have no Lean counterpart |

**No probe produced a DISPROVED.**  Two probes produced a *partial refutation of the paper's own
text* (D6.1, D6.6) and one produced a *weakening of an artefact statement* (D3.1).  Five probes were
KILLED, i.e. the paper's argument survived a concrete attempt to break it.  That is the honest
result: the load-bearing mathematics of §§3–5 checks out under machine verification of its
*numerics* and *interfaces*; the open exposures are of the **fidelity** kind, and they are
recorded with fixes.

---

## 2. §1 — the theorem (paper.tex:33, 36; paper.tex:88-95; paper.tex:118-121)

### D1.1 · Which operator is the operator of Theorem 1.1? — CLOSED at the interface level

**Leaf.** Theorem 1.1 (paper.tex:33) asserts the existence of *a* bounded operator on ℓ².  The
paper's §4 (paper.tex:94-95) defines it: the **norm limit of the extensions** T̂_n of T_n to ℓ².
The artefact (DEVIATIONS.md, paper.tex:113) defines a **different** operator: the strong limit of
the compressions T_n P_n (`Minimal/Limit.lean:270`).

**Artefact counterpart.** `IspMinimal.exists_limit_op` (Minimal/Limit.lean:270) gives
‖T‖ ≤ 1 and ∀ n v, ‖T (J n v) − J n (T_n v)‖ ≤ 2 τ_{n+1} ‖v‖ — an *approximate* identity.
The paper's operator satisfies the **exact** identity T̂ (J n b) = J_n (T_n b), because T̂_n
is the extension of T_n and agrees with it on K_n.

**Probe.** Does the artefact's theorem cover the paper's operator?

**Card `Card_D1_1.lean` (KERNEL_CHECKED).**
* `card_dense_determines_operator` — density determines the operator (the paper's "We fix such
  an equivalence", paper.tex:94).
* `card_paper_operator_satisfies_interface` — **the transfer**: any operator with the paper's
  exact identity satisfies the artefact's `IsLimit` interface with **zero** error, hence
  `Tower.no_invariant_subspace` applies to it.
* `card_paper_operator_has_no_invariant_subspace` — the paper's Theorem 1.1 for the paper's
  operator.
* `card_control_approximate_does_not_force_exact` — **firing negative control**: the approximate
  identity does not entail the exact one.

**Layers.** (i) KERNEL_CHECKED. (ii) the *statement* of Theorem 1.1 is the paper's ✓. (iii) the
*route* differs: the artefact's operator is a different object; the transfer closes the gap at the
interface level but the paper's T̂_n are still not built. (iv) not addressed.

**Residual.** Building the extensions T̂_n would let the paper's §5 be replayed verbatim (D5.4).
Not attempted: it needs the paper's Â-style machinery (Level C, ≈ 1 week).

### D1.2 · Is the tower real? — KILLED

**Leaf.** A theorem about "any tower" is vacuous if no tower exists; then Theorem 1.1 does not
follow from the development.

**Artefact counterpart.** `IspMinimal.tower` (`Minimal/Construction.lean:187`) is a concrete
`Tower`, built by `Level.exists_next` (`Minimal/Construction.lean:118`) from
`IspMinimal.lemma2` (`Minimal/Lemma2.lean:45`) applied to the base level (ℂ, 0).

**Verdict.** The tower exists and is not vacuous; `IspMinimal.exists_no_invariant_subspace`
(`Minimal/Main.lean:30`) is a theorem about it.  KILLED (SOURCE_LOCATED).

### D1.3 · Is the ℓ² identification proved? — KILLED

**Leaf.** paper.tex:94: "The completion of ⋃ K_m is … infinite-dimensional; so it is unitarily
equivalent to ℓ².  We fix such an equivalence."

**Artefact counterpart.** `IspMinimal.exists_embed` (`Minimal/Limit.lean:128`) builds compatible
isometries J n : K_n → ℓ² with dense union — the Lean form of the paper's sentence.
KILLED (SOURCE_LOCATED).

---

## 3. §3 — the step (paper.tex:52-68, 71-83)

### D3.1 · Lemma 3.2's statement vs. the paper's proof of Reach — OPEN (one-line fix)

**Leaf.** Lemma 3.2 (paper.tex:60-68) announces D ≥ 3.  Its proof of Reach (paper.tex:79) needs

      Q − d² ≥ d² + d        (Q = d·D)      ⟺      D ≥ 2d + 1 .

In the artefact's indexing (paper's d = artefact's q; paper's D = artefact's d+1;
Q = q·(d+1)) this is 2q ≤ d.  The artefact's `lemma2` (`Minimal/Lemma2.lean:45`) states
only 2 ≤ d — the paper's D ≥ 3.

**Probe.** Is the stated bound enough to run the paper's proof?  **No** — and this is not
cosmetic: q = 3, d = 2 satisfies the statement's 2 ≤ d and violates Q − q² ≥ q² + q
(0 ≥ 12 fails).

**Card `Card_D3_1.lean` (KERNEL_CHECKED).**
* `card_paper_lemma32` — the pairing: the paper's Lemma 3.2 with (a), (b), (c) from the
  artefact's `lemma2` (NEW_FORMALISATION; the pairing is nowhere stated in the artefact).
* `card_reach_needs_two_q_le_d` — the proof-critical inequality is **equivalent** to 2q ≤ d.
* `card_control_lemma32_statement_is_insufficient` — **firing negative control**.
* `card_multipliers_supply_the_bound`, `card_qual_reach_requires_the_bound` — the bound **is**
  available (`exists_multipliers`, Minimal/Lemma1.lean:297) and **is** used (`qual_reach` takes
  2q ≤ d as an explicit hypothesis, Minimal/Lemma2Reach.lean:42).  So the artefact's *proof* is
  sound; only its *statement* is weaker than the paper's proof needs.

**Verdict.** Layer (iii) exposure, precisely located.  **Fix:** strengthen `lemma2`'s conclusion to
expose 2q ≤ d — the proof already has it in hand.

### D3.2 / D3.3 · Are Reach and Split proved, or assumed at the tower level? — KILLED

**Leaf.** `Tower.reach` (Minimal/Tower.lean:99) and `Tower.split` (Minimal/Tower.lean:104) are
*fields* of the `Tower` structure: at the tower level they are assumptions, and a theorem about
"any tower" would be vacuous without them.

**Artefact counterpart.** `Minimal/Construction.lean:189-190` discharges them from
`IspMinimal.lemma2` (`Minimal/Lemma2.lean:45`), whose Reach half is `reach_of_qual`
(`Minimal/Lemma2Reach.lean:86`, on top of the algebra `qual_reach`, :42) and whose Split half
is `IspMinimal.split` (`Minimal/Lemma2Split.lean:310`).

**Verdict.** Both are proved, not assumed; the tower is not vacuous.  KILLED (SOURCE_LOCATED).
Note for the DIFFO copy census: the Split family has 15 candidate declarations
(`cards/diffo_copy_census.md`); the *route* copy is `lemma2`, the *raw* copy is
`IspMinimal.split` (15 preconditions), and the *statement* copy is `Tower.split` — the census
must name which one a verdict is computed on.

### D3.4 · Is the artefact's Lemma 3.1 the paper's Lemma 3.1? — CLOSED

**Leaf.** paper.tex:53: "For d ≥ 1 and τ ∈ (0,1] there are D ≥ 2d+1 and complex u_0 = −1,
u_{D−1} = 1, |u_j| ≤ τ otherwise, with ∏_j(1 − u_j z) ≡ 1 mod z^d."

**Artefact counterpart.** `IspMinimal.exists_multipliers` (`Minimal/Lemma1.lean:297`) states
∃ d, 2q ≤ d ∧ 1 ≤ d ∧ ∃ u : Fin (d+1) → ℂ, u 0 = −1 ∧ u (Fin.last d) = 1 ∧ (∀ t, t ≠ 0 →
t ≠ Fin.last d → ‖u t‖ ≤ r) ∧ X^q ∣ (∏ (1 − u t X)) − 1.  With D = d+1 this is the paper's
statement (D ≥ 2q+1 ✓, the endpoints ✓, the modulus ✓); the artefact takes r > 0 and
internally uses τ = min r 1, which is equivalent.

**Verdict.** Statement-equivalent ✓ (layer ii).  The *proof* is a different one (the artefact
truncates Σ h_k z^{2k} with a different ν bound), so the route differs (layer iii).
CLOSED (SOURCE_LOCATED + `Card_D3_1.lean`).

---

## 4. §5 — the proof (paper.tex:100-108)

### D5.1 · The Fibers margin — CLOSED with a quantitative certificate

**Leaf.** paper.tex:102: ‖V_n^-V^sv‖ ≥ 7/8 − √2/4 > ½.  This is the **tightest numerical leaf of
the whole paper**: it is equivalent to 2√2 < 3, and it is the only thing between the Fibers
step and the Reach hypothesis failing.

**Probe.** How much slack does the leaf have?  Any disproof must exceed it.

**Card `Card_D5_1.lean` (KERNEL_CHECKED).**  With ε the constant in "within ε of ξ"
(the paper: ε = 1/8), Chebyshev at threshold θ = 2ε keeps at most a quarter of the sign
strings bad, and for a good s

      ‖V_n^-V^sv‖ ≥ ‖a‖ − √2·θ = 1 − ε − 2√2·ε ,

so the Reach hypothesis > ½ holds **iff** ε·(1 + 2√2) < ½, i.e.

      ε  <  1 / (2 + 4√2)  ≈  0.130612 .

The paper's ε = 1/8 = 0.125 therefore sits at ≈ 96 % of the way to the boundary — a **relative
slack of ≈ 4.5 %**.  Theorem names: `card_reach_margin`, `card_reach_margin_stable`,
`card_reach_margin_exact`, `card_paper_epsilon_ok`.

**Layers.** (i) KERNEL_CHECKED. (ii) the *constant* is the paper's ✓. (iii) the artefact's
`Tower.fibers` (Minimal/Tower.lean:412) bakes in 1/8 and 1/4; the card certifies the
numerics the artefact relies on. (iv) the certificate bounds how much a perturbation could be
absorbed before the argument fails — it is a statement about the paper's slack, not a proof of
correctness.

**Referee's use.** Any claimed disproof of the paper's §5 must move the constant by more than
4.5 %, or attack the Chebyshev counting, or attack the √2 Lipschitz bound of V^-.

### D5.2 · Does the 2δ_N deviation break the Limit step? — KILLED

**Leaf.** The artefact's `Tower.limit_step` (Minimal/Limit.lean:451) concludes µ/4 ≤ 2δ_N where
the paper (paper.tex:107) concludes Re⟨q(T)ξ, ζ⟩ ≥ µ/4 − δ_N > 0.  The factor 2 is a documented
deviation (paper.tex:113) and looks like a broken step: if the proof needs δ_N < µ/4 and the
artefact only gets δ_N < µ/8, the contradiction may fail.

**Probe.** Does µ/4 ≤ 2δ_N still contradict δ_N → 0?

**Card `Card_D5_1.lean` (KERNEL_CHECKED).**  Yes:
* `card_limit_step_forces_delta` — µ/4 ≤ 2δ_N with µ > 0 forces δ_N ≥ µ/8;
* `card_limit_step_still_contradicts` — with the paper's hypotheses (orthogonality for all
  polynomials, unit ξ, ζ, P_bξ within 1/8) the artefact's own `limit_step` and
  `proj_tendsto` yield `False`.  **The candidate disproof is killed.**
* `card_control_2delta_is_not_delta` — **firing negative control**: µ/4 ≤ 2δ does *not* imply
  µ/4 ≤ δ (µ = 1, δ = 1/5).  The deviation is a genuine weakening of the *statement*, and
  only harmless because δ_N → 0.

### D5.3 · The paper's C (the mean) versus the artefact's Cop — CLOSED

Earlier tranche: `Card_C5_2.lean`, `mean_eq_Cop` — the mean E_s (V^s)* A_s V^s *is* the
artefact's recursion-defined `Cop`, proved by the inner-product identity and the separation of
the inner product.  The paper's ‖A − C‖ now has a Lean counterpart as stated.

### D5.4 · The paper's extensions Â — OPEN (layer iii)

**Leaf.** The paper's Limit step (paper.tex:106) uses Â = q(T̂_N) — the extension of the
polynomial in T_N — and the bound ‖q(T) − Â‖ ≤ 4L_N τ_{N+1} ≤ γ_{N+1}.  The artefact does
not build Â (paper.tex:113: "the operators Â are not built") and replaces the step by the
compressed estimate `aeval_inter` (Minimal/Limit.lean:343).

**Probe.** Is the paper's Limit step formally verified anywhere?  No — only a *different* Limit
step is.

**Verdict.** OPEN, layer (iii), by the authors' own admission.  Plan: build the extensions
(≈ 1 week, Level C) or restate the paper's Limit step in the compressed form so that the paper and
the artefact agree on what is proved.

### D5.5 · The paper's (4), second estimate — OPEN (layer iii), recorded

paper.tex:95: ‖T − T̂_n‖ ≤ 2τ_{n+1}; paper.tex:113: "the second estimate in (4) is proved on
K_n only".  The artefact's `exists_limit_op` indeed gives the compressed form.  Recorded, not
disproved.

---

## 5. §6 — the formalisation (paper.tex:113, 115)

**Card.** `cards/disproof_d6_scan.py` (plus the kernel transcript `cards/artefact_axioms.out`).

### D6.1 · "It contains no sorry" — PARTLY REFUTED as literally written

paper.tex:115: "The development uses Lean 4.34.1 and Mathlib at commit d13f23b7.  It contains no
sorry, declares no axioms, and its theorems depend on no axioms other than propext,
Classical.choice and Quot.sound."

* **Import closure** of `Statement.lean + Solution.lean + Minimal/Main.lean`: **13 files, 0
  banned tokens** ✓ — the development proves its theorems with no sorry.
* **Repository as a whole**: **`Challenge.lean` carries 3 sorrys** (lines 16, 19, 22).  It is
  outside the import closure *by design*; its docstring says it holds "the theorems of
  Solution.lean, with sorry in place of their proofs, for the tool Comparator".

**Verdict.** The sentence is **true of the development and false of the repository**; the paper's
wording does not distinguish them.  *This is a refutation of the literal wording, not of the
mathematics.*  **Fix:** replace "It contains no sorry" by "The development — the import closure
of `Solution.lean` — contains no sorry; `Challenge.lean` is a separate file of statements
with sorry, used by the Comparator, and nothing imports it."

### D6.2 · "declares no axioms" — CLOSED

No axiom/opaque declaration anywhere in the tree ✓.

### D6.3 · "depend on no axioms other than the three" — CLOSED

From the kernel's own `#print axioms` transcript: the five main theorems depend on exactly
[propext, Classical.choice, Quot.sound]; over all **157** declarations in the transcript, the
axiom names outside that set are **none** (in particular no sorryAx).

### D6.4 · "Lean 4.34.1 and Mathlib at commit d13f23b7" — CLOSED

Toolchain file `leanprover/lean4:v4.34.1`; the checked-out Mathlib is
`d13f23b723b8a846827a245b89c10fc7d3f11612` — the commit the paper names (the lakefile pins the
*tag* `v4.34.1`, which resolves to it).

### D6.5 · "two external checkers … accepted the export" — REFUSAL_TO_CERTIFY

Not reproducible in this environment: no Rust or Go toolchain, and a second Lean toolchain (needed
to cross-check an export) needs ≈ 6.4 GB against a 5 GB cgroup.  Recorded as **UNVERIFIED**, not
as false.

### D6.6 · "The formalization follows this paper item by item" — PARTLY REFUTED

paper.tex:113 claims the formalisation "follows this paper item by item".  The copy census
(`cards/diffo_copy_census.md`) and the cards show four items with **no Lean counterpart**:

1. the paper's **(3)** as an equality (V_m^± b = b is in the artefact only for the *embedded*
   copy; the paper's statement is about the step's own V^±);
2. the paper's **(4)** second estimate as a *global* operator-norm statement (D5.5);
3. the paper's **Â** (D5.4);
4. the paper's **δ_N** constant (the artefact's 2δ_N, D5.2 — harmless but different).

**Fix.** Add a per-item concordance table to the paper (the cards campaign is building it:
`HEXAGON/concordance_manifest_v2.json`), and mark the four items as deviations in DEVIATIONS.md.

---

## 6. What would actually falsify the theorem

Ranked by cost, for a reader who wants to attack the paper rather than its formalisation:

1. **Push the Fibers constant past ε = 1/(2+4√2) ≈ 0.130612** — the certificate says any such
   attack must exceed 4.5 % (D5.1).  Note that the paper *chooses* 1/8, so this is a route to
   a *different*, better theorem, not to a refutation — unless the constant is forced elsewhere.
2. **Break Reach (Lemma 3.2(b)) at some level.**  The artefact proves it
   (`reach_of_qual`, Minimal/Lemma2Reach.lean:86) but the proof replaces the paper's "minimum of
   φ" by a finite-subcover argument; the µ obtained is 1/(n+1) for some n, not the
   paper's minimum.  A disproof would have to show the *tower* cannot supply the hypotheses of
   `qual_reach` at some level — the artefact says it can (`Tower.reach` is discharged), so the
   attack surface is the *level* construction, i.e. `Level.exists_next`.
3. **Break the γ-budget.**  γ_{n+1} ≤ 2^{−n−3} min(µ_0..µ_n) (paper.tex:89) is a choice, and
   the artefact makes it explicitly (`Construction.lean:120`).  The only way to break it is to
   show that some µ_k is forced to be too small — i.e. that the Reach constant cannot be
   chosen freely.  **Open, unproved.**
4. **Attack the Limit step's constants.**  D5.2 shows the 2δ_N is harmless; D5.1 shows the
   margin is 4.5 %.  Both attacks are closed.
5. **The only *external* attack is the external-checker claim** (D6.5) — currently
   REFUSAL_TO_CERTIFY, and the only one that could turn a "the kernel agrees" into a "the kernel
   disagrees".

---

## 7. Reproduce

    # the three Lean cards (serialised: each elaboration peaks at ~4.3 GB RSS)
    cd /workspace/isp_lean/build434
    for f in Card_D1_1 Card_D3_1 Card_D5_1; do ELAN_HOME=/workspace/.elan PATH=/workspace/.elan/bin:$PATH HOME=/workspace/.home lake env lean -DautoImplicit=false /workspace/HEXAGON/cards/$f.lean; done

    # the §6 scanner (no Lean needed)
    python3 /workspace/HEXAGON/cards/disproof_d6_scan.py

    # the axiom audit of every card theorem
    bash /workspace/HEXAGON/cards/card_axiom_audit_all.sh      # -> cards/card_axiom_audit_all.out

    # the anchor check (paper.tex / artefact file:line / card declarations / Mathlib anchors)
    python3 /workspace/HEXAGON/cards/cards_anchor_check.py

---

## 8. Files

| file | content |
|---|---|
| `HEXAGON/DISPROOF_TARGETS.md` | this ledger |
| `HEXAGON/cards/Card_D1_1.lean` / `CARD_D1_1.md` | §1: the operator-identity transfer |
| `HEXAGON/cards/Card_D3_1.lean` / `CARD_D3_1.md` | §3: Lemma 3.2's statement vs. its proof |
| `HEXAGON/cards/Card_D5_1.lean` / `CARD_D5_1.md` | §5: the margin and the 2δ_N |
| `HEXAGON/cards/disproof_d6_scan.py` / `CARD_D6_1.md` | §6: the five clauses, with two controls |
| `HEXAGON/cards/diffo_copy_census.md` | the copy census used for D3.2/D3.3/D6.6 |
