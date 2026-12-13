# Comparative audit — one instrument, two artefacts

*Recorded 2026-12-13. Scope decision: the deposit becomes a comparative study (the contributor's
choice). This file is the evidence for the comparative part; the manuscript rewrite that follows from it
is the next step.*

**Artefact A** — `anthropics/formal-math`, directory `isp-hilbert-spaces`, commit
`6bb031d7ecd6f25331359cd20e5d4333f389da9b` (2 December 2026): *A counterexample to the invariant subspace
problem on ℓ²*, by Claude (Anthropic). Lean 4.34.1, Mathlib `d13f23b7`.

**Artefact B** — `github.com/DaidipyaMathur/ISP-LP`, `arXiv:2612.12033` (7 December 2026): *Bounded linear
operators without non-trivial closed invariant subspaces on $L^p(\mathbb{N}\times[0,1),\mathbb{C})$ for
$1<p<\infty$*, by Daidipya Mathur and Devansh Gupta. Lean `v4.34.1`, Mathlib `d13f23b7` — **the same pins**.

---

## 0. B is built on A — and says so

Artefact B is not an independent attempt at the same theorem; it is an extension of A, and it discloses this
in three places:

* `Statement.lean:1-5` — *"Copyright (c) 2026 Anthropic, PBC. All rights reserved. Modifications Copyright
  (c) 2026 Daidipya Mathur."*;
* `lakefile.toml:1` — the project is still named `isp-hilbert-spaces`;
* the paper, Remark 9.4 (main__1_.tex:455) — *"the algebraic core (the Multiplier Lemma, the construction
  of $R$, and the base structure of the Step Lemma) adapts and extends Anthropic's ℓ² formalization, while
  the ℓ^p-block infrastructure, … are new."*

The Lean module names are the same too: `Minimal/Lemma1.lean`, `Minimal/Lemma2.lean`,
`Minimal/Lemma2Reach.lean`, `Minimal/Lemma2Setup.lean`, `Minimal/Lemma2Split.lean`, `Minimal/Blocks.lean`.

**This is the shape of the derivative-work question, answered by the artefacts themselves.** B credits A,
names what it reuses and what it adds, and pins the same toolchain. The audit question for A is therefore
not *"is this novel?"* but *"does what A claims hold, and what does A's code inherit into the field?"*.

---

## 1. The instrument runs on B — same checker, same controls

`HEXAGON/_build_lp_manifest.py` builds a manifest for B by the same discipline as the first artefact's
builder: **every paper quotation is extracted** from the paper source by marker (never transcribed; an
ambiguous marker aborts the build) and **every Lean anchor is verified** to declare the cited symbol at the
cited line (a mismatch aborts the build).

The same checker, `HEXAGON/cards/concordance_cards_check.py`, run on `HEXAGON/concordance_manifest_lp.json`:

```
rows: 13   anchor exact 13, weak 0, fail 0
cites failed: 0
paper refs: verified 13 (of which 0 Lean-only rows), VACUOUS (no quote) 0, failed 0
M1 shift an anchor by +2 lines                 DETECTED  (ANCHOR)
M2 cite a non-existent lemma                   DETECTED  (CITES)
M3 fabricate a paper quote                     DETECTED  (PAPER)
M4 point a row at the wrong file               DETECTED  (ANCHOR)
M5 relabel a paper-backed row as lean_only     DETECTED  (PAPER)
M6 strip the paper quote from a paper-backed row DETECTED (PAPER)
rows whose status changes when that row alone is corrupted: 13 of 13
VERDICT: CONCORDANCE HOLDS (exact anchors, paper refs verified, controls fire)
```

The rows pair B's paper statements with B's declarations: `Solution.allLp` (`Solution.lean:19`) with
Theorem 1.1; `Solution.hilbert_space_form` (`:59`) with the Hilbert-space corollary; `Solution.onL2`
(`:97`) with the ℓ² corollary; `Solution.not_ISP` (`:64`) with the scope remark; `IsBlock.reach`
(`Minimal/Blocks.lean:446`) with the Block Reachability lemma; `exists_multipliers`
(`Minimal/Lemma1.lean:298`) with the Multipliers lemma; `lemma2` (`Minimal/Lemma2.lean:42`) with the Step
Lemma; `qual_reach` (`Minimal/Lemma2Reach.lean:22`) with part (Reach); `split`
(`Minimal/Lemma2Split.lean:323`) with part (Split); `splitting` and `fibers` (`Minimal/Tower.lean:405`,
`:454`) with the tower lemmas; `no_invariant_subspace` (`Minimal/Limit.lean:494`) with the limit-operator
theorem; `exists_no_invariant_subspace` (`Minimal/Main.lean:19`) with the L^p instantiation.

---

## 2. Finding C1 — the statement gap is **inherited**, not fixed

A's D3.1: `IspMinimal.lemma2` (`Minimal/Lemma2.lean:45`) concludes only `2 ≤ d`, while the Lean Reach
lemma `qual_reach` (`Minimal/Lemma2Reach.lean:42`) *demands* `2 * q ≤ d` as an explicit hypothesis; the bound
is supplied inside the proof by `exists_multipliers` (`Minimal/Lemma1.lean:297`) and is not exposed in the
statement.

**B reproduces the same shape, five days later.**

| | A (Anthropic, ℓ²) | B (Mathur–Gupta, L^p) |
|---|---|---|
| the Step-Lemma statement | `lemma2` concludes `2 ≤ d` (`Minimal/Lemma2.lean:45`) | `lemma2` concludes `2 ≤ d` (`Minimal/Lemma2.lean:42`) |
| the paper's Step-Lemma statement | *"There are $D \ge 3$"* (paper.tex:61) | *"there exist an integer $d \ge 2$"* (main__1_.tex:231) |
| where the bound comes from | `exists_multipliers` gives `2 * q ≤ d` (`Minimal/Lemma1.lean:297`) | `exists_multipliers` gives `2 * q ≤ d` (`Minimal/Lemma1.lean:298`) |
| who consumes it | `qual_reach` requires `(hd : 2 * q ≤ d)` (`Minimal/Lemma2Reach.lean:42`) | `qual_reach` requires `(hd : 2 * q ≤ d)` (`Minimal/Lemma2Reach.lean:22`) |

Both papers' proofs are fine: B's proof says *"Let $d \ge 2q_{0}$ (hence $d \ge 2$) … be given by
Lemma 3.1 (Multipliers)"* (main__1_.tex:244), and the Multipliers lemma's statement does say
*"there exist an integer $d \ge 2q_{0}$"* (main__1_.tex:165). The defect is in the **formalised statement**
of the Step Lemma, which is the artefact's public interface: a consumer of `lemma2` cannot obtain `2q ≤ d`
from it, and must re-derive it.

**Why it matters.** This is a pattern, not a slip: the statement is where the machine-written development
under-specifies, and the under-specification survived adaptation into a second, independently written paper
that advertises itself as extending the first. A one-line change in each file would close it.

---

## 3. Finding C2 — the same wording gap, in both artefacts, by two teams

`HEXAGON/cards/comparative_claims_scan.py` runs the *production* scanning functions of
`artefact_sorry_axiom_scan.py` against both roots by repointing its `ARTEFACT` global — one code path, two
artefacts — and ends with a planted-file control that must fire.

```
A  anthropics/formal-math (l^2)   files scanned: 16   import closure: 13 files
   sorry in the whole tree      : 1   (Challenge.lean)
   sorry in the import closure  : 0
   axiom/opaque declarations    : 0
   the paper's claim, cited by the scanner: paper:115  "The development uses Lean 4.34.1 and Mathlib at
   commit d13f23b7. It contains no sorry, declares no axioms, and its theorems depend o..."
   C1 'no sorry'  -> FALSE of the tree ; TRUE of the import closure
B  DaidipyaMathur/ISP-LP (L^p)   files scanned: 18   import closure: 14 files
   sorry in the whole tree      : 1   (Challenge.lean)
   sorry in the import closure  : 0
   axiom/opaque declarations    : 0
   the paper's claim, cited by the scanner: paper:455  "The entire proof has been machine-checked in
   Lean~4 (without sorry, depending solely on the standard axioms propext, Classic..."
   C1 'no sorry'  -> FALSE of the tree ; TRUE of the import closure
negative control (planted `sorry` must be detected): DETECTED
```

Both papers assert `no sorry`; in both, the claim is true of the import closure (what the theorems are
proved from) and false of the repository (each has a `Challenge.lean` with deliberate placeholders for the
Comparator). A's `Challenge.lean` has three `sorry`s, B's has nine.

**The comparative point.** The wording gap is *not* a quirk of one team: it is a property of the ecosystem
the two artefacts share — a Comparator-based workflow in which `Challenge.lean` must contain the statements
with holes — and the papers' blanket wording does not distinguish the two scopes. A reader of either paper
alone is misled in the same way.

---

## 4. Finding C3 — in B the Lean statement is **stronger** than the paper's theorem

Artefact B's `Statement.OnLp` (`Statement.lean:31-36`) requires
`‖T‖ ≤ 1 ∧ IsQuasinilpotent T ∧ (no non-trivial closed invariant subspace)`. The paper's Theorem 1.1
(main__1_.tex:55-61) asserts only `‖T‖ ≤ 1` and the absence of non-trivial closed invariant subspaces —
**no quasinilpotency**. The same holds for `OnL2` and `HilbertSpaceForm` against Corollaries 1.2 and 1.3.

This is the mirror image of A's D3.1: there the Lean statement is too *weak* for the proof route; here it is
too *strong* for the paper. B's `DEVIATIONS.md` §2 discusses *how* quasinilpotency is stated in Lean, but the
paper's headline theorem does not assert it, and the paper's Remark on quasinilpotency (main__1_.tex:446)
still treats it as an open speculation: *"it is natural to speculate whether a sufficiently rapid decay of
$\tau_{n+1}$ relative to $q_n$ could force $T$ to be quasinilpotent (as in Read 1997) … this remains open
for future investigation."*

**Why it matters mathematically.** A quasinilpotent counterexample settles the *quasinilpotent* case of the
invariant subspace problem — a distinct and historically central open question — not the general case. Our
first audit said exactly this of A's construction, where neither the paper nor the deviations file recorded
it. B's formalisation asserts it; B's paper does not. The gap has therefore **moved** rather than closed:
from a claim the paper does not make to a formalised statement the paper does not make.

---

## 5. What the comparison does and does not establish

* It does **not** bear on the truth of either theorem. Layer 4 is untouched.
* It does **not** establish that the mathematics is wrong; the findings are about statements, wording and
  what a formalised interface exposes.
* It **does** establish that the instrument transfers: one checker, one set of six negative controls, one
  redundancy sweep, one claim scanner, run unchanged over two artefacts by two teams, with the controls firing
  on both.
* It **does** establish a pattern that no single-artefact audit could have produced: the statement gap is
  inherited; the wording gap is shared; the quasinilpotency gap migrates from the artefact into the paper.

## 6. Open on B

* ~~The layer-1 kernel audit of B~~ — **done, 2026-12-13**: all eight theorems the artefact publishes in
  `Audit.lean` depend on exactly `propext`, `Classical.choice`, `Quot.sound`; probe exit 0; no `sorryAx`.
  See `DISPROOF_TARGETS_B.md` §3 and `axiom_audit_lp2.log`.
* The external-checker claim: B's paper does not claim one (only the Lean kernel and the CI's axiom grep), so
  C5 is *not applicable* for B — unlike A, where it is a refusal to certify.
* ~~The per-item census for B~~ — **done, 2026-12-13**; see §7 below.
* ~~A comparative ledger (targets D7.x for B)~~ — **done, 2026-12-13**; `DISPROOF_TARGETS_B.md`.

---

## 7. The per-item census for artefact B — every numbered item has a counterpart

*Run 2026-12-13. Method: the same census the first audit ran on artefact A (paper item → the declaration
that realises it, located by exact line). The paper's numbered items are the theorem environments at
`main__1_.tex`: `thm:main` :55, `cor:hilbert` :65, `cor:l2` :71, `lem:poly_bounds` :116, `def:block` :130,
`lem:block_reach` :136, `lem:multipliers` :163, `prop:exists_S` :198, `lem:step` :230, `lem:splitting` :339,
`lem:fibers` :347, `def:embed` :368, `thm:no_isp` :383; the numbered equations `eq:pyth` :153,
`eq:evalsep` :157, `eq:tail` :312, `eq:inter` :316, `eq:fiber_sum` :323, `eq:eval_cop` :329, `eq:lim_bounds` :389.

**Result: every one of them has a Lean counterpart.**

| paper item | Lean counterpart |
|---|---|
| Theorem 1.1 | `Statement.AllLp` (`Statement.lean`:35) → `Solution.allLp` (`Solution.lean`:19) |
| Corollary 1.2 | `Statement.HilbertSpaceForm` (`Statement.lean`:59) → `Solution.hilbert_space_form` (`Solution.lean`:59) |
| Corollary 1.3 | `Statement.OnL2` (`Statement.lean`:46) → `Solution.onL2` (`Solution.lean`:97) |
| Lemma 2.1 (polynomial bounds) | `Blocks.norm_aeval_le` (:205), `norm_aeval_intertwine` (:238), `norm_aeval_sub_le` (:253), `norm_aeval_le_of_coeff` (:260), `norm_aeval_sub_le_of_coeff` (:265) |
| Definition 2.2 (blocks, `L(t)`) | `Blocks.IsBlock` (:43), `Alg2` (:48), `I1` (:52), `l1` (:55), `ell` (:58), `CoeffBound` (:62), `exists_coeffBound` (:334), `Lconst` (:343) |
| Lemma 2.3 (block reachability) | `Blocks.IsBlock.reach` (:446) |
| `eq:pyth` | `Tower.pyth`, `Tower.pyth_dual` |
| `eq:evalsep` | `Tower.eval_sep` / `Link.eval_sep` (`Construction.lean`:103) |
| Lemma 3.1 (multipliers) | `Lemma1.exists_multipliers` (:298) |
| Proposition 3.2 (`S = x + εR`) | `Lemma2Setup.exists_S` (:428), `yOp` (:61), `yOp_commute` (:143), `yOp_pow_eq_zero` (:180), `homogenise` (:117), `span_lift_yOp` (:276) |
| Lemma 4.1(1) | `Lemma2.lemma2` (:42) |
| Lemma 4.1(2) Reach | `Lemma2Reach.qual_reach` (:22), `reach_of_qual` (:69) |
| Lemma 4.1(3) Split | `Lemma2Split.split` (:323), `split_one_sign` (:285) |
| §5 tower recursion | `Construction.Level` (:40), `baseLevel` (:57), `Level.exists_next` (:115), `levelSeq` (:200), `tower` (:225), `exists_tower` (:281) |
| `eq:tail` | `Tower.sum_gam_le` (:177) — the paper's exact form `μ_n(1/4 − 2^{−(k+2)})` |
| `eq:inter` | `Tower.inter`, `Tower.aeval_le` |
| `eq:fiber_sum` | `Tower.sum_norm_rpow_Vs_le` (:302), `sum_norm_rpow_Ws_le` (:317) |
| `eq:eval_cop` | `Tower.eval_Cop` (:379) |
| Lemma 6.1 (splitting) | `Tower.splitting` (:405) |
| Lemma 6.2 (fibers) | `Tower.fibers` (:454) |
| Definition 7.1 (tower embedding) | `Tower` record; `EmbedLp.towerEmbedData` (:803) |
| `eq:lim_bounds` | `Limit.IsLimit.aeval_inter`, `aeval_norm` |
| Theorem 7.2 (limit operator) | `Limit.exists_limit` (:244), `limit_step` (:369), `no_invariant_subspace` (:494) |
| §8 instantiation in `L^p` | `EmbedLp`: `cellInd_bisect` (:294), `cellAvg_bisect` (:445), `tower_dense` (:1461), `tower_dense_dual` (:2642), `exists_embed` (:2767); `Main.exists_no_invariant_subspace` (:19) |

**The two items with no counterpart are informal by construction:** Remark 9.1 (why `Ω = ℕ × [0,1)` is
the right ambient space) and Remark 9.3 (finite-dimensional numerical testability, including that `μ` is
non-constructive). The Lean side agrees with the second: `levelSeq` (`Construction.lean`:201) selects
each level with `Classical.choice`.

**This is the opposite of artefact A.** A's D6.6 found four manuscript items with no Lean counterpart.
B has none among its numbered items. Under the same instrument, the derivative artefact is *more*
complete in coverage and *equally* defective in interface shape.

---

## 8. Finding C4 — the mechanism behind C3: the constructions differ

C3 recorded that artefact B's *statement* asserts quasinilpotency while its *paper* does not. The census
made the mechanism visible.

* The paper's recursive step (`main__1_.tex`:297):
  `τ_{n+1} = min( τ_n/2, 2^{-(n+3)} μ_{min,n} / (24 L_n) )` — **two** terms.
* The Lean step (`Minimal/Construction.lean`:123–126): the same minimum **plus**
  `2^{-(finrank ℂ K_n)²} / (2 · finrank ℂ K_n)` — **three** terms.

The third term is the quasinilpotency decay, and it is load-bearing in the code: it is a field of the
construction (`Link.τ_quasinilp`, `Construction.lean`:86; `Tower.τ_quasinilp`, `Tower.lean`:133, whose
doc-comment names it), and it is exactly what the proof of quasinilpotency consumes
(`Tower.norm_pow_finrank_le`, `Limit.lean`:520 → `Tower.quasinilpotent`, `Limit.lean`:536).

**So the formalised tower is a sub-family of the paper's admissible towers.** It satisfies the paper's
hypotheses, so the paper's argument applies to it; but the paper's own recursion does not force the third
bound, and therefore does not deliver a quasinilpotent operator. That is consistent with the paper's
Remark 9.2 (main__1_.tex:446), which still treats the question as open, and inconsistent with the
artefact's public statement.

**Disclosure.** B is not silent: `DEVIATIONS.md` §2 records the third term and the elementary
division-with-remainder argument used in place of Gelfand's spectral-radius formula. The residue is that
the *paper* was not updated to match — a difference in kind from artefact A, whose construction change
was recorded by neither its paper nor its deviations file.

---

## 9. The comparative ledger (D7.x)

`DISPROOF_TARGETS_B.md` carries nine falsification probes against B's paper, with their outcomes:

| # | probe | outcome |
|---|---|---|
| D7.1 | Does `lemma2` license the proof of Reach? | **OPEN** — inherited from A's D3.1 |
| D7.2 | Does Theorem 1.1 assert what `OnLp` asserts? | **PARTLY REFUTED** — the statement is stronger |
| D7.3 | Is the Lean tower the paper's tower? | **OPEN** — a third `τ` term |
| D7.4 | "without `sorry`" — which scope? | **PARTLY REFUTED** — true of the closure, false of the repo |
| D7.5 | "solely the standard axioms" | **CLOSED** (clean) — all eight audited theorems depend on exactly the three standard axioms |
| D7.6 | Is every numbered item formalised? | **CLOSED** — all of them are |
| D7.7 | Does the deviations file describe this paper? | **PARTLY REFUTED** (minor) — two entries are not in the paper |
| D7.8 | Does B claim an external checker? | **NOT APPLICABLE** — it claims none |
| D7.9 | Is `μ` constructive? | **CLOSED** — `Classical.choice`, as the paper says |

**No probe produced a DISPROVED.** Both ledgers, read together:

| | artefact A | artefact B |
|---|---|---|
| probes | 20 | 9 |
| disproved | 0 | 0 |
| statement weaker than the proof route | D3.1 **OPEN** | D7.1 **OPEN** |
| statement stronger than the paper | — | D7.2 **PARTLY REFUTED** |
| construction differs from the paper | D1.1 | D7.3 **OPEN** |
| "no sorry" wording | D6.1 **PARTLY REFUTED** | D7.4 **PARTLY REFUTED** |
| item-by-item coverage | D6.6 **PARTLY REFUTED** (4 items missing) | D7.6 **CLOSED** (none missing) |
| external checker | D6.5 **REFUSAL_TO_CERTIFY** | D7.8 **NOT APPLICABLE** |

The comparative reading: **the instrument transfers and it discriminates.** Run unchanged over two
artefacts by two teams, it produces a different distribution of findings on each, and the three findings
that repeat across both — the under-specified statement, the wording gap, and a construction that is not
the paper's — are the ones that belong to the ecosystem rather than to either team.