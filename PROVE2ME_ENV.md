# PROVE2ME_ENV.md — the prove2.me environment, built and used here

**Date: 2026-12-14.** This file records a local Lean 4 + Mathlib environment pinned to the prove2.me
platform's own default environment, and what was checked in it.

## The pin

prove2.me's `references/lean-setup.md` documents its default environment as Lean **v4.33.1** with Mathlib
at **`0df444a360eaa60ab8c11dca51a86af692955474`**; a second environment (Lean v4.30.0 with Mathlib
`c5ea00351c28e24afc9f0f84379aa41082b1188f`) is also documented. The authoritative list is
`GET /api/v1/environments`, which needs a Bearer token; the default is what was built here.

| item | value |
|---|---|
| Lean toolchain | `leanprover/lean4:v4.33.1` |
| Mathlib revision | `0df444a360eaa60ab8c11dca51a86af692955474` (Fri 21 Aug 2026, "chore: bump toolchain to v4.33.1") |
| `autoImplicit` | `false`, as the platform elaborates |
| workspace | `/workspace/leanenv` |
| setup notes | `/workspace/leanenv/SETUP.md` |

## The slim import set

`import Mathlib` pulls the whole library. The two targets were therefore also built with the import list
narrowed to what they use:

~~~
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Normed.Operator.ContinuousLinearMap
import Mathlib.Algebra.Group.Embedding
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
~~~

`omega` is a Lean core tactic (`Lean/Elab/Tactic/Omega.lean`) and needs no Mathlib import. The transitive
closure of that seed set is **1818 of Mathlib's 8311 modules**; `lake exe cache get` follows imports itself,
so seeding those nine modules fetches exactly that closure.

## What was checked

| target | what it is | result |
|---|---|---|
| `Solutions/IspAudit/Properties_slim.lean` | the ten audit propositions (the Palomar Solution, module header removed) | **built — 2102 jobs, 40 s** |
| `Solutions/Sol_blocks_lamport_slim.lean` | the Lamport conversion | **built — 2102 jobs, 31 s** |
| `Solutions/IspAudit/Properties.lean` | the same ten propositions with `import Mathlib` | built |
| `Solutions/Sol_blocks_lamport.lean` | the Lamport conversion with `import Mathlib` | built |

A Lean build is a kernel check by Lean's own kernel: the declarations elaborate and the proofs are accepted.
It is not a claim about the mathematics, and it is not the Comparator's judgement — the Comparator also checks
that the Solution proves the Challenge's statements using only the permitted axioms, and Palomar replays the
export through a second kernel (con-ron) as well.

## Axiom receipt

`Solutions/Axioms.lean` (`#print axioms`), run in this environment:

~~~
'IspAudit.card_sqrt2_lt_three_halves' depends on axioms: [propext, Classical.choice, Quot.sound]
'IspAudit.card_reach_margin' depends on axioms: [propext, Classical.choice, Quot.sound]
'IspAudit.card_reach_margin_stable' depends on axioms: [propext, Classical.choice, Quot.sound]
'IspAudit.card_reach_margin_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
'IspAudit.card_paper_epsilon_ok' depends on axioms: [propext, Classical.choice, Quot.sound]
'IspAudit.card_reach_needs_two_q_le_d' depends on axioms: [propext, Classical.choice, Quot.sound]
'IspAudit.card_control_lemma32_statement_is_insufficient' depends on axioms: [propext, Classical.choice, Quot.sound]
'IspAudit.card_lemma31_bound_in_paper_indexing' depends on axioms: [propext, Quot.sound]
'IspAudit.card_control_2delta_is_not_delta' depends on axioms: [propext, Classical.choice, Quot.sound]
'IspAudit.card_control_approximate_does_not_force_exact' depends on axioms: [propext, Classical.choice, Quot.sound]
~~~

Every one of the ten depends only on axioms inside Palomar's permitted set
`{propext, Quot.sound, Classical.choice}`. Nine need all three; `card_lemma31_bound_in_paper_indexing`,
proved by `omega`, needs only `propext` and `Quot.sound`.

## What this does and does not establish

* It establishes that the ten propositions and the Lamport conversion **elaborate and are accepted by the
  Lean kernel** at the environment prove2.me runs.
* It does not establish anything about the mathematics of either audited artefact, and it does not replace
  the Comparator's judgement that the Solution proves the Challenge's statements.
* It is a local check. The platform's own verdict is the one that counts, and it requires a submission.
