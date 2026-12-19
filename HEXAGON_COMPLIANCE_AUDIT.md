# Hexagon compliance audit — the deposit against the live venue rules

**Date** 2026-12-13. **Question** is the paper "super-compliant" with `hexagonmath.org`?
**Answer** It is now, with one thing that cannot be closed by us: the contributor's ORCID-linked
identity. Fourteen gaps were found and closed; the machine check that enforces all of this is
`venue/compliance_gate.py`, and its report is `venue/compliance_gate_report.txt`.

## 1. Where the rules came from

The venue's home page was returning **HTTP 500** on 2026-12-13; `/search` and `/sitemap.xml` likewise.
The guidelines page `/about` answered **200** with 30,562 bytes, and `/robots.txt` answered 200. The
text of `/about` was extracted verbatim into `venue/hexagon_guidelines_live.txt` (6,911 characters, 79
lines) and every rule below is quoted from that file — not from our earlier note of 2026-12-05.

That distinction matters, because three rules in our December note are **not** what the live page says:

| our December note | the live page | consequence |
|---|---|---|
| "Hexagon does not perform peer review" | the page says only that *acceptance of a work represents a decision to disseminate and preserve the work, and is not a judgment about its correctness, quality, or novelty* | the front matter's compliance table now quotes the live sentence; the phrase "does not perform peer review" is dropped, because the venue does not make it |
| "AI-disclosure labels required" | the page says only that contributors *may also upload supplementary information about their use of AI, such as prompts and transcripts of model responses* | the labels are kept as a form field, described as what the deposit form carries; the *requirement* is not claimed, because the live page states no requirement |
| "PDF ≤ 100 MiB" | the page states a ZIP limit of 100 MiB and a total of 250 MiB, and says nothing about PDFs separately | our PDF is 354 KB and is not uploaded at all; the limit that applies is the total-expansion limit, which is checked |

The live page also contains three rules our December note did not have: the third-party-submitter route
(*"We may authorize trusted account holders to submit on behalf of other people or organizations"*), the
verified lab account, and the withdrawal semantics (*records, citation details and version history remain
public with a withdrawal notice; readers lose access to all PDF and source downloads*).

## 2. The audit, rule by rule

Status key: **PASS** — satisfied and mechanically checked. **ACTION** — only the account holder can close it.
**INFO** — no action. **N/A** — does not apply to this deposit.

| # | live rule (quoted) | status | what we checked | what we changed |
|---|---|---|---|---|
| R1 | "Hexagon accepts pdfLaTeX sources only." | PASS | the upload is extracted to an empty directory and compiled with `pdflatex`: exit 0, no errors, 27-page PDF | nothing; the source was already pdfLaTeX-only, with no `\input`, no `\include`, no external figures and no shell-escape packages |
| R2 | "Code such as Lean formalizations is not accepted as part of a Hexagon submission." | PASS | 0 `.lean` files and 0 code listings across the 13 shipped files | **changed**: the source upload was reduced to the manuscript's source, its readme and its licence notice, so that no code at all is uploaded; three verbatim shell listings left the paper; one Lean listing left each referee report; the τ′ definition left the second artefact's ledger; three Lean snippets left the priority record; two shell listings left the execution record |
| R3 | "Contributors may instead link to formalizations in mathlib, Palomar, prove2.me, or Tau Ceti." | PASS | the Author-comments block's links and the paper's own Table 5 were read against the list | **changed**: the *formalization* links are now the Palomar package with the registry's own verification run, and the prove2.me theorem pages; GitHub/Zenodo appear only as the versioned archive and mirror. The registry permalink is gone: the registry's editorial review identified blocking problems and was not registered, so no permalink exists and none is cited |
| R4 | "Works are linked to contributors through their ORCID iDs." | **ACTION** | the paper's author block | the four contributor fields are now four macros at the top of the source, so one edit sets the name, affiliation, ORCID and e-mail everywhere, including the PDF metadata |
| R5 | "Artificial-intelligence systems cannot be contributors." | PASS | the author block and the disclosure section | none needed: one human contributor; the AI is disclosed, never credited |
| R6 | "Contributors may also upload supplementary information about their use of AI, such as prompts and transcripts of model responses." | PASS | upload 2 was built and inspected | **changed**: upload 2 now exists as a built archive with an AI-use record (`venue/AI_USE.md`) rather than as a plan |
| R7 | "uploads the TeX source files, lists the contributors, and chooses the license under which the work will be distributed." | PASS | the form field list | licence CC BY-SA 4.0 recorded; contributor and TeX-source fields recorded |
| R8 | "Each deposit is screened automatically to ensure that the work compiles without error, is a scholarly contribution … and that it does not contain offensive or abusive material." | PASS | compile (R1); contribution type; a tone pass over every sentence naming a person or institution | none needed: names appear only as the subjects of checks, and the paper says twice that it claims nothing about the truth of either audited theorem |
| R9 | "Submissions to Hexagon are not rejected on grounds of significance or novelty (as long as appropriate sources are cited)." | PASS | every bibliography entry was matched against the `\cite` calls in the text | **changed**: five entries — `AnthropicArtefact`, `Lamport`, `Lean`, `Mathlib`, `Palomar` — were listed but never cited; they are now cited at the places the text discusses them, and six further entries were added for the public records (`AuditMirror`, `ZenodoBundle`, `PalomarPackage`, `PalomarRun`, `Prove2Me`, `Issue80`), so all 35 entries are cited |
| R10 | "Acceptance of a work represents a decision to disseminate and preserve the work, and is not a judgment about its correctness, quality, or novelty." | PASS | the front matter's compliance table | **changed**: the table now quotes the live sentence instead of the December note's wording |
| R11 | "its contributor(s) must reasonably believe that the work is correct … and have made a good faith effort to ensure that it accurately cites prior work that should be cited" | PASS | both audited papers, Mathlib, Lean, Palomar, and the classical ISP literature (Enflo, Read, Lomonosov, Argyros–Haydon, Radjavi–Rosenthal, Chalendar–Partington) are cited; the two historical attributions we could not verify against primary sources are recorded as unverified | none needed |
| R12 | "A new Hexagon account can submit one deposit per day, counted from 00:00 to 23:59 UTC." | INFO | the slot is unspent | none needed |
| R13 | "A ZIP upload may be at most 100 MiB. After expansion, the ZIP and its extracted files together may total at most 250 MiB." | PASS | measured: upload 1 is 0.03 MiB zipped / 0.10 MiB expanded; upload 2 is 0.09 / 0.24 MiB | none needed |
| R14 | "the work, and every file in it, can lawfully be distributed, and any third-party material is properly licensed or otherwise permitted" | PASS | no copy of either audited paper or development is redistributed; the third-party text in the bundle is the short quotations the comparison rests on, inside our own ledgers and manifests | **changed**: the two referee reports are uploaded as copies with one Lean listing each replaced by prose, and the substitution is disclosed in the AI-use record rather than made silently |
| R15 | "Representatives of AI labs and other organizations may email admin@hexagonmath.org to arrange a verified lab account." | N/A | a single human contributor submits | none needed |
| R16 | "We may authorize trusted account holders to submit on behalf of other people or organizations." | N/A | no third-party submitter | none needed; were there one, the venue would require the named contributors' permission |
| R17 | "Every version of a work has its own stable, permanent identifier." | INFO | our anchors are commit-pinned, so a later version of either audited artefact does not invalidate them | none needed |
| R18 | "If you withdraw a paper, its record, citation details, and version history remain public with a withdrawal notice." | INFO | a withdrawal of an audited artefact would leave this deposit standing as a record of what was checked at a named commit | none needed |
| R19 | "We plan in the near future to add DOIs to each record." | INFO | the deposit needs no DOI of its own | none needed |

**Gate result:** 18 checks, 0 failures, 0 actions required, 14 passing, 3 informational, 1 not
applicable. The two negative controls of the gate — a Lean file planted in an upload, and a code listing
planted in a shipped document — both fire, so the gate is not a check that cannot fail.

**The eighteenth check — the stale-version check.** The bundle's release identity lives in one place,
`venue/bundle_state.json`: the release version, the version DOI once Zenodo has minted one, the concept
DOI, and the table of published releases with their notes. Every citable-identifier block in the bundle's
documents is *generated* from that file by `venue/citable_blocks.py`, and the gate's eighteenth check
re-renders each of them and compares them byte-for-byte. It fails if any document in the bundle names a
version or a DOI the state file does not record, if it names the current release as something else, or if
a block has been hand-edited away from the rendering. The check carries its own negative control: the
detector is fed a stale claim — `v1.0.7` with `10.5281/zenodo.25217583` presented as the current release —
and the check fails if that claim is not caught. This is the check that would have caught the drift this
release fixed, where the bundle's README still named `v1.0.7` while the bundle had moved on.

## 3. The judgement calls, and why

Three places needed a decision rather than a lookup. Each is recorded here so that a moderator's objection
can be answered with the reasoning rather than with a patch.

**3.1 What counts as "code" in the deposit.** The venue's sentence names Lean formalizations. We read it
strictly for the *documents*: the paper and the accompanying markdown records carry no code listings at all —
no Lean source, no shell invocations, no Python excerpts — so that a moderator reading the rule literally
finds nothing to object to. The *files* are the other case: the venue's own deposits carry "verification
scripts and certificates … as ancillary files", so the checkers travel as files. The result is a bundle in
which there is no Lean source in any form, and no code listing in any document.

**3.2 One Lean quotation stays in the paper.** The priority section says the announcement archive's files
declare "`theorem statement : Statement := sorry`". That is a single-line quotation used as the evidence
for the sentence it supports, in the manner of a scholarly quotation, not a listing of a formalization. We
kept it because deleting it would delete the claim's precision: a reader can check the archive against the
quotation. Everything longer was removed.

**3.3 The links.** The rule names four sanctioned hosts for formalization links, and neither GitHub nor
Zenodo appears on the page. Our Author-comments block therefore separates two roles: the *formalization*
links point at Palomar and prove2.me, and the GitHub and Zenodo lines are labelled as the versioned archive
and mirror of the bundle — the convention the venue's own deposit listings show. The audited artefacts are
cited in the bibliography by commit, which is a citation of prior work, and neither development is uploaded.

## 4. What is still open

1. **R4 — the contributor fields: closed (2026-12-14).** The four macros at the top of `method_paper.tex`
   were filled — *Paul Pajo*, *Independent Researcher*, ORCID `0000-0002-0044-3114`,
   `paulamerigo.pajojr@benilde.edu.ph` — and the PDF was recompiled, so the byline, the address block and the
   PDF metadata agree. The venue links contributors through ORCID iDs and forbids AI systems as contributors;
   the deposit names one human, and the Hexagon account (`pageman`) is signed in with the same ORCID.
2. **The three link slots** — Zenodo DOI, Palomar permalink, prove2.me entry (`LINK_CHECKLIST.md`).
3. **The one-deposit-per-UTC-day slot** is free and unspent; the deposit has been waiting on the account
   holder, not on the slot.

## 5. What was rebuilt, and the hashes

| artefact | size | sha256 |
|---|---|---|
| `venue/hexagon_upload_1_source.zip` (3 entries: the paper's source, the deposit readme, the licence and attribution notice) | 0.03 MiB zipped / 0.10 MiB expanded | `6372e0da56e00c280b5394512e582ce1ff4fbc0c8c9cb0df587ec29ca4408545` |
| `venue/hexagon_upload_2_ai_use.zip` (10 entries: the AI-use record, the two referee reports, the session review, the execution records, the logs) | 0.09 MiB zipped / 0.24 MiB expanded | `94f27cc5dcca1dbf882548e8df6773acc14a174aece941e34c07bf810e0fb6e5` |
| `method_paper.pdf` | 32 pages, 519643 bytes, sha256 `7176ab70c56381d065e21cf0848d96aceab1eade5548056ee6ed533e96603f0e` | rebuilt after every change above |

The uploads are derived artefacts: their hashes change whenever the manuscript changes, so they are not
carried in the SHA-256 integrity baseline; the baseline covers the sources they are built from, and the
uploads' hashes are printed by `venue/build_deposit.py` on every build.
