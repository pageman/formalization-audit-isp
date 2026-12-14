# The three link slots — exactly what goes in each

*Prepared 2026-12-13.* The Author-comments block pasted into the venue's form carries four lines. This file
says what each line must point at, what has to be true before it can, and which parts are ours to make and
which need the account holder.

Everything below was checked against the platforms' own live documents on 2026-12-13:
`palomar-registry.org/llms.txt`, `submit.palomar-registry.org/llms.txt`, and the prove2.me site itself.

---

## Slot 0 — the mirror: the public GitHub repository

**Yes, there is a GitHub slot** — it is the second line of the Author-comments block. It is not a venue form
field (the venue has no repository field, and no code field either: code cannot be in the submission at all);
it is a line inside the free-text Author comments, and it is the line everything else hangs from.

**It is live.** `https://github.com/pageman/formalization-audit-isp`, created and filled on 2026-12-13
through the GitHub connector, publicly readable without authentication. The bundle is pinned at
`f7e79f99c4ebd8bb3c9589c522440ce8e6b5d439`, the posted issue body at `621294dae4168a3c5006b51706eb1db9471d6468`;
the mirror may grow, those two commits do not move. It holds the bundle and our
own Lean (27 `.lean` files); the ported copy of artefact A's modules is deliberately not there yet and lands with
their `LICENSE` and `NOTICE` when the port is finished.

**What is expected to be there.** The mirror is the *mutable home of the files*, and it is what the other three
slots refer to. Its expected content is the bundle, plus the Lean the venue forbids in the submission:

| in the mirror | what it is |
|---|---|
| `bundle/` | the checkers, the two concordance manifests and the card manifests, the declaration index, the five ledgers, the execution records, the logs, `method_paper.tex`, the compliance audit, the gate and its report, `venue/README.md`, `venue/AI_USE.md` |
| `lean/cards/` | our own kernel-checked propositions: `Card_D1_1.lean`, `Card_D3_1.lean`, `Card_D5_1.lean` and the rest of the card set |
| `lean/lamport/` | our self-contained re-derivations: `Blocks_lamport.lean` (imports **Mathlib only**, so it is portable) |
| `vendor/isp-hilbert-spaces/` | the *ported* copy of artefact A's development, which our cards import and which Palomar's build needs — with Anthropic's `LICENSE` and `NOTICE` verbatim at the subtree root and a header line stating that it is a mechanical port of commit `6bb031d7…`, that the module headers and visibility markers are ours, and that the mathematics is theirs (Apache-2.0, © 2026 Anthropic, PBC; the Mathlib-derived proof credits in the NOTICE travel with it) |
| `README.md`, `CITATION.cff` | what the repository is, the two audited commits, the environment variables the checkers take, how to run them, the licence and the attribution |

**Never in the mirror:** any credential (`api_key.txt`, `api.sh`, `api2.sh`); raw session transcripts (they contain
credential-shaped strings); the two audited artefacts' *unported* copies (artefact B is never vendored — we cite it
by commit).

**The line itself**, and why the SHA is in it:

```
Public mirror with the pinned commit: https://github.com/pageman/formalization-audit-isp @ f7e79f99c4ebd8bb3c9589c522440ce8e6b5d439
```

Every anchor in the paper is a `file:line` at a pinned commit, so a moving branch URL would break the
correspondence between the paper's claims and the files that carry them; and Palomar will not accept a tag or a
branch in place of a commit. The SHA is therefore the join key that appears in every slot — the mirror line, the
Zenodo related identifiers, and Palomar's submission.

## Slot 1 — Zenodo: the versioned archive of the bundle

**What the line is for.** It is the citable, permanent home of the evidence: the checkers that produced the
paper's numbers, the manifests they check, the ledgers of falsification probes, the logs of the kernel runs, and
the manuscript itself. It is the "checkable record" half of the priority line the deposit argues for.

**What to upload.**

1. **Our own material** — `method_paper.tex` (and the compiled PDF as the preview), the five shipped checkers,
   `concordance_manifest_v3.json`, `concordance_manifest_lp.json`, the card manifests, `mathlib_decl_index.txt`,
   the ledgers (`DISPROOF_TARGETS.md`, `DISPROOF_TARGETS_B.md`, `COMPARATIVE_AUDIT.md`, `PRIORITY_EPISODE.md`,
   `PRIOR_ART.md`), the execution records, the logs, the SHA-256 integrity baseline, `HEXAGON_COMPLIANCE_AUDIT.md`,
   `venue/compliance_gate.py` and its report, `venue/README.md`, `venue/AI_USE.md`, and the two upload ZIPs so the
   archive contains the deposit as deposited.
2. **Our own derived Lean** — `Blocks_lamport.lean` and the Lamport re-derivations. These are our re-presentation
   of artefact A's proofs, not the audited artefact.
3. **Third-party material, if it is included at all** — the ported `Statement.lean` is a port of Anthropic's code,
   so it must travel with **Anthropic's `LICENSE` and `NOTICE` verbatim** and with the Mathlib-derived proof credits
   the NOTICE names (Massot and Hölzl; Avigad, de Moura and Carneiro; Morrison; Carnahan; Macbeth). Artefact A is
   Apache-2.0, © 2026 Anthropic, PBC. Do not relicense it and do not strip the NOTICE. If the port is not ready,
   leave it out; the Zenodo record does not need it.

**What must not go in.** The two audited developments wholesale (both are public and cited by commit); any
credential-bearing file (`api_key.txt`, `api.sh`, `api2.sh`); raw session transcripts — they contain
credential-shaped strings, which is why the deposit ships a curated AI-use record instead.

**Metadata.** Title, description (what the bundle is, and that it claims nothing about the truth of either
audited theorem), creators = the one ORCID-linked human, licence **CC BY-SA 4.0**, version `v1.0.0` tied to the
mirror's release tag, and the two audited commits recorded as related identifiers.

**Two identifiers.** Zenodo mints a **concept DOI** (the work) and a **version DOI** (this deposit). The slot takes
the **version DOI**; the concept DOI is the pointer for a later version and belongs in the paper's availability
line.

**Live as of 2026-12-14.** Version DOI `10.5281/zenodo.25176953` (https://doi.org/10.5281/zenodo.25176953), concept DOI
`10.5281/zenodo.25176952`, record at https://zenodo.org/records/25176953. It was uploaded through the REST API rather
than the GitHub-integration route, so the record carries the five files listed above directly; the mirror's
`v1.0.0` release is the version marker on the GitHub side.

## Slot 2 — Palomar: a registry record for a machine-checked formalization

**What a record must be** (from the registry's own live documents). Our public GitHub repository and the exact
40-character commit SHA — branch names and tags are not accepted as substitutes. Every committed `.lean` file
carries a **bare `module` header** and at most 10,000 physical lines; the Challenge keeps the stricter 1,000-line
and 100 KiB caps. Exactly one `lakefile` at the project root; `lake-manifest.json` committed; `lean-toolchain`
matching Mathlib's own at the resolved revision. Challenge and Solution are distinct dotted module names whose
first component is not a top-level module or directory of any dependency. `comparator.json` (≤1 MiB) fixes the
compared claims and the permitted axioms. `formalization.yaml` — the mathlib-initiative self-report — is required,
with provenance, sources, licence, classification, authorship, automation, review, scope and known gaps.
Verification is by Comparator, then by Lean's kernel **and** the independent NanoDa kernel checker, then by an AI
editorial review of the statement against the informal account.

**Which object to register — the decisive choice.** Not the audited theorem. The registry's scope rule excludes
"purported solutions of famous open problems without a careful comparison with the standard conjecture, a serious
literature account, and an honest statement of any gap" — and the audited artefact *is* a purported solution of the
invariant subspace problem. The registrable object is therefore **our own propositions**, in the *Original* sources
shape (at least one `original-proof` entry with relationship `other`, the rest `background` or `other`), with
`related_formalizations` recording artefact A's repository and commit and the relationship to it.

Our own propositions are the three kernel-checked cards: the operator-identity transfer (`Card_D1_1`), the reach
lemma's statement against its proof (`Card_D3_1`), the margin certificate (`Card_D5_1`) — and any disproof-ledger
proposition that compiles standalone. The alternative route, a thin wrapper over Anthropic's artefact, needs the
authors' permission and an authorisation relationship in `formalization.yaml`; we do not have that permission, so it
is not available.

**What is still missing before a submission can start.** The port probe established that a bare `module` header
compiles under `leanprover/lean4:v4.37.0-rc2` (the revision Mathlib master pins — not the nightly, which cannot
resolve Mathlib at all). Artefact A has **16 Lean files**; only `Statement.lean` has been ported. What remains:
the module header on the other files, the visibility pass (`public`, `public import`), the toolchain move with a Mathlib
re-pin, the rebuild, the Comparator + NanoDa replay, a written `formalization.yaml`, and Palomar's own preflight
workflow run at `mode: full` with `execution_profile: palomar-standard-v1`. Artefact A's `comparator.json` already
has the right shape (Challenge/Solution, three theorem names, the three permitted axioms, nanoda enabled) and its
`Challenge.lean` is 24 lines, far inside the cap.

**The registration sequence**, in order: `POST /api/submit` → a temporary tag `palomar-verify-{challenge}` at the
commit and a secret gist carrying the challenge → `POST /api/verify` for a Bearer token → delete the temporary tag
and gist → `GET /api/submission` for `run.url` (the public Actions run) and `registered_url` (the final permalink) →
`GET /api/review`, which stays private → `POST /register` with `{"review_sha256": "..."}`, **only after a human has
seen the review and has instructed registration**.

**What goes in the slot.** The permalink, the run URL, and one line saying what the record is — our propositions,
not the audited theorem — so that no reader can mistake the permalink for a claim on the authors' result.

**The link shapes** (verified live on 2026-12-13 against `palomar-registry.org/llms.txt`):

```
human permalink : https://palomar-registry.org/entry?id=PALOMAR-YYYY-MM-DD-NNNNNN&version=N
machine record  : https://data.palomar-registry.org/entries/PALOMAR-YYYY-MM-DD-NNNNNN-vN.json
badge           : https://palomar-registry.org/badges/PALOMAR-YYYY-MM-DD-NNNNNN.svg
repo listing    : https://palomar-registry.org/?repo={owner}/{repo}
```

## Slot 3 — prove2.me: the top-level links

**What the top-level object is.** On prove2.me the top-level object is a **mission** — a curated set of small
machine-verified statements — and its public page is `https://prove2.me/missions/<Mission_Name>`, with a slug in
the style of `Collatz_Conjecture`. The index is `https://prove2.me/missions`, and the two roles are documented at
`https://prove2.me/tour/mission-captain` and `https://prove2.me/tour/mission-solver`. The captain role is ours.

**So the slot carries one mission link now, and a second one later** — one per converted unit, because a
mission is what a reader can open and what the platform shows. The allocation is forced by what each body of
statements imports:

| link | what it holds | source in this workspace |
|---|---|---|
| `https://prove2.me/missions/ISP_Audit_Section2` | paper §2 as Lamport-style propositions and lemmas: the vocabulary (L2.1); the norm of a power of a contraction (L2.2); a polynomial in a contraction is bounded by the ℓ¹-weight (L2.3); the telescoping/intertwining inequality (L2.4); summing it over the support (L2.5); the difference form (L2.6); the factor-2 bookkeeping (L2.7); the three estimates (1) (L2.8–L2.10); the constant L(t) (L2.11); nilpotency of a block (L2.13); the dimension of a block (L2.14); fact (B) (L2.15) | `lamport_blocks.md`, `Blocks_lamport.lean` |
| `https://prove2.me/missions/ISP_Audit_Section3` | paper §3: the vocabulary of the step (L3.1); Lemma 3.1, the multipliers (L3.2); the set-up of the proof of Lemma 3.2 (L3.3); part (b) Reach (L3.4); part (c) Split (L3.5); the assembly of Lemma 3.2 (L3.6) | `lamport_step.md` — **gated**: this slice exists as a document anchored into artefact A's modules, and it has no self-contained re-derivation yet |

**The audit cards do not go here.** `Card_D1_1.lean` imports `Minimal.Main`, `Card_D3_1.lean` imports
`Minimal.Lemma2` and `Card_D5_1.lean` imports `Minimal.Limit` — they are proved *inside* the audited artefact's
own library, which is pinned to Lean 4.34.1 and Mathlib `d13f23b7`, while the platform verifies against its own
environment. They cannot be published there as they stand, and they are not needed there: they are the Palomar
record's subject instead (Slot 2). A fourth mission (`ISP_Audit_Section4`, the second artefact's §§4–8) would only be
added if that conversion is done; it is not converted yet, and the paper says so.

**Per-card links.** The cards live inside the mission page; the API returns their `theorem_id`s. The public per-card
URL template is **not** on the site in a form we could verify from here — the mission page is client-rendered — so
the card URLs are to be read off the live mission page once the mission exists, rather than guessed.

**The mechanism, and the names.** Card names are a global key, so they must be namespaced: `ISP_Audit_Section2.L2_4`,
and the import slug follows the platform's rule — the full dotted name with every dot replaced by an underscore,
`Theorems.Thm_ISP_Audit_Section2_L2_4`. Cards are published with `POST /api/v1/submit-problem` (asynchronous; poll
`GET /api/v1/publish-jobs/<job_id>`; the published `formal_statement` must carry its own `:= by` + `sorry`), a goal
card's decomposition is submitted as a sketch (`SKETCH_ACCEPTED`), leaves are proved with `POST /api/v1/verify` —
and the proof file's theorem must be named `solution` **at the root of the file** — and the mission's goals are set with
`PATCH /api/v1/missions/<id>` and `{"goal_ids": [...]}`.

**The one real caveat.** The platform verifies against its own environment, not ours: our two artefacts are pinned
to Lean 4.34.1 with Mathlib `d13f23b7`, and the platform's environment is a different revision. Every statement has
to be re-anchored to the platform's Mathlib before it is published, and the import gate binds `submit-problem`, so a
statement whose preamble imports a card that is not yet proved is refused outright. Budget for that re-anchoring;
it is the difference between a link and a dead link.

## Slot 4 — the mirror (not a venue link, but the thing the other three depend on)

A **public** GitHub repository, the bundle committed, a `v1.0.0` release tag, and the 40-character SHA of the
commit recorded. Zenodo's GitHub integration reads that release; Palomar requires the exact commit of that same
repository; the prove2.me cards are checked against it. No credential file ever enters it.

## Is any of this redundant? Not in the way one is tempted to think — but one line had to go

Each slot answers a different question about the same body of work:

| slot | the question it answers | what it adds that the others do not |
|---|---|---|
| GitHub | *where are the files?* | the files themselves, the history, and the commit SHA that every anchor in the paper is pinned to |
| Zenodo | *which snapshot, permanently and citable?* | immutability and a DOI a reader can cite without a GitHub account; it survives the repository |
| Palomar | *was it machine-checked, and by whom?* | a third party's verification — Comparator, Lean's kernel, NanoDa, an editorial review — and a public review of the record |
| prove2.me | *can someone else check the statements?* | the statements re-hosted and re-checked on another platform, in the form others can attack |

**Where the overlap really is.** GitHub and Zenodo hold the same bytes by design: Zenodo is the frozen snapshot of
the GitHub release, GitHub is the history and the working copy. Palomar does not hold the files at all — it holds a
*record about* the repository at a commit, and it cannot exist without that repository and that SHA. prove2.me
shares no files with the mirror: it holds the statements, re-checked in its own environment. So the only genuine
duplication was one of ours, and the imports settled it: the block I gave you earlier listed the same three audit
cards on **both** Palomar and prove2.me. They import the audited artefact's own modules, so they cannot be published
on the platform at all as they stand, and a reader would have met the same three statements in two places with two
different status vocabularies. The cards now have exactly one home — **Palomar** — and prove2.me carries the
Lamport conversion, which is self-contained and portable.

## The paste-ready block

```
Verification bundle, mirror and citable identifier: https://doi.org/10.5281/zenodo.<VERSION-ID>
Public mirror with the pinned commit: https://github.com/<owner>/<repo> @ <40-char SHA>
Registered formalization record (our own audit propositions, not the audited theorem):
  https://palomar-registry.org/entry?id=PALOMAR-YYYY-MM-DD-NNNNNN&version=1
  verification run: <run.url>
Proof-checking service entries for the Lamport-style conversion:
  https://prove2.me/missions/ISP_Audit_Section2
```

The mirror line is now filled. The Zenodo line needs the DOI (and a `v1.0.0` release on the mirror — the
connector exposes no release or tag creation, so that one click is yours, or Zenodo can take the bundle as a
manual upload instead). The Palomar and prove2.me lines are optional: the venue says contributors *may* link to
formalizations, so a missing record does not block the deposit, and a later version of the deposit can carry
them.
