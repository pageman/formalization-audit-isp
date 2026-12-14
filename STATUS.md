# STATUS.md — the dated state of this engagement

**Date: 2026-12-14 (UTC).** This file is the current state of the work. Where it disagrees with an
earlier note, this file is right.

It exists because a status line from an earlier session was quoted as if it were current:

> "The comparative rewrite (title, abstract, §3 as two artefacts, §4 as comparative findings) is the
> next piece of work. Artefact B's layer-1 axiom audit is queued behind the Mathlib staging, which
> is re-extracting now (8548 oleans). Nothing has been deposited."

That line is **stale**: it is not in the bundle (the phrase "Nothing has been deposited" occurs
nowhere in it), and its three claims resolve as follows.

---

## 1. The comparative rewrite — DONE

* The paper is a comparative methodology paper: one instrument, two artefacts, one lineage.
* `method_paper.tex`: §"The worked examples: two artefacts" (line 276) with §3.1–3.4, and
  §"What the method found" (line 392) with §4.1–4.10, of which §"What the comparison adds"
  (line 519).
* `DEPOSIT_FORM.md` §9 describes the rewrite.
* The PDF: 16 pages, 0 figures, 5 tables (Table 1 p.3, Table 2 p.4, Table 3 p.6, Table 4 p.10,
  Table 5 p.11), running head "AUDITING TWO AI-GENERATED LEAN 4 ARTEFACTS".
* The byline, ORCID, email, licence and the named AI systems are filled in
  (Paul Pajo; 0000-0002-0044-3114 — **still to be confirmed by the author**).

## 2. Artefact B's layer-1 axiom audit — DONE

* `axiom_audit_lp2.log`: all eight audited theorems of `DaidipyaMathur/ISP-LP` depend on exactly
  `propext`, `Classical.choice`, `Quot.sound` — clean.
* The concordance: 13 rows, 13 anchors, 13 quotations, 6–6 controls, 13–13 load-bearing.
* The claim scanner: 18 files scanned, 14 in the import closure, 1 `sorry` in the tree (the
  Challenge's own placeholders), 0 in the closure, 0 axiom/opaque declarations; the planted-file
  negative control fires.
* The comparative ledger for artefact B is `DISPROOF_TARGETS_B.md` (nine probes, D7.1–D7.9; no
  probe produced DISPROVED; D7.1 is the same interface gap as artefact A's D3.1, inherited).
* "8548 oleans" now appears only as a dated fact, in `DISPROOF_TARGETS_execution.md` (line 57) and
  `METHOD_PAPER_execution.md` (line 127). It is not a pending step.

## 3. "Nothing has been deposited" — FALSE

| what | where | state |
|---|---|---|
| the audit bundle | https://github.com/pageman/formalization-audit-isp @ `e66e71c128e8f0d77fec53c67d2d32c20e94aafa` | public |
| the citable archive | Zenodo [10.5281/zenodo.25176953](https://doi.org/10.5281/zenodo.25176953) (concept `10.5281/zenodo.25176952`) | public, v1.0.0 |
| the audit's first issue | https://github.com/anthropics/formal-math/issues/80 | open, 2026-12-13 17:59 UTC, 0 comments |
| the Palomar package | https://github.com/pageman/isp-audit-palomar | public; **mechanically verified, editorial review rejected it** (`k7mx6ujf6tr7`); not registered |
| the hexagonmath.org deposit | — | **not submitted** |

## 4. The Palomar package — VERIFIED, AND THE EDITORIAL REVIEW REJECTED IT

Repository: **https://github.com/pageman/isp-audit-palomar** (public, created 2026-12-14).

* A Challenge/Solution pair over **ten** propositions, both modules importing Mathlib only.
* `comparator.json`, `formalization.yaml` (v0.4), `lakefile.toml`, `lean-toolchain`
  (`leanprover/lean4:v4.37.0-rc2`, which is exactly the toolchain of the pinned Mathlib revision
  `bcc06535f883616dc5bbe0d6717b96c876d316f6`), `lake-manifest.json` (Mathlib's own pinned
  closure), `LICENSE` (CC BY-SA 4.0 legal code), `NOTICE`.
* `check_package.py --self-test`: **12 negative controls fire** and the package passes.
* The preflight workflow `.github/workflows/palomar-preflight.yml` calls Palomar's own reusable
  workflow at `PalomarSubmission` commit `e54accd4d2753bddebc7a485cad6f6ca73ec6df5`.

### What the registry did with it (2026-12-14)

The package was submitted through the registry's agent path, and the registry verified it itself:

| step | what happened |
|---|---|
| preflight | run `49240793476` → `status: pass` |
| intake | `submission_id k7mx6ujf6tr7`, commit `96aacc76a6d683534762c29065c3b1885152d540` |
| verification | run `49241657554` → conclusion `success`; report `status: pass`, `errors: []`, `warnings: []` |
| kernels | `con-ron` accepted 12632 declarations (`--verified`); NanoDa accepted (advisory) |
| licence | declared `CC-BY-SA-4.0`, detected `CC-BY-SA-4.0` |
| editorial review | **done — rejected** (2026-12-14 11:04 UTC) |
| registration | **not performed** — refused by the registry for this review |

### The editorial review (2026-12-14 11:04 UTC) — REJECTED

The review finished 26 minutes after the Challenge rendering check passed, and it did not accept
the submission. `blocking_problems_identified: true`, `has_nonblocking_warnings: false`,
`requested_changes: []`, reviewer model `codex:gpt-6.2-sol`, review digest
`e6203ecaded8c4d694f9a972724a7658512e53a1f4b90c8e7e109afec9e4ab4e`.

Its summary: operator theorists assessing the claimed invariant-subspace counterexample *are* a
plausible audience for the broader audit, but the compared declarations establish only scalar
bounds and generic counterexamples, and the submitted evidence does not establish a consequence
for the audited construction substantial enough for a serious research note. The metadata,
statement-alignment, definition-fidelity and proof-account checks **were not run**, because the
rejection does not depend on them; so they carry no scores, and the rubric publishes no score
anyway. The registry refuses to register a review that identified blocking problems, so this
submission cannot be registered, and the registry has no appeal route.

Its five comments, in the reviewer's words:

1. the five Fibers declarations certify a scalar inequality, rearrange a scalar lower bound and
   check the paper's choice of ε; the exact cutoff is for that lower bound; they contain no
   projection or operator estimate establishing that the Fibers step survives throughout the
   stated range;
2. the Reach declarations reduce the dimension inequality to `2q ≤ d` for positive q and disprove
   its implication from `d ≥ 2` alone, but the witness `q = 3, d = 2` does not model the full
   hypotheses of the artifact's Lemma 3.2, nor establish that such parameters occur where the
   paper's proof uses the bound;
3. the Limit declaration shows that the weaker of two scalar inequalities does not imply the
   stronger for arbitrary μ and δ, and contains no sequence or limit argument; the submission
   itself says the weaker estimate still yields the intended contradiction as δ_N tends to zero;
4. the operator control shows that two continuous linear maps on ℝ can satisfy a single error bound
   and differ, but imposes no compatibility between stages, no dense-union condition and no error
   tending to zero, so it does not establish whether the paper's exact identity can be recovered
   from the artifact's actual construction;
5. the source note calls all ten propositions new, while the Challenge identifies the square-root
   bound as already proved in the artifact and the margin inequality as the paper's own numerical
   claim — specify what the audit cards contribute and state where mathematical novelty remains
   unknown.

Comment 5 is a real defect in this bundle's own metadata: `formalization.yaml` says the ten
propositions are "new", while the package's README records the square-root bound as the
artifact's own and the margin inequality as the paper's claim. That inconsistency is fixable in a
resubmission and is worth fixing on its own account. The research-interest ground is not: the
registry's remedy is a corrected, strengthened commit and a fresh submission, and only the author
decides whether to spend it.

The verification report is public, because the registry's workflow is public:
<https://github.com/PalomarRegistry/PalomarSubmission/actions/runs/49241657554>.

The proof artifacts the registry asks for are gone: the `palomar-verify-…` tag was deleted
(HTTP 204), and so was the stale tag left by an earlier attempt. The secret gist that names the
account is still present, because the credential in hand can read gists but cannot delete them;
it carries only the consumed challenge nonce, not proof.

An unsandboxed local `lake comparator` run against the same commit and the same `comparator.json`
returned `judgement: accepted`, with the statement comparison, the axiom check and both kernel
replays succeeding. That is a local check, not the registry's verdict, and not a mathematical
claim: a green build is not correctness.

Two facts that shaped the package, both read out of the registry's own verifier rather than from
prose:

1. **The Challenge may not import project-local source.** The verifier computes the Challenge's
   transitive source closure and requires every file in it to be Lean core, or a file of an
   allow-listed canonical repository (mathlib4, Tau Ceti, CSLib) at the pinned revision; a file of
   the submitted project is refused with `challenge.untrusted_imports`. So the statements had to be
   rewritten in Mathlib's vocabulary, and the ten propositions of the audit bundle that name the
   audited artifact's own definitions (`IspMinimal.Tower`, `IsBlock`, `Pw`, `Alg2`, `I1`,
   `proj`, `C`) **cannot be in this submission**. They stay in the bundle, in the Zenodo record
   and in the paper, and the README says so explicitly.
2. **The compared declarations must carry the same fully-qualified name in both modules**, so both
   files declare them under the namespace `IspAudit`.


### Two defects found and fixed on 2026-12-14, by building the package at its own pin

Building the Palomar package locally **at its own pin** (Lean `v4.37.0-rc2`, Mathlib `bcc06535...`)
found two defects that the package's static checker could not see. Neither would have been visible
without a real Lean build at the pinned toolchain.

**Defect 1 - the named module header.** Both Lean files carried `module IspAudit.Challenge`, and Lean
4.37 rejects it:

~~~
error: IspAudit/Challenge.lean:21:7: unexpected identifier; expected command
error: IspAudit/Challenge.lean:23:6: unexpected token 'import'; expected ...
error: IspAudit/Challenge.lean:23:7: invalid 'import' command, it must be used in the beginning of the file
~~~

Lean 4.37's module system takes the module name from the file path and writes the header as the bare
keyword - which is what every Mathlib file at that revision does:

~~~
module

public import Mathlib.Algebra.Group.Semigroup
~~~

**Defect 2 - the declarations were not public.** With the header fixed, the files elaborated and the
build succeeded, and the Comparator still failed, at the export:

~~~
PANIC at LeanExport.dumpConstant LeanExport.Basic:254:48:
Constant IspAudit.card_sqrt2_lt_three_halves not found in environment.
~~~

In this module system a module's declarations do not reach an importer unless they sit in a **public
section**. Mathlib writes `@[expose] public section` in every file for exactly this reason. The
failure is silent in the worst way: the file elaborates, the build passes, and the defect only appears
when something else imports the module.

Both fixes are pushed to `pageman/isp-audit-palomar`: the header is now the bare `module`, the
content is wrapped in `@[expose] public section`, and the package's own `check_package.py` now checks
both - each with its own negative control, twelve in all, all firing. The registry's own header rule,
`scripts/source_requirements.py::has_module_header`, accepts the bare keyword, so the corrected
package satisfies it as it stands.
Two facts from the registry's verifier that shaped the package and are worth recording:

* the verifier builds the **named modules**, not the package: `module_source_suffix` turns
  `IspAudit.Challenge` into `IspAudit/Challenge.lean` and builds that target. The package therefore
  has no library root module, and `lake build` with no target fails by design — a root that imported
  both modules would couple the Challenge to the Solution;
* `COMPARATOR_ALLOWED_KEYS` is exactly `{challenge_module, solution_module, theorem_names,
  permitted_axioms, definition_names, enable_nanoda}`, and `comparator.json` in the package carries
  precisely those six keys.

## 5. What is left

| item | who | blocker |
|---|---|---|
| editorial review | Palomar | queued; the submission waits at `awaiting-review` |
| delete the Palomar proof gist | author | the credential in hand can read gists but not delete them; deletion needs the `gist` scope |
| registration (`POST /register`) | — | **not possible for this review**: the registry refuses to register a review that identified blocking problems |
| strengthen and resubmit, or withdraw | author | the registry has no appeal route; its stated remedy is a corrected, strengthened commit and a fresh submission |
| hexagonmath.org deposit | author | needs the ORCID confirmed and the account `pageman` signed in with it |
| Zenodo v1.1.0 with the Palomar package | — | optional |
| the mirror's `v1.0.0` release | author | the connector App cannot create releases or tags; the classic PAT in hand can |
| the D7.1 issue on `DaidipyaMathur/ISP-LP` | author | not yet approved by the author; the token need is now met |
| submit the prove2.me mission proposal | author | the proposal `56edf2ef…` is a `Draft`; the platform does not let an agent self-audit or launch a proposal, so a human must confirm each item and click **Submit Proposal** |
| rotate the pasted GitHub and Zenodo tokens | author | the first GitHub token is dead (401); the replacement pasted on 2026-12-14 works and should be revoked once the intake is closed; the Zenodo token is still live |


## 7. The local Lean environments, and the prove2.me payload (2026-12-14, second pass)

Two Lean 4 + Mathlib environments now stand in this workspace, each pinned to the environment of the
platform it targets.

| environment | toolchain | Mathlib | what it is for |
|---|---|---|---|
| `/workspace/leanenv` | `v4.33.1` | `0df444a360eaa60ab8c11dca51a86af692955474` | prove2.me's own default environment |
| `/workspace/palomarenv` | `v4.37.0-rc2` | `bcc06535f883616dc5bbe0d6717b96c876d316f6` | the Palomar package's own pin |

The first pin is the one prove2.me's `references/lean-setup.md` documents; the second is the toolchain
of the Mathlib revision the Palomar package's own manifest pins. Both are installed with elan 4.5.0
(`/workspace/.elan`).

### The slim import set

`import Mathlib` pulls the whole library. The audited targets are therefore also built with the import
list narrowed to what they use: nine seeds, whose transitive closure is **1818 of Mathlib's 8311
modules**. `lake exe cache get` follows imports itself, so seeding those nine modules fetches exactly
that closure. `omega` is a Lean core tactic and needs no Mathlib import.

### The prove2.me payload

`/workspace/make_prove2me_payload.py` reshapes the artefact's Lamport conversion into the platform's
module layout — `Definitions/`, `Theorems/`, `Solutions/` — so that a card can be published and a
solution submitted against it:

* **eleven cards**: `l1_nonneg`, `ell_nonneg`, `ell_X2_mul_le`, `norm_pow_le_one`,
  `norm_aeval_le`, `norm_pow_intertwine`, `norm_aeval_intertwine`, `norm_aeval_sub_le`,
  `norm_aeval_le_of_coeff`, `norm_aeval_sub_le_of_coeff`, `norm_aeval_X2_sub_le_of_coeff`;
* two published definitions, `l1` and `ell`;
* each solution is **self-contained**: every helper it uses, private or public, is re-proved inside its
  own namespace `IspAudit.Section2.Sol_<name>`, which is closed before the theorem, and every helper
  reference in the proof body is qualified. So no solution imports its own target, no solution carries
  a `sorry`, and no proof term depends on one;
* `/workspace/check_payload.py` audits the tree against **ten rules**, each with a negative control: the
  audit reports *11 cards, all rules pass*, the self-test *0 of 10 negative controls failed to fire*.
  R9 is the fidelity check — every proof body is compared with the artefact's own body, the only
  permitted difference being the qualified helper references.

The payload, its manifest, the generator and the auditor are in the mirror under `prove2me/`.

### What the kernel said

All 35 modules build at the pinned revision: **2136 jobs, exit 0, no errors**. Each check module closes

~~~
theorem type_identity : @IspAudit.Section2.<name> = @solution := rfl
~~~

which can only be closed by `rfl` if the solution's statement and the card's statement elaborate to the
same proposition, binder for binder — and then prints the axiom receipt: **every one of the eleven
solutions depends only on `[propext, Classical.choice, Quot.sound]`**, with no `sorryAx`.

A build is a kernel check by Lean's own kernel. It is not a claim about the mathematics, it is not the
Comparator's judgement, and it is not a platform verdict: at that point prove2.me's verdict still needed a
submission. The platform's own verdict came later, and is recorded below.

### What the platform said (2026-12-14)

The payload was published to prove2.me on the account `pageman`, against the platform's own default
environment — Mathlib `0df444a360eaa60ab8c11dca51a86af692955474`, toolchain `leanprover/lean4:v4.33.1`,
the same pin this bundle builds against.

| step | outcome |
|---|---|
| two definitions published | `IspAudit_Section2_l1`, `IspAudit_Section2_ell` — `PUBLISHED` |
| eleven cards published | `IspAudit.Section2.<name>` — all `PUBLISHED` |
| eleven proofs submitted | all eleven `ACCEPTED`; every card now reads **`Proved`** |
| mission proposal | `56edf2ef-aeaf-4b73-b0fb-d36c300d9285`, status `Draft`, 13 items, 5 goals, 6 milestones |

The platform requires a definition name to be a plain Lean identifier, so the namespaced Lean declarations
`IspAudit.Section2.l1` and `IspAudit.Section2.ell` are published under the underscored names
`IspAudit_Section2_l1` and `IspAudit_Section2_ell`; the module names are unchanged, so the import lines in
the payload are the ones the platform used, and the statements it compiled are the ones in `prove2me/`.

The proposal stays a **`Draft`** until a human acts: the platform does not let an agent self-audit or launch
a proposal. A human opens the proposal's review page (homepage → **My missions**), confirms each item, and
clicks **Submit Proposal**. The machine-readable record — ids, statuses, goals, milestones, the mission
description — is `prove2me/p2m_platform_record.json`.

## 6. The credentials that were pasted

They were pasted in the clear. The first GitHub personal access token now returns
`401 Bad credentials` (it has been revoked); a replacement with the `repo` and `workflow` scopes was
pasted on 2026-12-14 and used for the Palomar intake, and it should be revoked once that work is
closed. The Zenodo token is still valid and should be rotated. The prove2.me agent API key was pasted
on 2026-12-14 and is stored encrypted as `${PROVE2ME_API_KEY}`; it is a 30-day credential.
All of them live in the secret store and are referenced only as `${...}`; none is printed anywhere in
the bundle.
