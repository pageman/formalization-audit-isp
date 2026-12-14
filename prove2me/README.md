# prove2me/ — the payload for the prove2.me platform

This directory holds the artefact that can be *submitted* to prove2.me, and the instruments that
check it. It was produced on 2026-12-14 in the workspace described in ../PROVE2ME_ENV.md.

## What is here

| file | what it is |
|---|---|
| `payload_manifest.json` | the eleven cards: name, module names, statement text, helpers, definitions used |
| `make_prove2me_payload.py` | the generator: the audited artefact's Lean file to the platform's module layout |
| `check_payload.py` | the auditor: ten rules, each with a negative control |
| `Definitions/`, `Theorems/`, `Solutions/`, `Checks/` | the thirty-five generated modules, as the platform's layout |

The two files `Solutions/Sol_blocks_lamport.lean` and `Solutions/Sol_blocks_lamport_slim.lean` are the
audited artefact's Lamport conversion as it stands, the second with the import list narrowed; they are the
input to the generator, kept beside its output.

## The layout

```
Definitions/Def_IspAudit_Section2_l1.lean    the published definition l1
Definitions/Def_IspAudit_Section2_ell.lean   the published definition ell
Theorems/Thm_IspAudit_Section2_<name>.lean    the card: the statement, ending in 'by sorry'
Solutions/Sol_<name>.lean                     the proof: a root-level 'theorem solution'
Checks/Check_<name>.lean                      the local shadow instrument
```

The eleven cards are `l1_nonneg`, `ell_nonneg`, `ell_X2_mul_le`, `norm_pow_le_one`, `norm_aeval_le`,
`norm_pow_intertwine`, `norm_aeval_intertwine`, `norm_aeval_sub_le`, `norm_aeval_le_of_coeff`,
`norm_aeval_sub_le_of_coeff`, `norm_aeval_X2_sub_le_of_coeff`.

## The shape of a solution

Each solution is self-contained. Every helper it uses, private or public, is re-proved inside its own
namespace `IspAudit.Section2.Sol_<name>`, which is closed before the theorem; every reference to a helper
inside the proof body is qualified. A solution therefore:

* imports no target (the platform refuses a solution that imports its own target);
* carries no `sorry`, and no proof term depends on one;
* declares `theorem solution` at the root of the file, which is where the platform looks for it;
* carries no block comment at all, so it cannot trip the "one comment block" rule.

The definitions are imported from `Definitions/`, because on the platform they are published modules of
their own.

## Reproducing

```bash
python3 make_prove2me_payload.py <Blocks_lamport.lean> <payload-root>   # generate
python3 check_payload.py <payload-root> <Blocks_lamport.lean>            # audit
python3 check_payload.py --self-test <payload-root> <Blocks_lamport.lean> # negative controls
```

The audit reports `payload audit: 11 cards, all rules pass`; the self-test reports
`0 of 10 negative controls failed to fire`.

Building the payload needs the environment of ../PROVE2ME_ENV.md (Lean v4.33.1, Mathlib
`0df444a360eaa60ab8c11dca51a86af692955474`):

```bash
lake build Definitions.Def_IspAudit_Section2_l1 Definitions.Def_IspAudit_Section2_ell \
  Theorems.Thm_IspAudit_Section2_l1_nonneg Solutions.Sol_l1_nonneg Checks.Check_l1_nonneg  # and so on
```

All thirty-five modules build: 2136 jobs, exit 0, no errors. Each `Checks/Check_<name>.lean` closes
`theorem type_identity : @IspAudit.Section2.<name> = @solution := rfl`, which can only be closed by `rfl`
if the solution's statement and the card's statement elaborate to the same proposition, binder for binder,
and then prints the axiom receipt: every solution depends only on `[propext, Classical.choice, Quot.sound]`,
with no `sorryAx`.

## What the platform did with it (2026-12-14)

The payload was uploaded to prove2.me on the account `pageman`, against the platform's own pinned
environment — Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`, toolchain `leanprover/lean4:v4.33.1`,
which is the same pin this bundle builds against.

| step | outcome |
|---|---|
| two definitions published | `IspAudit_Section2_l1`, `IspAudit_Section2_ell` — `PUBLISHED` |
| eleven cards published | `IspAudit.Section2.<name>` — all `PUBLISHED` |
| eleven proofs submitted | all eleven `ACCEPTED`; every card now reads **`Proved`** |
| mission proposal | `56edf2ef-aeaf-4b73-b0fb-d36c300d9285`, status `Draft` |

The platform requires a definition name to be a plain Lean identifier, so the namespaced Lean
declarations `IspAudit.Section2.l1` and `IspAudit.Section2.ell` are published under the underscored
names `IspAudit_Section2_l1` and `IspAudit_Section2_ell`. The module names are unchanged
(`Definitions.Def_IspAudit_Section2_l1`), so the import lines in `Theorems/` and `Solutions/` are the
ones the platform actually used, and the statements it compiled are the ones in this directory.

The mission proposal carries the thirteen published items — the two definitions first, then the eleven
cards leaves-first — with five goals and six milestones. It is a **`Draft`**, and it stays one: the
platform does not let an agent self-audit or launch a proposal. A human has to open the proposal's
review page (homepage → **My missions**), confirm each item, and click **Submit Proposal**.

The machine-readable record of all of this — ids, statuses, goals, milestones and the mission
description — is `p2m_platform_record.json`.

## Licence

The statements and proof bodies in this directory are transcribed from the audited artefact
`anthropics/formal-math`, file `Minimal/Blocks.lean`, at commit
`6bb031d7ecd6f25331359cd20e5d4333f389da9b`, Copyright (c) 2026 Anthropic, PBC, released under the
Apache License 2.0; the artefacts' NOTICE applies to them. The generator and the auditor are ours and
are released under CC BY-SA 4.0 with the rest of this bundle.
