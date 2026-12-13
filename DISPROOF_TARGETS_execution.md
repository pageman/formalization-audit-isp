# Disproof-target campaign — execution record

*Artefact:* `/workspace/isp_lean/isp-hilbert-spaces` (commit `6bb031d7ecd6f25331359cd20e5d4333f389da9b`)
*Paper:* `paper.tex` (Claude/Anthropic, 14 Nov 2026)
*Run:* 2026-12-11, 20:10–20:40 UTC
*Ledger:* `HEXAGON/DISPROOF_TARGETS.md`

---

## 1. The request

> for #1, #3, #5, and #6 find lemmas/leaves/theorem cards that can lead to disproofs

Where "#n" = the paper's numbered sections: §1 (the theorem), §3 (the step), §5 (the proof),
§6 (the Lean formalisation).  §7 carries no theorem, so — as in the earlier tranches — no §7 card
was manufactured.

**Interpretation used.**  A "disproof target" is a *falsification probe*: a load-bearing leaf of the
paper's argument, paired with a concrete test that could make it fail, and with the theorem card
that realises the test.  The probe may end DISPROVED, KILLED (the candidate disproof does not
fire) or OPEN (it did not fire only because an artefact *statement* is weaker than the paper's
proof needs).  All three are successes; the wormhole method treats a disproof as a first-class
success, and a killed candidate disproof is the same coin.

The four layers are kept strictly separate throughout: (i) formal derivability, (ii) statement ↔
paper fidelity, (iii) Lean route ↔ paper analytic argument, (iv) mathematical correctness.  A
successful build is evidence for (i) only.

---

## 2. What was built

| artefact | content | state |
|---|---|---|
| `HEXAGON/DISPROOF_TARGETS.md` | the ledger: 20 probes over §§1, 3, 5, 6 (19 narrative entries; D3.2 and D3.3 share one) | written |
| `HEXAGON/cards/Card_D1_1.lean` | §1: the operator-identity transfer (6 theorems) | **KERNEL_CHECKED** |
| `HEXAGON/cards/Card_D3_1.lean` | §3: Lemma 3.2's statement vs. its proof (6 theorems) | **KERNEL_CHECKED** |
| `HEXAGON/cards/Card_D5_1.lean` | §5: the Fibers margin and the 2δ_N (8 theorems) | **KERNEL_CHECKED** |
| `HEXAGON/cards/disproof_d6_scan.py` | §6: the five clauses of paper.tex:115, with two controls | PASS, exit 0 |
| `HEXAGON/cards/CARD_D1_1.md` etc. | the four card documents | written |
| `HEXAGON/cards/cards_manifest.json` | extended: 14 → **18** cards | done |
| `HEXAGON/cards/_merge_all_cards.py` | extended: 11 → **14** card files, 26 → **46** printed theorems | done |

---

## 3. The kernel checks

The kernel-level card check is run from the pinned Lean 4.34.1 checkout, one card file at a
time, with the toolchain taken from the pinned tree rather than from the ambient system; the card files
are `Card_D1_1.lean`, `Card_D3_1.lean` and `Card_D5_1.lean` in the bundle's `cards/` directory.

All three cards elaborate with **no errors** under the artefact's own options
(`-DautoImplicit=false`).  They were checked **serially** (each elaboration peaks at ≈ 4.3 GB RSS
against a 5 GB cgroup).

The environment had to be rebuilt first: the Mathlib cache under `/tmp` had been wiped, and
`restore_434.sh` was re-run at 20:08 UTC (`lake exe cache get`, ≈ 9.5 min, 8548 oleans).

**New Lean/Mathlib API traps encountered in this tranche** (added to the campaign notes):

1. **A combining accent in an identifier is a parse error.**  `T̂` (T + U+0302) makes Lean report
   "expected token" at the *binder*, not at the character — the error surfaces three lines away and
   looks like a structural problem.  Use a plain identifier (`Tpaper`).
2. **`noncomputable section` opens a section.**  It must be closed by its own `end`, *before*
   the `end <Namespace>`; otherwise the namespace `end` closes the anonymous section instead and
   Lean says "the current section is unnamed".
3. **`omit [X] in` also opens a section**, and it scopes the *preceding* `variable` declarations
   out of the following theorems (they become "unknown identifier").  Either place the `omit`
   after the variables it must not capture, or drop it and accept the linter warning.
4. **`isClosed_le` expects `Continuous norm`** on the right, not `continuous_const.mul
   continuous_norm` — the two functions must match syntactically after unfolding.
5. **`x ∈ {y | p y}` is definitionally `p x`** for a set-builder, so `exact h` works and
   `rw [h]` works *on the unfolded form*; a hypothesis stated with the norm around it
   (`‖f v‖ = 0`) will **not** rewrite a goal containing the bare `f v`.
6. **`Real.norm_of_nonneg (norm_nonneg v)`** instantiates to the pattern `‖‖v‖‖` and fails;
   leave `‖v‖` alone.
7. **`mul_nonneg` is hypothesis-form** (`0 ≤ a → 0 ≤ b → 0 ≤ a*b`), not an Iff; the Iff form is
   `mul_nonneg_iff_of_pos_left`.  `nlinarith` does handle "product of a positive factor and an
   expression is nonneg" ✓.
8. **`refine ⟨a, b, c, ?_, ?_⟩` against a nested `∃` does not reliably substitute the witnesses
   into the hypotheses' statements** — the goals kept the bound variables.  Prove each hypothesis
   with its explicit terms and close with `exact ⟨..., ..., h1, h2⟩`.
9. `ContinuousLinearMap.smul_apply` is deprecated → `smul_apply`.

---

## 4. The checkers re-run

| checker | result |
|---|---|
| `lake env lean` on each of the three new cards | 0 errors |
| `card_axiom_audit_all.sh` (46 card theorems) | 0 `sorryAx`; every theorem depends on exactly `[propext, Classical.choice, Quot.sound]` |
| `cards_anchor_check.py` | **133 anchors / 21 card documents / 205 citations / 0 failures** |
| `diffo_pair_check.py` | 0 failures (10 rows) |
| `diffo_harness.py` | 6 PASS, 1 REFUSED (round trip), 0 FAIL |
| `diffo_copy_audit.py`, `diffo_hyp_differ.py`, `diffo_reach.py` | re-run against the extended manifest |
| `disproof_d6_scan.py` | exit 0; both controls fire |

**Anchor corrections made while extending the manifest** (the checker earned its keep): the
artefact's `lemma2` is at Minimal/Lemma2.lean:**45** (not 48), `proj_tendsto` at
Minimal/Limit.lean:**411** (not 406), and the paper's "norm limit" phrase is **"exists in norm"**
on paper.tex:94; the §6 lemma headings are on paper.tex:**52**/60.

---

## 5. The verdicts, in one paragraph

**No probe produced a DISPROVED.**  Five probes were KILLED — the paper's argument survived a
concrete attempt to break it: the tower is real (D1.2), the ℓ² identification is proved (D1.3),
Reach and Split are proved and not assumed (D3.2, D3.3), the paper's operator is covered by the
artefact's theorem (D1.1), and the `2δ_N` deviation does not break the Limit step (D5.2).
**Two probes partly refute the paper's own text**: the §6 sentence "It contains no `sorry`" is
true of the import closure and false of the repository (D6.1), and "the formalization follows this
paper item by item" has four items with no Lean counterpart (D6.6).  **One probe located a
precise weakness of an artefact statement**: `lemma2`'s conclusion announces only `D ≥ 3` while
the paper's proof of Reach needs `D ≥ 2d+1` (D3.1) — the artefact's *proof* has the bound, its
*statement* does not expose it, and the fix is one line.

**The quantitative result is the most useful artefact of this tranche.**  The Fibers margin
`7/8 − √2/4 > ½` is the tightest numerical leaf of the paper; the card shows the step works
**iff** `ε·(1 + 2√2) < ½`, i.e. `ε < 1/(2 + 4√2) ≈ 0.130612`, and the paper's `ε = 1/8`
leaves a relative slack of ≈ 4.5 %.  Any future disproof of the paper's §5 must exceed that.

---

## 6. Open items (with owners and costs)

| id | item | cost |
|---|---|---|
| D3.1 | strengthen `lemma2`'s conclusion to expose `2q ≤ d` | 1 line + re-check |
| D5.4 | build the paper's extensions `Â` (or restate the paper's Limit step in compressed form) | ≈ 1 week (Level C) |
| D5.5 | the paper's (4) second estimate, globally | follows from D5.4 |
| D6.1 | one sentence of wording in paper.tex:115 | minutes |
| D6.5 | the external-checker claim | needs Rust/Go + a second Lean toolchain (≈ 6.4 GB > 5 GB cgroup) |
| D6.6 | per-item concordance table | the cards campaign is building it |
| — | §3 block-level copy `IspMinimal.split` → tower-level discharge, as a *stated* hypothesis | ≈ 1 day |

---

## 7. Reproduce

Four things were run, in this order: the three Lean cards, serialised one file at a time from
the pinned checkout (never concurrently: a single elaboration that imports the library peaks at about
4.3 GB of resident memory); the §6 falsification-probe scanner, which needs no proof assistant; the
axiom audit of every card theorem (46 of them); and the card anchor check. The bundle's `README.md`
gives the exact invocations.
