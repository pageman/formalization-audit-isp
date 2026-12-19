# The account-holder steps — a step-by-step checklist

*Prepared 2026-12-13, at the contributor's request.* Everything below needs an account you control; none
of it can be done from this environment. Each step names the exact file to edit afterwards, so that the
manuscript, the front matter and the deposit form never drift apart.

**Order matters:** step 0 was first and is now **done** (the venue requires an ORCID-linked human
contributor, and the mirror must cite the same person); then 1 then 2, then 5, then 6. Steps 3 and 4 are
optional slots and can be filled later — a missing Palomar or prove2.me entry does not block the deposit.

---

## Step 0 — Contributor identity (blocks everything)

**DONE (2026-12-14).** The contributor is **Paul Pajo**, *Independent Researcher*,
`paulamerigo.pajojr@benilde.edu.ph`, ORCID **`0000-0002-0044-3114`** — the only "Paul Pajo" on the ORCID
registry ("Paul Amerigo Jr. II", De La Salle University), whose institutional domain matches the address.
The Hexagon account is **`pageman`** and has to be signed in with that same iD: the venue reads the ORCID
from the sign-in and prints it beside the name on the record page.

The four macros at the top of `method_paper.tex` were filled with those values and the byline became the
author's name; the address block and the PDF metadata follow the same macros, so no placeholder survives.
The venue's rule is explicit: *artificial-intelligence systems cannot be contributors*, so this is one
human name and one ORCID.

(What was done, for the record:)

1. Register or reuse an ORCID iD for the human contributor. — `0000-0002-0044-3114`
2. Edit the four macros at the top of the manuscript, `method_paper.tex`:25:

   ```
   \newcommand{\contributorname}{Paul Pajo}
   \newcommand{\contributoraffiliation}{Independent Researcher}
   \newcommand{\contributororcid}{0000-0002-0044-3114}
   \newcommand{\contributoremail}{paulamerigo.pajojr@benilde.edu.ph}
   ```

   The venue's rule is explicit: *artificial-intelligence systems cannot be contributors*, so this is one
   human name and one ORCID.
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

1. **DONE (2026-12-13, through the GitHub connector).** The public repository
   **`https://github.com/pageman/formalization-audit-isp`** carries the bundle, our own Lean (27 `.lean` files)
   and the posted issue body, and no credential. Two immutable pins: the **bundle** at
   **`f7e79f99c4ebd8bb3c9589c522440ce8e6b5d439`** — the commit at which the bundle was first frozen, and which every anchor and every citation names — and the
   **posted issue body** at **`621294dae4168a3c5006b51706eb1db9471d6468`** (
   `issue/ISSUE_D3_1_body_posted.md`). The mirror may grow; those two commits do not move. The ported copy
   of the first artefact's modules is deliberately **not** there yet, and lands with their `LICENSE` and
   `NOTICE` when the port is finished.

   (Original steps, for reference:)
   Create a **public** repository, e.g. `<owner>/formalization-audit-isp`.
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

<!-- CITABLE-BLOCK link_checklist_step2 BEGIN -->
**DONE (2026-12-15).** The bundle is published: the concept record is `10.5281/zenodo.25176952`
(https://doi.org/10.5281/zenodo.25176952), and this tree is version `v1.0.11` --- the release prepared for the
next deposit under that concept record, whose version DOI Zenodo mints when the deposit is
published. The latest published version is `v1.0.10`, version DOI `10.5281/zenodo.25245650`
(https://doi.org/10.5281/zenodo.25245650), record at https://zenodo.org/records/25245650, licence CC BY-NC-SA
4.0 for our own material, creator the ORCID-linked human.

Earlier versions of the same work stay public with their own DOIs: `10.5281/zenodo.25176953` (`v1.0.0`, before the public-record layer was added), `10.5281/zenodo.25197684` (`v1.0.1`, which carries the link layer, but whose bundled integrity baseline was one edit behind two of its own files), `10.5281/zenodo.25198446` (`v1.0.2`, whose manuscript PDF is byte-identical to the one in v1.0.3), `10.5281/zenodo.25208043` (`v1.0.3`, whose manuscript carried the by-name card addresses), `10.5281/zenodo.25210364` (`v1.0.4`, which corrected them to the identifiers the platform serves), `10.5281/zenodo.25211435` (`v1.0.5`, which added the eleven block estimates as propositions and lemmas), `10.5281/zenodo.25213525` (`v1.0.6`, which added the ten audit propositions as a second section), `10.5281/zenodo.25217583` (`v1.0.7`, the manuscript with a third section added --- the audited construction modelled, and the seventeen consequences it yields; the manuscript's PDF and source are the ones deposited at the venue), `10.5281/zenodo.25225409` (`v1.0.8`, which differs from v1.0.7 only in the bundle's own documents: they recorded the second registry package as awaiting its editorial review after that review had already arrived and rejected it), `10.5281/zenodo.25243355` (`v1.0.9`, whose manuscript PDF is byte-identical to the one in v1.0.7; the record's isVersionOf identifier names the v1.0.8 tree) and `10.5281/zenodo.25245650` (`v1.0.10`, the first version whose manuscript PDF differs from the earlier ones: the human-understanding disclosure reads *some parts*, and the bundle carries CC BY-NC-SA 4.0 for our own material). The manuscript of
`v1.0.7` --- the manuscript of `v1.0.6` with a third section added: the audited construction
modelled, and the seventeen consequences that model yields, in four groups, each stated as a
proposition with a Lamport-style proof and each linked to its formal proof in the second registry
package --- is the one the venue's first deposit carries, and every published version's archive
carries the integrity baseline that lists the files it carries.

<!-- CITABLE-BLOCK link_checklist_step2 END -->




*How it was uploaded.* Through Zenodo's REST API rather than the GitHub-integration route, so the record carries
the files directly: the paper's PDF as the preview, `method_paper.tex`, `hexagon_upload_1_source.zip`,
`hexagon_upload_2_ai_use.zip` (both exactly as deposited), and the bundle tree as one archive. Metadata: title
*Auditing AI-generated Lean 4 formalizations: the audit bundle*, creator the ORCID-linked human, licence
**CC BY-SA 4.0**, access open, and three related identifiers — this mirror (`isVersionOf`) and the two audited
commits (`isDerivedFrom`).

## Step 3 — The Palomar entry (twice submitted, both verified, **neither registered**)

*Full specification, including the exact permalink shapes and the registration sequence, in
`LINK_SLOTS_SPEC.md` §"Slot 2".*

**This slot is closed, and closed by the registry, not by us.** What happened, in order:

1. The registrable object was our own propositions, never the audited theorem — ten of the audit cards that
   can be stated in the library's own vocabulary. The Challenge imports the library and nothing else, because the
   registry's verifier refuses project-local source in the Challenge's transitive import closure; the ten cards
   that name the audited artefact's own definitions stayed in the bundle.
2. The package was built at its own pin (`leanprover/lean4:v4.37.0-rc2`, Mathlib `bcc06535…`), pushed to
   `https://github.com/pageman/isp-audit-palomar`, and submitted (`POST /api/submit`, submission
   `k7mx6ujf6tr7`). The submitted commit is `96aacc76a6d683534762c29065c3b1885152d540`.
3. The registry's own verification run **49241657554** completed with conclusion `success`, report `status: pass`,
   `errors: []`, `warnings: []`: the Comparator accepted the solution, a second independent checker accepted
   12,632 declarations as verified, an advisory kernel exited cleanly, and the declared licence was the one
   detected. The temporary tag and the secret gist were both deleted afterwards.
4. The **editorial** stage then reviewed the package and returned five comments with
   `blocking_problems_identified: true`. The registry refuses to register a review that identifies blocking
   problems and offers no appeal, so the submission was not registered.

5. The second package — seventeen propositions about the audited construction itself, in four groups — was
   written to answer exactly that comment, and was submitted on 15 December 2026 (`POST /api/submit`,
   submission `jlqe28bfvio4`) at the commit
   `9488ea75bd112817be5f36e969bd4654bfa392b2` of `pageman/isp-audit-construction`. Its own preflight
   (Palomar's reusable workflow, `mode: full`) passed first, after the metadata was corrected to declare an
   original result; the registry's own verification run **49435376773** then completed with conclusion
   `success`. Its editorial review arrived on 15 December 2026 at 04:59:19Z and **rejected the package on
   research-interest grounds**, naming four specific things a stronger package would have to derive rather
   than assume. The registry does not register a review that identifies blocking problems, and we have not
   registered it, so the second package is cited by its repository and its run, not by a permalink.

**There is no permalink, no badge and no registry entry for either package, and the paper does not cite one.**
What it cites instead is the registry's own public verification run, plus a paragraph in §6 that reports the
review's substance — including the one comment that found an error in our own metadata, which was corrected in
a commit *after* the submitted one, so the verified artefact is untouched.

If the package is strengthened and resubmitted, a later version of the deposit can carry the permalink. That is
the author's decision and it is not required for this deposit: the venue says contributors *may* link to
formalizations, so a missing record does not block anything.

## Step 4 — The prove2.me entries (eleven cards published; the mission awaits one click)

*Full specification — the missions, the contents, the namespacing and the publication mechanics — is in
`LINK_SLOTS_SPEC.md` §"Slot 3".*

**DONE (2026-12-14).** Eleven propositions were published on the platform and proved there: the nonnegativity of
the two coefficient sums, the norm bound for a power of a contraction, the norm bound for polynomial evaluation,
the Lipschitz bound, the two telescoping inequalities, and the three packaged forms. Each carries the platform's
status **`Proved`**, verified against the platform's own environment (Lean 4.33.1, Mathlib `0df444a…`), and
all eleven were checked against our local files — statements, preambles and proofs identical.

The public links are the theorem pages, one per card, e.g.
`https://prove2.me/theorems/7a694edc-3d02-5b46-9a84-721f774d250b` — the platform addresses a card by its own
identifier, and a URL built from the declaration's name does not resolve; the full list of eleven is in
`LINK_SLOTS_SPEC.md` §"Slot 3" and in the paper's Table 5.

**One click remains, and it is yours.** The mission that will group the cards is a proposal,
`56edf2ef-aeaf-4b73-b0fb-d36c300d9285` ("ISP_Audit_Section2", type `ResearchPaper`), and it is still a **Draft**
with all thirteen items unconfirmed. The platform does not let an agent confirm or submit a proposal: a human has
to open https://prove2.me/my-missions, confirm the items and press **Submit Proposal**. Until that happens there is
no mission page, and `https://prove2.me/missions/ISP_Audit_Section2` must not be cited — it returns HTTP 200
like every URL on that client-rendered site, including slugs that cannot exist.

## Step 5 — Fill the link slots

Two files carry them, and they must agree:

* `DEPOSIT_FRONT_MATTER.md` — the Author-comments block that is pasted into the venue's form;
* `DEPOSIT_FORM.md` — the same block in the deposit record.

**All four slots are now filled with something that exists** (2026-12-14):

| slot | value | where it was checked |
|---|---|---|
<!-- CITABLE-BLOCK link_checklist_slot_row BEGIN -->
| `<ZENODO-DOI>` | `https://doi.org/10.5281/zenodo.25245650` (`v1.0.10`, the latest published version; the concept record is `https://doi.org/10.5281/zenodo.25176952`; this tree is `v1.0.11`) | the record's own API |
<!-- CITABLE-BLOCK link_checklist_slot_row END -->



| `<GITHUB owner/repository>` | `https://github.com/pageman/formalization-audit-isp` | the repository is public |
| `<PALOMAR-PERMALINK>` | **none exists.** The slot carries the package at the submitted commit `96aacc76…` and the registry's own verification run `49241657554`, and one line saying that no entry was registered | the run's API reports `conclusion: success`; the registry refused the registration |
| `<PROVE2ME-URL>` | the eleven theorem pages, e.g. `https://prove2.me/theorems/7a694edc-3d02-5b46-9a84-721f774d250b` | the platform's API reports each as `Proved`, and each page renders `PROVED` in a headless browser; page status is worthless there, and so is a URL built from the declaration's name |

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
| AI-disclosure labels | the front matter sets *Primarily AI-generated text* plus *Human understanding: some parts*; keep them |
| acceptance is not a judgment of correctness | nothing in the deposit depends on the venue judging the mathematics |

Then paste the Author-comments block (step 5) into the venue's form and submit.

---

## Step 7 — The GitHub issue on `anthropics/formal-math`

Approved by you on 2026-12-13 and revised to carry the comparative point. The final text is in
`/workspace/HEXAGON/ISSUE_D3_1_draft.md`, together with the exact `gh` and `curl` commands.

**DONE (2026-12-13).** Posted as **[anthropics/formal-math issue #80](https://github.com/anthropics/formal-math/issues/80)**
(author `pageman`, opened 13 December 2026 17:59 UTC). The posted body is byte-identical to
`ISSUE_D3_1_body_posted.md` — 5728 bytes, sha256 `0a02c48fd22b2cca3ae1b3d3cb34d85a9db2fe9dfad7d01ec57ee319b769cec0` —
and it was read back anonymously afterwards to confirm what is on the tracker.

**How.** The connector's App cannot write to the repository: its installation is scoped to repositories where the
account holder has admin rights, and `anthropics/formal-math` is Anthropic's, so the attempt returned
`403 Resource not accessible by integration`. The post was therefore made through the REST API with a classic
personal access token held in the secret store as `GITHUB_TOKEN` and referenced only as `${GITHUB_TOKEN}` inside a
single call: never printed, never written to a file, never in the mirror or the bundle.

**Token hygiene — worth acting on.** The token that was supplied carries far more than the `public_repo` scope
we asked for: the `x-oauth-scopes` header lists `repo`, `delete_repo`, `admin:org`, `admin:enterprise`,
`workflow` and more. It was also pasted into a chat, so it is now in that transcript. **Revoke it on GitHub
after the post**, and if the second (`ISP-LP`) issue is wanted, mint a fresh token with `public_repo` only and
a short expiry.

*Why a classic token and not a fine-grained one* (GitHub's own words, checked 2026-12-14): *"Only personal
access tokens (classic) have write access for public repositories that are not owned by you or an organization
that you are not a member of."* `anthropics/formal-math` is exactly such a repository, so a fine-grained token
cannot file there — it would fail the way the App did. The REST docs note that *"any user with pull access to a
repository can create an issue"*, so read access plus issue-write is the whole of it.

*Scope, minimally:* `public_repo` **only**. Leave `repo` (which would add every private repository),
`admin:org`, `write:org`, `delete_repo`, `gist` and `workflow` unchecked; set a short expiry and revoke after
the post. The token is used once, as `${GITHUB_TOKEN}` in a single REST call; it is never printed, never
written to a file, and never enters the mirror.

*The same token would cover the second, still-unapproved issue* on `DaidipyaMathur/ISP-LP`, if you decide to
open it.

*The zero-credential route:* open `https://github.com/anthropics/formal-math/issues/new` and paste
`ISSUE_D3_1_body_posted.md`. I can read the result back through the connector (reads work) and record the
issue number and URL in the packet. The final text is already composed and waiting in `ISSUE_D3_1_body_posted.md` — it cites
issue #75 as prior art, keeps the comparative `ISP-LP` point, and points at the mirror at the pinned commit
`f7e79f99c4ebd8bb3c9589c522440ce8e6b5d439`. Alternatively, paste that file into the issue box yourself; it needs no credential to read.

   **The body is public.** It was published to the mirror on 2026-12-13 (commit `621294dae4168a3c5006b51706eb1db9471d6468`,
   blob `55be21e75586fd5434e8bdb6d51b8e444aae7e45`), so it can be fetched without any credential:

   ```
   https://raw.githubusercontent.com/pageman/formalization-audit-isp/621294dae4168a3c5006b51706eb1db9471d6468/issue/ISSUE_D3_1_body_posted.md
   ```

   (Verified 2026-12-13: HTTP 200 unauthenticated, 5728 bytes, sha256
   `0a02c48fd22b2cca3ae1b3d3cb34d85a9db2fe9dfad7d01ec57ee319b769cec0`, byte-identical to the local file. The same
   path on `main` resolves to the same bytes.) The body is *not* part of the venue deposit, because it contains
   Lean quotations and the deposit carries no code listings.

**The last decision, resolved (2026-12-13):** the issue names `ISP-LP` and arXiv:2612.12033 and notes that
we have not reported the same point to those authors. The contributor approved the comparative point, so that
section is in the posted text of issue #80. The `ISP-LP` issue itself is still unapproved and unposted.

There is also a follow-up you may or may not want: the identical observation applies to
`DaidipyaMathur/ISP-LP` itself (`Minimal/Lemma2.lean`:42, `Minimal/Lemma2Reach.lean`:22,
`Minimal/Lemma1.lean`:298). We have not opened that issue. It would be a second public post and is not
covered by the approval you gave for the Anthropic one, so it waits for you.

---

## Step 8 — Palomar registry (2026-12-14) — SUBMITTED, VERIFIED, REVIEWED, NOT REGISTERED

| item | where | state |
|---|---|---|
| the repository | https://github.com/pageman/isp-audit-palomar | DONE (public) |
| the Challenge/Solution pair | `IspAudit/Challenge.lean`, `IspAudit/Solution.lean` | DONE (ten propositions, Mathlib only) |
| the Comparator configuration | `comparator.json` | DONE |
| the metadata | `formalization.yaml` | DONE (v0.4); the newness claim was corrected after the review |
| the local check | `check_package.py --self-test` | DONE (12 negative controls fire) |
| the preflight workflow | `.github/workflows/palomar-preflight.yml` | DONE (pushed with a classic PAT) |
| the mechanical preflight | Palomar's reusable workflow at `e54accd4d2753bddebc7a485cad6df5` | DONE — `status: pass`, no errors, no warnings |
| the intake | five steps, six calls | DONE — submission `k7mx6ujf6tr7`; the temporary tag and the secret gist are both deleted |
| the editorial review | private to the access token | DONE — **rejected**, five comments, `blocking_problems_identified: true` || the second package's editorial review | private to the access token | DONE — **rejected** on research-interest grounds, four comments, 2026-12-15T04:59:19Z; not registrable |
| the registration | `POST /register` | **REFUSED** — the registry does not register a review that identifies blocking problems |

What is public is the verification run
<https://github.com/PalomarRegistry/PalomarSubmission/actions/runs/49241657554> and the package repository. There is
no registry entry, no permalink and no badge, and the deposit must not claim one. The review's substance is
reported in §6 of the paper, including the comment that found an error in our own metadata.
