# The account-holder steps — a step-by-step checklist

*Prepared 2026-12-13, at the contributor's request.* Everything below needs an account you control; none
of it can be done from this environment. Each step names the exact file to edit afterwards, so that the
manuscript, the front matter and the deposit form never drift apart.

**Order matters:** step 0 first (the venue requires an ORCID-linked human contributor, and the mirror
must cite the same person), then 1 then 2, then 5, then 6. Steps 3 and 4 are optional slots and can be
filled later — a missing Palomar or prove2.me entry does not block the deposit.

---

## Step 0 — Contributor identity (blocks everything)

1. Register or reuse an ORCID iD for the human contributor.
2. Edit **one** line of the manuscript, `method_paper.tex`:22:

   ```
   \address{\texttt{[CONTRIBUTOR NAME]}, \texttt{[AFFILIATION]}, ORCID \texttt{[ORCID iD]}, \texttt{[EMAIL]}}
   ```

   Replace the four bracketed fields. The venue's rule is explicit: *artificial-intelligence systems
   cannot be contributors*, so this is one human name and one ORCID.
3. Recompile and copy the PDF back:

   ```sh
   cd /workspace/HEXAGON/_mp_build
   for i in 1 2; do pdflatex -interaction=nonstopmode ../method_paper.tex > run$i.log 2>&1; done
   cp method_paper.pdf /workspace/HEXAGON/method_paper.pdf
   ```

   Check `grep -c '^!' run2.log` gives 0 errors and `grep -cE 'LaTeX Warning: (Reference|Citation)' run2.log` gives 0.
4. Refresh the integrity baseline so the watchdog does not report the legitimate edit as damage:

   ```sh
   cd /workspace/HEXAGON && python3 refresh_pause_baseline.py && sha256sum -c hodge_pause_baseline.sha256
   ```

---

## Step 1 — The public mirror (a GitHub repository you control)

The mirror is where the Lean and the audit scripts live; the PDF carries no Lean source, by the venue's
rule.

1. Create a **public** repository, e.g. `<owner>/formalization-audit-isp`.
2. Copy in the bundle — `/workspace/HEXAGON` — as follows:

   | include | why |
   |---|---|
   | `bundle/` — `method_paper.tex`, the checkers, the two manifests and the card manifests, the declaration index, the five ledgers, the execution records, the logs, the compliance audit, the gate and its report, `hodge_pause_baseline.sha256` | the bundle: the instrument and its evidence |
   | `lean/cards/` — the `.lean` card files | our own kernel-checked propositions |
   | `lean/lamport/` — `Blocks_lamport.lean` (imports Mathlib only, so it is portable) | our self-contained re-derivation |
   | `vendor/isp-hilbert-spaces/` — the *ported* copy of artefact A's development, with Anthropic's `LICENSE` and `NOTICE` verbatim at the subtree root | our cards import artefact A's modules (`Minimal.Main`, `Minimal.Lemma2`, `Minimal.Limit`), so the repo has to carry them for the cards to build and for Palomar to verify |
   | `README.md`, `CITATION.cff` | what the repository is, and how to cite it |

   **Do not** copy `api_key.txt`, `api.sh` or `api2.sh` from anywhere — credentials never go in the mirror.
3. Commit, push, then **tag a release** (`v1.0.0`) and record the 40-character commit SHA.
4. Write that SHA down — it goes into the front matter's Author-comments block (step 5).

---

## Step 2 — The Zenodo DOI

*What goes in the Zenodo deposit, what must stay out of it, and the two identifiers are
written out in `LINK_SLOTS_SPEC.md` §"Slot 1"; this step is the mechanics.*

1. In Zenodo, use the GitHub integration under *New version* then *On GitHub*, and connect the mirror
   repository.
2. Pick the release you tagged. Fill the metadata: title, creators = the ORCID-linked human, licence
   **Apache-2.0**, and the related identifiers.
3. Zenodo mints two identifiers: a **concept DOI** (the work) and a **version DOI** (this deposit).
   The venue's own listings cite the *versioned* release, so record the **version DOI**.
4. Keep the concept DOI too — it is the stable pointer for the mirror as it evolves.

---

## Step 3 — The Palomar permalink (optional, gated on a human decision)

*Full specification, including the exact permalink shapes and the registration sequence, in
`LINK_SLOTS_SPEC.md` §"Slot 2".*

**The registrable object is our own propositions, not the audited theorem** — and the three cards are the
subject: the operator-identity transfer, the reach lemma's statement against its proof, and the margin certificate.
They import artefact A's modules, so the submitted repository carries the ported copy of those modules with their
`LICENSE` and `NOTICE` intact. That is why the port must be finished: not only for the wrapper route, but for ours. The registry's scope rule excludes
purported solutions of famous open problems that lack a careful comparison with the standard conjecture, a serious
literature account and an honest gap statement — and the audited artefact is a purported solution of the invariant
subspace problem. So the record is an *original* development of our own statements (the three kernel-checked cards), with
`related_formalizations` recording artefact A's repository and commit. The thin-wrapper route over Anthropic's artefact
requires their permission, which we do not have.

Palomar registers *formal results*: a Challenge/Solution pair at one pinned GitHub commit, replayed
through Lean and NanoDa, with the permitted assumptions checked.

1. The port prerequisite is partly done: the port probe (`/workspace/isp_lean/port_probe/PROBE_OUTCOME.md`)
   established that `Statement.lean` compiles with a bare `module` header under
   `leanprover/lean4:v4.37.0-rc2` (the revision Mathlib master pins — *not* the nightly).
2. What remains: add the module header to the other Lean files, do the visibility pass
   (`public`, `public import`), rebuild, and run the Comparator + NanoDa replay.
3. The API handshake, in order: `POST /api/submit` (temporary verify tag plus a secret gist carrying the
   challenge) then `POST /api/verify` for a Bearer token, then `GET /api/submission` for the public run
   URL, then `GET /api/review`, and then **`POST /register` only after the review has been shown to you
   and you have instructed registration**.
4. The permalink it returns goes into the front matter.

---
## Step 4 — The prove2.me entry (optional)

prove2.me hosts *missions*: a curated set of small machine-verified statements that others try to prove. The
captain role fits this deposit, and the Lamport decomposition is exactly the right shape.

*The full specification — the three missions, their contents, the namespacing and the publication mechanics — is
in `LINK_SLOTS_SPEC.md` §"Slot 3"; this step is the mechanics.*

1. **One mission now**, because the mission is the platform's top-level object and the top-level link:
   `ISP_Audit_Section2` (paper §2, units L2.1–L2.15), whose Lean re-derivation `Blocks_lamport.lean` imports
   Mathlib only and is therefore portable. The public shape is `https://prove2.me/missions/<Mission_Name>`.
   A second mission, `ISP_Audit_Section3` (paper §3, units L3.1–L3.6), is gated on first writing a
   self-contained re-derivation: that slice exists today only as a document anchored into artefact A's modules.
   **The audit cards are not published here** — they import artefact A's modules, which are pinned to a different
   Mathlib than the platform's; they are the Palomar record's subject instead.
2. Publish each statement as a card with `POST /api/v1/submit-problem`, namespaced
   (`ISP_Audit_Section2.L2_4` → import slug `Theorems.Thm_ISP_Audit_Section2_L2_4`), then a sketch for each goal
   card, then the leaves with `POST /api/v1/verify` (the proof file's theorem is named `solution`, at the root of
   the file), then set the goals with `PATCH /api/v1/missions/<id>`.
3. **Re-anchor to the platform's environment first.** The platform verifies against its own Mathlib revision, not
   `d13f23b7`; the import gate refuses a card whose preamble imports something not yet proved.
4. The mission URL goes into the front matter (one line now; the §3 mission can be added in a later version).

---

## Step 5 — Fill the three link slots

Two files carry them, and they must agree:

* `DEPOSIT_FRONT_MATTER.md`:78–81 — the Author-comments block that is pasted into the venue's form;
* `DEPOSIT_FORM.md`:25–30 — the same block in the deposit record.

| slot | value from | shape |
|---|---|---|
| `<ZENODO-DOI>` | step 2 (the **version** DOI) | `https://doi.org/10.5281/zenodo.<VERSION-ID>` |
| `<GITHUB owner/repository>` and the 40-char SHA | step 1 | `https://github.com/<owner>/<repo> @ <SHA>` |
| `<PALOMAR-PERMALINK>` | step 3, if you do it | `https://palomar-registry.org/entry?id=PALOMAR-YYYY-MM-DD-NNNNNN&version=1`, plus the run URL |
| `<PROVE2ME-URL>` | step 4, if you do it — **three** mission URLs | `https://prove2.me/missions/ISP_Audit_Section2`, `.../ISP_Audit_Section3`, `.../ISP_Audit_Cards` |

The paste-ready block is at the end of `LINK_SLOTS_SPEC.md`.

---

## Step 6 — The venue submission itself

**This step can be executed from here.** The submission API bearer is already in the secret store:
`HEXAGON_TOKEN` (submission API) and `HEXAGON_BEARER` (submissions:write). Nothing else is missing once
steps 0 and 5 are done.

Checklist before the call:

| rule | status |
|---|---|
| one deposit per UTC day per new account | the slot is free and unspent |
| PDF no larger than 100 MiB | `method_paper.pdf` is about 350 KB |
| ZIP no larger than 100 MiB, expanded no larger than 250 MiB | the bundle is a few MB |
| pdfLaTeX sources only | yes — `method_paper.tex` compiles with plain `pdflatex` |
| **no Lean source in the submission** | the PDF contains declaration *names* and `file:line` pointers only; the Lean stays in the mirror (steps 1–2) |
| ORCID-linked human contributor | step 0 |
| AI-disclosure labels | the front matter sets *Primarily AI-generated text* plus *Human understanding: all parts*; keep them |
| acceptance is not a judgment of correctness | nothing in the deposit depends on the venue judging the mathematics |

Then paste the Author-comments block (step 5) into the venue's form and submit.

---

## Step 7 — The GitHub issue on `anthropics/formal-math`

Approved by you on 2026-12-13 and revised to carry the comparative point. The final text is in
`/workspace/HEXAGON/ISSUE_D3_1_draft.md`, together with the exact `gh` and `curl` commands.

This environment has **no GitHub credential and no GitHub connector**, so it must be posted from your
account. Either run the command yourself, or store a token with `public_repo` scope in the secret store
as `GITHUB_TOKEN` and I will post it and report the URL.

**Before you post, one decision remains:** the issue names `ISP-LP` and arXiv:2612.12033 and notes that
we have not reported the same point to those authors. If you want the issue to stay strictly about the
Anthropic artifact, say so and I will cut that section first.

There is also a follow-up you may or may not want: the identical observation applies to
`DaidipyaMathur/ISP-LP` itself (`Minimal/Lemma2.lean`:42, `Minimal/Lemma2Reach.lean`:22,
`Minimal/Lemma1.lean`:298). We have not opened that issue. It would be a second public post and is not
covered by the approval you gave for the Anthropic one, so it waits for you.
