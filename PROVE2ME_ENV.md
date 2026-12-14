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

## The prove2.me payload (second pass, 2026-12-14)

The environment above was built to *run* proofs. The payload is the artefact that can be *submitted*:
`/workspace/make_prove2me_payload.py` reshapes the Lamport conversion into the platform's own module
layout, so that a card can be published and a solution submitted against it.

~~~
Definitions/Def_IspAudit_Section2_l1.lean    the published definition l1
Definitions/Def_IspAudit_Section2_ell.lean   the published definition ell
Theorems/Thm_IspAudit_Section2_<name>.lean    the card: the statement, ending in 'by sorry'
Solutions/Sol_<name>.lean                     the proof: a root-level 'theorem solution'
Checks/Check_<name>.lean                      the local shadow instrument
payload_manifest.json                         what was generated, machine-readable
~~~

Eleven cards: `l1_nonneg`, `ell_nonneg`, `ell_X2_mul_le`, `norm_pow_le_one`, `norm_aeval_le`,
`norm_pow_intertwine`, `norm_aeval_intertwine`, `norm_aeval_sub_le`, `norm_aeval_le_of_coeff`,
`norm_aeval_sub_le_of_coeff`, `norm_aeval_X2_sub_le_of_coeff`.

Each solution is **self-contained**: every helper it uses, private or public, is re-proved inside its own
namespace `IspAudit.Section2.Sol_<name>`, which is closed before the theorem, and every reference to a
helper inside the proof body is qualified. A solution therefore imports no target, carries no `sorry`,
and no proof term depends on one. The definitions are imported from `Definitions/`, because they are
published modules of their own. This matters for the platform's own gate: a solution that leaned on another
card's published theorem would import a card that must itself be *Proved* first, and the mission would have
to land in waves.

### The rules, and the instrument that checks them

`/workspace/check_payload.py` audits the generated tree against ten rules, each of which must be able to
fail; `--self-test` mutates copies of the payload and confirms that every rule fires.

| rule | what it forbids | negative control |
|---|---|---|
| R1 | a card that does not end in `by sorry`, or declares more than one theorem | fires |
| R2 | a card whose name is not `IspAudit.Section2.<name>` | fires |
| R3 | a card or solution whose statement differs from the manifest's | fires |
| R4 | a solution without exactly one root-level `theorem solution` | fires |
| R5 | a solution that mentions `sorry` | fires |
| R6 | a solution that imports a target module | fires |
| R7 | a helper namespace left open around the theorem | fires |
| R8 | a block comment in a solution (the platform allows one; zero is safer) | fires |
| R9 | a proof body that is not the artefact's, transcribed | fires |
| R10 | a helper reference left unqualified, or a helper not declared | fires |

R9 is the fidelity check: every solution's proof body is compared, by an independent extraction from the
artefact's `Blocks_lamport.lean`, with the artefact's own body, the only permitted difference being the
qualified helper references. The audit reports *payload audit: 11 cards, all rules pass*, and the self-test
reports *0 of 10 negative controls failed to fire*.

### What the kernel said

All 35 modules build at the pinned revision: **2136 jobs, exit 0, no errors**. Each
`Checks/Check_<name>.lean` closes

~~~
theorem type_identity : @IspAudit.Section2.<name> = @solution := rfl
~~~

which can only be closed by `rfl` if the solution's statement and the card's statement elaborate to the
same proposition, binder for binder, and then prints the axiom receipt:

~~~
'l1_nonneg'                     depends on axioms: [propext, Classical.choice, Quot.sound]
'ell_nonneg'                    depends on axioms: [propext, Classical.choice, Quot.sound]
'ell_X2_mul_le'                 depends on axioms: [propext, Classical.choice, Quot.sound]
'norm_pow_le_one'               depends on axioms: [propext, Classical.choice, Quot.sound]
'norm_aeval_le'                 depends on axioms: [propext, Classical.choice, Quot.sound]
'norm_pow_intertwine'           depends on axioms: [propext, Classical.choice, Quot.sound]
'norm_aeval_intertwine'         depends on axioms: [propext, Classical.choice, Quot.sound]
'norm_aeval_sub_le'             depends on axioms: [propext, Classical.choice, Quot.sound]
'norm_aeval_le_of_coeff'        depends on axioms: [propext, Classical.choice, Quot.sound]
'norm_aeval_sub_le_of_coeff'    depends on axioms: [propext, Classical.choice, Quot.sound]
'norm_aeval_X2_sub_le_of_coeff' depends on axioms: [propext, Classical.choice, Quot.sound]
~~~

No `sorryAx`: every solution is a closed proof term over the three standard axioms, and the cards'
`sorry` never enters a proof.

## What this does and does not establish

* It establishes that the ten propositions and the Lamport conversion **elaborate and are accepted by the
  Lean kernel** at the environment prove2.me runs.
* It does not establish anything about the mathematics of either audited artefact, and it does not replace
  the Comparator's judgement that the Solution proves the Challenge's statements.
* It is a local check. The platform's own verdict is the one that counts, and it requires a submission.
