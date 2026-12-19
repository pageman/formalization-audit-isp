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
* `method_paper.tex`: §"The worked examples: two artefacts" (line 286) with §3.1–3.4; the new §"The block estimates as propositions and lemmas" (line 403) with §4.1–4.7, which states the audited artefact's second section as eleven propositions and lemmas with Lamport-style proofs, each linked to its prove2.me card; and
  §"What the method found" (line 988) with §6.1–6.10, of which §"What the comparison adds"
  (line 890).
* `DEPOSIT_FORM.md` §9 describes the rewrite.
* The PDF: 32 pages, 0 figures, 5 tables (Table 1 p.3, Table 2 p.4, Table 3 p.6, Table 4 p.22,
  Table 5 p.28), running head "AUDITING TWO AI-GENERATED LEAN 4 ARTEFACTS".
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
| the audit bundle | https://github.com/pageman/formalization-audit-isp | public; the mirror grows, the audited artefacts' commits do not move |
<!-- CITABLE-BLOCK status_citable_row BEGIN -->
| the citable archive | Zenodo [10.5281/zenodo.25245650](https://doi.org/10.5281/zenodo.25245650) (concept `10.5281/zenodo.25176952`; earlier versions `10.5281/zenodo.25176953`, `10.5281/zenodo.25197684`, `10.5281/zenodo.25198446`, `10.5281/zenodo.25208043`, `10.5281/zenodo.25210364`, `10.5281/zenodo.25211435`, `10.5281/zenodo.25213525`, `10.5281/zenodo.25217583`, `10.5281/zenodo.25225409`, `10.5281/zenodo.25243355`) | public, v1.0.10; this tree is v1.0.11, prepared for the next deposit |
<!-- CITABLE-BLOCK status_citable_row END -->



| the audit's first issue | https://github.com/anthropics/formal-math/issues/80 | open, 2026-12-13 17:59 UTC, 0 comments |
| the Palomar package | https://github.com/pageman/isp-audit-palomar, submitted commit `96aacc76a6d683534762c29065c3b1885152d540` | public; **verified, reviewed, not registered** |
| the registry's verification run | https://github.com/PalomarRegistry/PalomarSubmission/actions/runs/49241657554 | public; conclusion `success`, no error, no warning |
| the second Palomar package | https://github.com/pageman/isp-audit-construction, submitted commit `9488ea75bd112817be5f36e969bd4654bfa392b2` | public; **submitted 15 December 2026, verified, reviewed the same day and rejected on research-interest grounds, not registered** |
| the registry's run over the second package | https://github.com/PalomarRegistry/PalomarSubmission/actions/runs/49435376773 | public; conclusion `success`, no error, no warning |
| the prove2.me cards | https://prove2.me/theorems/7a694edc-3d02-5b46-9a84-721f774d250b, and ten sibling pages | public; all eleven carry the status `Proved`; a page is addressed by the card's identifier, not by the name of the declaration |
| the hexagonmath.org deposit | — | **not submitted** — needs the ORCID sign-in and the author's upload |

## 4. The Palomar package — SUBMITTED, VERIFIED, REVIEWED, NOT REGISTERED

Repository: **https://github.com/pageman/isp-audit-palomar** (public, created 2026-12-14).

* A Challenge/Solution pair over **ten** propositions, both modules importing Mathlib only.
* `comparator.json`, `formalization.yaml` (v0.4), `lakefile.toml`, `lean-toolchain`
  (`leanprover/lean4:v4.37.0-rc2`, which is exactly the toolchain of the pinned Mathlib revision
  `bcc06535f883616dc5bbe0d6717b96c876d316f6`), `lake-manifest.json` (Mathlib's own pinned
  closure), `LICENSE` (CC BY-SA 4.0 legal code), `NOTICE`.
* `check_package.py --self-test`: **11 negative controls fire** and the package passes.
* The preflight workflow `.github/workflows/palomar-preflight.yml` calls Palomar's own reusable
  workflow at `PalomarSubmission` commit `e54accd4d2753bddebc7a485cad6f6ca73ec6df5`.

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

### What the registry said, and why there is no entry

The mechanical stage passed: the registry's own run **49241657554** completed with conclusion `success`, report
`status: pass`, `errors: []`, `warnings: []`; the Comparator accepted the solution, a second independent checker
accepted 12,632 declarations as verified, an advisory kernel exited cleanly, and the declared licence was the one
detected. The temporary tag and the secret gist were both deleted afterwards.

The **editorial** stage then returned five comments with `blocking_problems_identified: true`: the compared
declarations establish scalar bounds and generic counterexamples but do not establish a consequence for the
audited construction substantial enough for a research note. One comment found an error in **our own metadata** —
the source note called all ten propositions new, when one of them restates the audited artefact's own numerical
bound and another restates the audited paper's own leaf. That was corrected in `formalization.yaml` in a commit
*after* the submitted one, so the verified artefact is untouched.

The registry **does not register** a review that identifies blocking problems, and offers no appeal. The submission
was therefore not registered: there is no entry, no permalink and no badge. What is public is the verification run,
and what the paper reports is the review's substance, including the comment that went against us.

## 4a. The second package — SUBMITTED 15 DECEMBER 2026, VERIFIED, REVIEWED AND REJECTED ON RESEARCH-INTEREST GROUNDS

Repository: **https://github.com/pageman/isp-audit-construction** (public, created 2026-12-15).

* A Challenge/Solution pair over **seventeen** propositions about the audited construction itself, in
  four groups --- the Fibers step, the Reach step, the Limit step, and the transfer between the
  audited paper's operator and the audited construction's operator. Both modules import Mathlib only.
* Submitted with @B@authorization_relationship: maintainer@B@ (submission @B@jlqe28bfvio4@B@) at the commit
  @B@9488ea75bd112817be5f36e969bd4654bfa392b2@B@; the registry's own verification run **49435376773**
  completed with conclusion @B@success@B@.
* Its editorial review arrived on 15 December 2026 at 04:59:19Z --- the renderability check passed at 04:57:53Z,
  the review ran from 04:57:54Z to 04:59:24Z --- and **rejected the package on research-interest grounds**: the
  review reports that the checked estimates leave the construction-specific questions open, and each of its four
  comments names what a stronger package would have to derive rather than assume --- the composed square-sum
  bound for the Fibers step, the availability of the stronger dimension bound for the Reach step, the
  convergence of the limit sequence, and the identification of the limit operator. The verdict rests on the
  research-interest check, so the metadata, statement-alignment, definition-fidelity and proof-account checks
  were not run.
* Its preflight --- Palomar's own reusable workflow, @B@mode: full@B@ --- passed at the same commit, run
  **49434424757**, but only after the metadata was corrected. The registry's verifier requires exactly
  one declared origin: an original result needs an @B@original-proof@B@ source with every relationship
  @B@background@B@ or @B@other@B@, and a source-based result needs a @B@formalizes@B@, @B@adapts@B@ or
  @B@independently-proves@B@ relationship. The first version of the file declared neither, so the
  verifier stopped with @B@formalization.yaml sources for a source-based result must include a formalizes,
  adapts, or independently-proves relationship@B@. The corrected file records the seventeen propositions
  themselves as an @B@original-proof@B@ source and moves the first package into
  @B@related_formalizations@B@.
* The registry does not register a review that identifies blocking problems, and there is no route of appeal:
  **we have not registered it**, and this one is not registrable, so there is no permalink and the paper cites
  the run. The review's substance is not public either; the paper's §9 reports what the first review said, and
  this one is recorded here and in the human runbook.

---

## 5. What is left

| item | who | blocker |
|---|---|---|
| hexagonmath.org deposit | author | needs the ORCID `0000-0002-0044-3114` confirmed and the account `pageman` signed in with it; one deposit per UTC day |
| the prove2.me mission | author | one click: https://prove2.me/my-missions → confirm the thirteen items of proposal `56edf2ef-aeaf-4b73-b0fb-d36c300d9285` → **Submit Proposal**. The platform does not let an agent confirm or submit a proposal |
| Palomar: strengthen and resubmit | author | a decision rather than a blocker. The registry's review found blocking problems and refuses to register this one, so no permalink exists. A strengthened package and a fresh submission would carry a permalink this deposit does not have |
| the mirror's `v1.0.0` release | author | the connector App cannot create releases or tags; a classic PAT can |
| the D7.1 issue on `DaidipyaMathur/ISP-LP` | author | unapproved; same token need |
| rotate the pasted GitHub and Zenodo tokens | author | the Zenodo token is live and was used for `v1.0.7`; the GitHub PAT should be revoked once the pushes are done |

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
Comparator's judgement, and it is not a platform verdict: prove2.me's verdict needs a submission, and
the platform's environment is the one the pin reproduces.

## 6. The credentials that were pasted

They were pasted in the clear. The GitHub personal access token now returns
`401 Bad credentials` (it has been revoked). The Zenodo token is still valid and should be
rotated. Both live in the secret store and are referenced only as `${GITHUB_TOKEN}` and
`${ZENODO_TOKEN}`; neither is printed anywhere in the bundle.

---

## 8. The super-compliant pass (2026-12-14, 20:30-21:10 UTC)

* The manuscript gained **section 4, "The block estimates as propositions and lemmas"**: the audited
  artefact's second section, its eleven statements, as eleven propositions and lemmas with Lamport-style
  proofs (numbered steps, each with a justification class: hypothesis, definition, earlier lemma, explicit
  arithmetic, case analysis, external reference). Every proof is followed by a link to the machine-checked card
  that carries it; no Lean source is inlined, and none is quoted.
* The proofs are ours - a prose rendering of the mathematics - and the statements are the artefact's own,
  attributed in section 4 and in `venue/NOTICE.md`.
* All thirteen prove2.me cards (eleven theorems, two definitions) were re-verified live on 2026-12-14: the API
  resolves each identifier and each page renders in a headless browser - the theorems with the status PROVED,
  the definitions as DEFINITION. A URL assembled from a declaration's name still resolves in the API but not on
  the page, so the cards are cited by identifier.
* The **source upload is now TeX-only**: `method_paper.tex`, the deposit readme and the licence and attribution
  notice - three entries. The checkers, manifests, cards and ledgers travel with the published bundle and are
  linked, not uploaded; the venue does not accept code such as Lean formalizations as part of a submission.
<!-- CITABLE-BLOCK status_zenodo_bullet BEGIN -->
* Zenodo **v1.0.11** is this tree, prepared for the next deposit under the concept record
  `10.5281/zenodo.25176952`; the latest published version, **v1.0.10** (`10.5281/zenodo.25245650`), carries the
  manuscript deposited with the venue's revision, the two uploads and the bundle archive. The
  earlier versions stay public with their own DOIs.
<!-- CITABLE-BLOCK status_zenodo_bullet END -->



* What is still the author's: the ORCID sign-in and the upload itself; the prove2.me mission proposal (one
  click); the Palomar decision; the mirror's release tag; the token rotation.

---

## 9. The Hexagon deposit and the third registry package (15 December 2026)

**The deposit is made.** `hexagon:2612.02338`, version `2612.02338v1`, received by the venue
at 2026-12-15 10:25:06 UTC through the submission API, with the ORCID-bound bearer token.
The draft was `1c8418a4-21a5-4a5e-ba3a-8220915ab98a`; the receipt's source-tree digest is
`897ba41698289eb3b851b65cf02877f0c3ec448bc9f9246aa02ad248a9abfdfe`. The venue's own screen
job and its compile job both completed with no error; the compile produced a 32-page PDF
(pdfLaTeX, 0 LaTeX errors). The deposit's status is `published` (checked on 15 December 2026 at 12:01 UTC and
after): the moderator cleared it, `rejectionReasonCode` is `null`, and the public page is live at
<https://hexagonmath.org/2612.02338> - HTTP 200, with the title, the PDF and source links, the
AI-use disclosure and the human-understanding tag. (When this paragraph was first written the
deposit was under review and the public page was not yet reachable: a deposit under review is
not public.)

**What was deposited, and what the bundle now says.** The deposited abstract is the paper's
own abstract, the `abstract` environment of `method_paper.tex` rendered as plain text (369
words), extracted mechanically. The deposited author comments are the 1,989-character
condensed block (the revision's block is 1,993 characters), printed in full in both of them,
because the venue caps that field at 2,000 characters; the bundle's front matter and deposit form
carry that block and say its length, instead of presenting a 3,608-character link block to be
pasted into a field that cannot hold it. The front matter's caption no longer claims that its 355-word
condensation is the paper's abstract. The literal `<40-char SHA>` placeholder in the
comments is replaced by the two real commits: `6bb031d7ecd6f25331359cd20e5d4333f389da9b`
(artefact A) and `8412216e82c9f065ce9e0a5c9c1fd1cf2d9f6d03` (artefact B).
`_published_files.txt` is regenerated from the baseline's own paths, so that its "the
baseline covers exactly these files" is true of the 118 files the baseline covers.

**The third registry package.** `pageman/isp-audit-construction-2`, namespace `IspAudit3`,
eleven propositions: the Fibers group's global bound and fixed-vector identity derived from
the construction's level-wise hypotheses; the Reach bound supplied by the construction's own
multipliers hypothesis, which excludes the failing case the second package exhibited; the
Limit step's convergence derived from the tower's geometric envelope; and the paper's
operator identified with the construction's limit operator under the artefact's actual
interface hypotheses. The Challenge compiles with one `sorry` per proposition and the
Solution with no `sorry` at all; the static checker passes and all twelve of its negative
controls fire. The submitted commit is
`c61a7c93f0e58d425188653ea16ead5ac0768d4c`; Palomar's own preflight workflow passed on it
(run 49562526799). The intake was made on 15 December 2026 at
15:07 UTC, once the registry's intake endpoint came back: submission **p664t75ap7wq**, with
the registry's own verification run 49571709435 over the package, and the submission in the
`verifying` state at the time of writing. The package is not registered, and will not be
registered unless a review comes back with no blocking problem and the author says so.

**The D7.1 interface observation** was filed on the third party's own tracker on 15 December
2026 at 10:28 UTC, as `DaidipyaMathur/ISP-LP` issue 1, after the deposit: it is an
observation about the artefact's interface, nothing more.


---

## 10. The revision of the Hexagon deposit (15-16 December 2026)

**Why it was not done in place.** The venue freezes a published version's metadata.
PATCH /api/v1/submissions/{draftId} on the published draft answers **409**
Draft metadata can no longer be changed; PUT answers 405; and the venue's own API
documentation says *other API surfaces remain read-only* - the only post-publication write
endpoints it documents are for the arXiv identifier, the formalization links and the catalog
tags. The human-understanding attestation is not one of them. The venue's licence vocabulary is
six values: HEX 1.0, HEX NOAI 1.0, CC BY 4.0, CC BY-SA 4.0, CC BY-NC-ND 4.0, CC0 1.0.
There is no non-commercial share-alike option - the API rejects CC BY-NC-SA 4.0 with *Choose
one of the available licenses* - so the deposit keeps **CC BY-SA 4.0**, and the non-commercial
share-alike licence goes on the citable bundle at Zenodo, which does offer cc-by-nc-sa-4.0.
That is the author's decision of 15 December 2026.

**How the revision is made.** The venue documents
POST /api/v1/submissions/{draftId}/revise - *create or resume a correction draft or a new
published revision*. Called on the published draft it returned the revision draft
b17cc08c-062e-49e1-977c-3d488bae8efc, carrying the work identifier 2612.02338 and every one
of v1's files. In that draft the attestation was set to some (the venue's own vocabulary is
all / some / none), the provenance sentence was aligned with it, the author-comments block
was rewritten (1,993 characters, under the venue's 2,000 cap) and the source archive was
re-expanded with method_paper.tex as the entry point. Nothing is committed: **v1 is untouched
and stays public under its own attestation**, and the revision is a second version, not a rewrite.

**What changed in the paper.** One sentence. The disclosure in section 8 now reads *human
understanding: some parts of the mathematics and the technical claims* instead of *all parts*.
The manuscript was recompiled with pdfLaTeX (3 passes; 32 pages; 0 errors, 0 undefined
references, 0 overfull boxes). The PDF's SHA-256 is
7176ab70c56381d065e21cf0848d96aceab1eade5548056ee6ed533e96603f0e; the earlier PDF's was
ada74372d2385a1ada07167f64f40d0be274668d246dda4b6a9f56751a18c617. The two differ in exactly
that sentence.

**The licence, in one place.** The deposit at the venue is under CC BY-SA 4.0; the citable
bundle published at Zenodo is under CC BY-NC-SA 4.0 for our own material; the vendored Anthropic
port keeps Apache-2.0 with its NOTICE intact. Where the deposit and the bundle differ, the
more restrictive terms apply to material taken from the bundle. README.md, venue/NOTICE.md,
DEPOSIT_FORM.md and DEPOSIT_FRONT_MATTER.md all say this, so that no document claims a
licence for a copy it does not carry.

**Status.** The revision draft is staged and uncommitted. The bundle's new version is published
at Zenodo with the revised PDF; the revision is committed after 00:00 UTC on 16 December 2026,
when the account's one-deposit-per-UTC-day allowance resets.

---

## 11. The third version of the Hexagon deposit, and the stale-identifier repair (17-19 December 2026)

**What was wrong.** The manuscript's citable-archive line named the version DOI of one
earlier bundle release (§10.5281/zenodo.25217583§, release v1.0.7) as the identifier to cite for
the work. That identifier is permanent and its own PDF carries it inside it, so the error
could not be edited out of the record it had already been written into; worse, the manuscript
PDF the venue had published (§2612.02338v2§) carried the same stale identifier twelve times.
That public PDF is 743,464 bytes, SHA-256
§cc6ee9926927af8e1a493c160c2e71ab8386cd225e878fd15483369333492481§, and a text extraction of
it finds §25217583§ twelve times, §25245650§ zero times and §25176952§ twice.

**What was changed.** The manuscript's citable line, the bundle's venue README and the
bundle's release documents now name the **concept DOI** (§10.5281/zenodo.25176952§) and the
**latest published release** with its date (§v1.0.10§, §10.5281/zenodo.25245650§, as of
17 December 2026), instead of naming one earlier release as though it were the current one.
The venue's README, which travels inside the deposited source archive, was corrected in the
same pass.

**The deposit.** The corrected source was deposited at the venue as the third version of the
work, §2612.02338v3§, committed on 17 December 2026 at 15:19:55 UTC (draft
§ff73c502-a380-4336-a6bc-9db8f2c33570§, receipt's source-tree SHA-256
§92fb27e455d0baa9dbd78aaf12525a2874194959c231ca14e6887d11860d3242§). The venue's own
screening job completed (four attempts), the venue's own compile job completed, and the
venue's PDF-review job completed; the draft's status is §under_review§, which is the human
moderator's step, and the draft expires on 24 December 2026. The venue compiles the PDF
itself, so the deposit identifies the manuscript by its **source** SHA-256
(§4e7df098e82ddbbb13c33a0a57e1688e0c823d83d1aa47cbbc5455e9803736db§), not by a PDF byte
hash. As of 19 December 2026, 08:5x UTC, §https://hexagonmath.org/pdf/2612.02338v3§ answers
404 and §2612.02338v2§ is still the public version; nothing in this bundle depends on that
publication.

**What this release carries.** The manuscript's PDF is recompiled with pdfLaTeX (3 passes; 0
errors; 0 undefined references) from that same deposited source: 522,194 bytes, SHA-256
§8ade5063129df6f03481b5d785a29b767ddf74fa149daa8eaa8d5ad2e3b8bdbd§, 33 pages; a text
extraction finds §25217583§ zero times, §25245650§ twelve times and §25176952§ twelve
times. The Zenodo record ships the manuscript's source, that PDF and the frozen bundle
archive, so the latest published release carries the corrected manuscript; the stale
identifier stays inside the permanent v1.0.7 and v1.0.10 records, which is a property of the
archive rather than of this release.
