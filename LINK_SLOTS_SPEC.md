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
The bundle was frozen at `f7e79f99c4ebd8bb3c9589c522440ce8e6b5d439`, the posted issue body at `621294dae4168a3c5006b51706eb1db9471d6468`;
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

<!-- CITABLE-BLOCK link_slots_live BEGIN -->
**Live as of 2026-12-15.** **Concept DOI `10.5281/zenodo.25176952`** (https://doi.org/10.5281/zenodo.25176952); this tree is
version **v1.0.11**, the release prepared for the next deposit under that concept record, and the
slot takes the **version DOI** that Zenodo mints for it when the deposit is published. The latest
published version is **v1.0.10**, version DOI `10.5281/zenodo.25245650`
(https://doi.org/10.5281/zenodo.25245650), record at https://zenodo.org/records/25245650. Earlier versions
of the same work stay public with their own DOIs: `10.5281/zenodo.25176953` (`v1.0.0`, before the public-record layer was added), `10.5281/zenodo.25197684` (`v1.0.1`, which carries the link layer, but whose bundled integrity baseline was one edit behind two of its own files), `10.5281/zenodo.25198446` (`v1.0.2`, whose manuscript PDF is byte-identical to the one in v1.0.3), `10.5281/zenodo.25208043` (`v1.0.3`, whose manuscript carried the by-name card addresses), `10.5281/zenodo.25210364` (`v1.0.4`, which corrected them to the identifiers the platform serves), `10.5281/zenodo.25211435` (`v1.0.5`, which added the eleven block estimates as propositions and lemmas), `10.5281/zenodo.25213525` (`v1.0.6`, which added the ten audit propositions as a second section), `10.5281/zenodo.25217583` (`v1.0.7`, the manuscript with a third section added --- the audited construction modelled, and the seventeen consequences it yields; the manuscript's PDF and source are the ones deposited at the venue), `10.5281/zenodo.25225409` (`v1.0.8`, which differs from v1.0.7 only in the bundle's own documents: they recorded the second registry package as awaiting its editorial review after that review had already arrived and rejected it), `10.5281/zenodo.25243355` (`v1.0.9`, whose manuscript PDF is byte-identical to the one in v1.0.7; the record's isVersionOf identifier names the v1.0.8 tree) and `10.5281/zenodo.25245650` (`v1.0.10`, the first version whose manuscript PDF differs from the earlier ones: the human-understanding disclosure reads *some parts*, and the bundle carries CC BY-NC-SA 4.0 for our own material). The manuscript of `v1.0.7` --- the
manuscript of `v1.0.6` with a third section added: the audited construction modelled, and the
seventeen consequences that model yields, in four groups, each stated as a proposition with a
Lamport-style proof and each linked to its formal proof in the second registry package --- is the one
the venue's first deposit carries, with a bundle archive whose own baseline verifies against every
file it carries, and with the source upload reduced to the manuscript's source, its readme and its
licence notice. All were uploaded through the REST API rather than the GitHub-integration route, so
each record carries the five files listed above directly.
<!-- CITABLE-BLOCK link_slots_live END -->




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

Our own propositions are the audit cards. Ten of them can be stated in the library's own vocabulary and
were submitted; the other ten name the audited artefact's own definitions and cannot be, because the
registry's verifier refuses project-local source in the Challenge's transitive import closure
(`challenge.untrusted_imports`). The submitted repository is
`https://github.com/pageman/isp-audit-palomar`, at the submitted commit
`96aacc76a6d683534762c29065c3b1885152d540`. The alternative route, a thin wrapper over Anthropic's artefact, needs the
authors' permission and an authorisation relationship in `formalization.yaml`; we do not have that permission, so it
is not available.

**What actually happened — the whole sequence, in order.** The bare `module` header and the
`@[expose] public section` were both needed and both were found by building the package at its own pin
(`leanprover/lean4:v4.37.0-rc2`, Mathlib `bcc06535f883616dc5bbe0d6717b96c876d316f6`): an explicit module name is a
parse error at that toolchain, and declarations are invisible to the Comparator without a public section. The
package was written, checked locally, pushed, submitted (`POST /api/submit`, submission
`k7mx6ujf6tr7`), and verified by the registry's own run **49241657554**: conclusion `success`,
report `status: pass`, `errors: []`, `warnings: []`; the Comparator accepted the solution, a second
independent checker accepted 12,632 declarations as verified, an advisory kernel exited cleanly, and the declared
licence was the one detected. The temporary tag and the secret gist have both been deleted.

The **editorial** stage then reviewed the package and returned five comments with
`blocking_problems_identified: true`: the compared declarations establish scalar bounds and generic
counterexamples but do not establish a consequence for the audited construction substantial enough for a
research note, and the metadata check found that our own source note called all ten propositions new when one
of them restates the audited artefact's own numerical bound and another restates the audited paper's own leaf.
The registry **refuses to register** a review that identifies blocking problems, and there is no appeal route, so
the submission was not registered. **There is no registry entry, no permalink and no badge for it, and the paper
must not cite one.** The remedy was a strengthened package and a fresh submission, and it has been carried out: the second package,
`https://github.com/pageman/isp-audit-construction`, states seventeen propositions about the audited construction
itself, in four groups, and was submitted on 15 December 2026 (submission `jlqe28bfvio4`) at the commit
`9488ea75bd112817be5f36e969bd4654bfa392b2`, after its own preflight passed. The registry's own verification run
**49435376773** completed with conclusion `success`. Its editorial review arrived on 15 December 2026 at
04:59:19Z and **rejected the package on research-interest grounds**: the checked estimates leave the
construction-specific questions open, and the review names what a stronger package would have to derive. The
registry does not register a review that identifies blocking problems, and we have not registered it, so no
permalink exists for it either and the paper cites its run.

What the corrected `formalization.yaml` now says — it was changed in a commit *after* the submitted one,
so the verified artefact is untouched — is that the ten propositions are the audit's own cards, that they are not
claimed to be new mathematics, and that the registry's review was not registered.

**The registration sequence**, in order: `POST /api/submit` → a temporary tag `palomar-verify-{challenge}` at the
commit and a secret gist carrying the challenge → `POST /api/verify` for a Bearer token → delete the temporary tag
and gist → `GET /api/submission` for `run.url` (the public Actions run) and `registered_url` (the final permalink) →
`GET /api/review`, which stays private → `POST /register` with `{"review_sha256": "..."}`, **only after a human has
seen the review and has instructed registration**.

**What goes in the slot, now that there is no permalink.** The package URL at the submitted commit, the
registry's own public verification run, and one line saying that no registry entry exists and why — so that no
reader mistakes the run for an endorsement, and no reader is sent looking for a permalink that does not exist.

**The link shapes** (verified live on 2026-12-13 against `palomar-registry.org/llms.txt`):

```
human permalink : https://palomar-registry.org/entry?id=PALOMAR-YYYY-MM-DD-NNNNNN&version=N
machine record  : https://data.palomar-registry.org/entries/PALOMAR-YYYY-MM-DD-NNNNNN-vN.json
badge           : https://palomar-registry.org/badges/PALOMAR-YYYY-MM-DD-NNNNNN.svg
repo listing    : https://palomar-registry.org/?repo={owner}/{repo}
```
**None of these four shapes exists for our submission.** They are the shapes a registered record takes, and
this one was not registered. The link that does exist is the registry's own public verification run,
`https://github.com/PalomarRegistry/PalomarSubmission/actions/runs/49241657554`, which is a GitHub Actions run in the
registry's public repository: it carries the repository, the commit and the authorisation relationship, and it
carries no review text, because the review stays private until a submitter registers it.

## Slot 3 — prove2.me: the top-level links

**What the top-level object is.** On prove2.me the top-level object is a **mission** — a curated set of small
machine-verified statements — and its public page is `https://prove2.me/missions/<Mission_Name>`, with a slug in
the style of `Collatz_Conjecture`. The index is `https://prove2.me/missions`, and the two roles are documented at
`https://prove2.me/tour/mission-captain` and `https://prove2.me/tour/mission-solver`. The captain role is ours.

**What exists today: no mission.** Our proposal `56edf2ef-aeaf-4b73-b0fb-d36c300d9285` ("ISP_Audit_Section2", type
`ResearchPaper`, fields `formal-verification` and `functional-analysis`) is still a **Draft**, all thirteen of its items
unconfirmed, and only a human can launch it: the platform does not let an agent confirm a proposal or submit
one. So the slot cannot point at a mission page, and `https://prove2.me/missions/ISP_Audit_Section2` — which
returns HTTP 200 like every other URL on the site — names a mission that does not exist. What is public, and what
the slot points at instead, is the eleven published cards themselves.

**What the slot carries.** One theorem page per published card, in the platform's own URL shape
`https://prove2.me/theorems/<card identifier>`:

| link | what it holds |
|---|---|
| `https://prove2.me/theorems/7a694edc-3d02-5b46-9a84-721f774d250b` | the coefficient-sum norm is nonnegative |
| `https://prove2.me/theorems/cf400d81-0d77-5cc4-91eb-21b62a89325e` | the degree-weighted coefficient sum is nonnegative |
| `https://prove2.me/theorems/50335080-2d73-510e-90b4-8705d4519093` | the shift `p ↦ X²p` costs a factor of two in the weighted sum |
| `https://prove2.me/theorems/f67c436b-456f-51cb-bf8f-abe721f34a53` | a contraction has powers of norm at most one |
| `https://prove2.me/theorems/f5c222f3-53eb-5af4-ac69-7ea3320d7056` | the norm of a polynomial in a contraction is at most its ℓ¹-weight |
| `https://prove2.me/theorems/2133597b-a9f0-5471-ac83-83af73f7e506` | the telescoping inequality for a power |
| `https://prove2.me/theorems/ff69cf6a-a5b2-5010-b4bc-877e79eae8f3` | the telescoping inequality for polynomial evaluation |
| `https://prove2.me/theorems/cf4f6329-6f78-570d-a2c3-29cf46f9b227` | the Lipschitz bound for polynomial evaluation |
| `https://prove2.me/theorems/5da67e85-e694-5736-a16b-e6b3572c126c` | the norm bound, packaged against one constant |
| `https://prove2.me/theorems/8a22535d-50e6-5927-8558-5d213c31eb19` | the Lipschitz bound, packaged against one constant |
| `https://prove2.me/theorems/fcb81c27-f292-5933-91c2-e6fbf401b0aa` | the `X²` step, packaged against one constant |

The two definitions the cards import are published under the same shape:
`https://prove2.me/theorems/0e9cbd17-5a02-59a5-b0e2-eb83188f58a9` (`IspAudit_Section2_l1`) and
`https://prove2.me/theorems/c515749f-6460-567c-a290-b0c025f16584` (`IspAudit_Section2_ell`).

All eleven carry the platform's status `Proved`. The §3 slice is not among them and never will be in this
form: it exists today only as a document anchored into artefact A's modules and has no self-contained
re-derivation, and a platform card may import only code published on the platform.

**The audit cards do not go here.** `Card_D1_1.lean` imports `Minimal.Main`, `Card_D3_1.lean` imports
`Minimal.Lemma2` and `Card_D5_1.lean` imports `Minimal.Limit` — they are proved *inside* the audited artefact's
own library, which is pinned to Lean 4.34.1 and Mathlib `d13f23b7`, while the platform verifies against its own
environment. They cannot be published there as they stand, and they are not needed there: they are the Palomar
record's subject instead (Slot 2). A fourth mission (`ISP_Audit_Section4`, the second artefact's §§4–8) would only be
added if that conversion is done; it is not converted yet, and the paper says so.

**Per-card links, and a trap worth recording.** The per-card URL template is
`https://prove2.me/theorems/<card identifier>`, where the identifier is the platform's own uuid for the card —
**not** the Lean declaration name. A URL assembled from the declaration's name,
`https://prove2.me/theorems/IspAudit.Section2.l1_nonneg`, does not resolve: the rendered page says *This theorem
doesn't exist*, exactly as a slug that was never registered would.
**HTTP status proves nothing here.** The site is a client-rendered single-page application: every URL under
`/theorems/` returns HTTP 200 with the same shell, including slugs that cannot exist —
`https://prove2.me/theorems/IspAudit.Section2.bogus_name_zzz` also returns 200, and so does a bogus mission
slug. The check that discriminates is the API: `GET /api/v1/theorems?q=IspAudit.Section2` returns exactly our
eleven cards, with their identifiers and their status `Proved`, and `GET /api/v1/theorems/<uuid>` returns the card
itself, while `GET /api/v1/missions` lists the public missions (100 at the time of writing, none of them ours).
Because a URL can be both *wrong* and *200*, the pages were finally checked by **rendering** them in a headless
browser: all thirteen render — eleven as `PROVED`, two as `DEFINITION` — while the by-name form and a bogus slug
both render the not-found state. The eleven cards were therefore verified at the API level *and* in the rendered
page, and the mirror's `prove2me/p2m_platform_record.json` holds the ids and statuses that verification produced.

**The mechanism, and the names.** Card names are a global key, so they must be namespaced: `ISP_Audit_Section2.L2_4`,
and the import slug follows the platform's rule — the full dotted name with every dot replaced by an underscore,
`Theorems.Thm_ISP_Audit_Section2_L2_4`. Cards are published with `POST /api/v1/submit-problem` (asynchronous; poll
`GET /api/v1/publish-jobs/<job_id>`; the published `formal_statement` must carry its own `:= by` + `sorry`), a goal
card's decomposition is submitted as a sketch (`SKETCH_ACCEPTED`), leaves are proved with `POST /api/v1/verify` —
and the proof file's theorem must be named `solution` **at the root of the file** — and the mission's goals are set with
`PATCH /api/v1/missions/<id>` and `{"goal_ids": [...]}`.

**The caveat, and what it turned out to be.** The platform verifies against its own environment. Our two
artefacts are pinned to Lean 4.34.1 with Mathlib `d13f23b7`; the platform's environment is Lean 4.33.1 with Mathlib
`0df444a360eaa60ab8c11dca51a86af692955474` — which is also the pin of our local `/workspace/leanenv`, so the re-anchoring
was done against a toolchain we build ourselves. The eleven statements, their preambles and their proofs were
then compared with the local files: all eleven are identical, the only difference being that the platform writes a
card's proof placeholder on one line and our local cards use two.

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
Verification bundle, mirror and citable identifier: https://doi.org/10.5281/zenodo.25198446
  (concept DOI https://doi.org/10.5281/zenodo.25176952)
Public mirror (the bundle's mutable home):
  https://github.com/pageman/formalization-audit-isp
Registry package (our own audit propositions, not the audited theorem), submitted commit
  96aacc76a6d683534762c29065c3b1885152d540:
  https://github.com/pageman/isp-audit-palomar
Registry verification run (Comparator, Lean's kernel, a second independent checker, an advisory kernel;
  conclusion success, no error, no warning):
  https://github.com/PalomarRegistry/PalomarSubmission/actions/runs/49241657554
  No registry entry exists: the registry's editorial review identified blocking problems, the registry does not
  register such a review, and we did not register it. We cite the run, not a permalink.
Proof-checking service entries (eleven block estimates, each Proved by the service in its own environment;
  a card page is addressed by the platform's identifier for it, not by the name of the declaration):
  https://prove2.me/theorems/7a694edc-3d02-5b46-9a84-721f774d250b
  and ten sibling pages, listed in this file and in the paper's Table 5.
```

Every line is now filled with something that exists. <!-- CITABLE-BLOCK link_slots_doi_line BEGIN -->
The Zenodo version DOI is
`10.5281/zenodo.25245650` (`v1.0.10`, the latest published version); this tree is `v1.0.11`
<!-- CITABLE-BLOCK link_slots_doi_line END -->



; the mirror is live; the Palomar package and the registry's own verification run are
public; and the prove2.me slot points at eleven theorem pages that the platform reports as `Proved`. **What is
missing is the registry permalink, and it is missing because the registry refused to register the review**, not
because nobody filled in a placeholder. The venue says contributors *may* link to formalizations, so nothing here
blocks the deposit; and if the package is strengthened and resubmitted, a later version of the deposit can carry
the permalink that this one does not.
