# The deposit's front matter — exactly what goes into the venue's form

**Scope in force.** The methodology paper (auditing AI-generated Lean) applied to two artefacts: Anthropic's
ℓ² formalization and Mathur–Gupta's L^p extension. This file supersedes the front matter in
`DEPOSIT_FORM.md` §1, which was written for the earlier *audit-of-one-artefact* shape.

**Rules quoted here are the live ones**, fetched from `https://hexagonmath.org/about` on 2026-12-13 and
kept verbatim in `venue/hexagon_guidelines_live.txt`. The site's home page was returning HTTP 500 that
day; the guidelines page answered 200. The rule-by-rule audit against that text is
`HEXAGON_COMPLIANCE_AUDIT.md`, and the machine check is `venue/compliance_gate.py`.

---

## Title (paste into the form)

**Auditing AI-generated Lean 4 formalizations: a layered method, applied to two claimed counterexamples to
the invariant subspace problem**

*Short alternative, if a shorter title is preferred:* **Auditing two AI-generated Lean 4 artefacts: one
instrument, two claimed counterexamples**.

## Abstract (366 words — paste into the form)

Machine-checked mathematics produced by language models is now public in quantity, each artefact claiming that
a kernel accepted a proof. That claim is not the statement's being right, and the difference is not visible
from the artefact alone. We describe a method for auditing a machine-checked formalization against the paper
it accompanies, and apply it to two artefacts: a Lean 4 formalization, published by Anthropic, of a claimed
counterexample to the invariant subspace problem on ℓ², and a second one, published by Mathur and Gupta,
generalizing that claim to every reflexive Lebesgue space L^p. The second is built on the first, so the
comparison is a comparison inside one lineage. The method separates four layers — formal derivability,
statement-to-paper fidelity, correspondence of the proof route, and mathematical correctness — and reports
only what a given layer can support. Each step is instrumented by a checker that can fail: the concordance
checker requires the cited line to *declare* the symbol and the paper reference to be a literal quotation
inside the claimed section, runs six negative controls that must fire, and sweeps the table for redundant
rows; a Lamport-style conversion turns a formalization into numbered steps, each doubly anchored to a
declaration in the code; and a disproof-target ledger states what a falsification probe would have to show
for every load-bearing step. The same checker and the same claim scanner were run unchanged over both
artefacts, with the controls firing on both. A second registry package, written after the first one’s editorial review, models the audited construction itself — the sign-string operators, the block-dimension bookkeeping and the limit sequence — and draws seventeen consequences from its hypotheses, in four groups. The method separates what the kernel certifies from what the
papers state, and finds in the second artefact a statement gap inherited from the first, a wording gap
shared by both, and a third gap that has migrated from the code into the paper. We claim nothing about the
truth of either audited theorem.

*This is the paper's abstract rendered as plain text (`method_paper.tex`, the `abstract` environment; the source writes the spaces as `$\ell^2$` and `$L^p$`).*

### Fallback abstract (243 words — use only if the form caps the field)

Machine-checked mathematics produced by language models is now public in quantity, each artefact claiming that
a kernel accepted a proof. We describe a method for auditing such a formalization against the paper it
accompanies, separating four layers — formal derivability, statement-to-paper fidelity, correspondence of the
proof route, and mathematical correctness — and reporting only what each layer can support. We apply the method
to two artefacts: Anthropic’s Lean 4 formalization of a claimed counterexample to the invariant subspace problem
on ℓ², and Mathur and Gupta’s extension of it to all reflexive Lebesgue spaces, which is built on the first.
The method instruments every step with a checker that can fail (negative controls that must fire, a redundancy
sweep), converts the formalizations into Lamport-style numbered steps doubly anchored to declarations in the
code, and keeps a ledger of falsification probes. The same checker and the same claim scanner were run over
both artefacts, with the controls firing on both. A second registry package models the audited construction
itself and draws seventeen consequences from its hypotheses, in four groups. The comparison finds a statement gap
inherited from the first artefact, a wording gap shared by both, and a third that has migrated from the code into
the paper. We claim nothing about the truth of either audited theorem.

## Subject classification

| field | value |
|---|---|
| primary | `cs.LO` — formal verification |
| secondary | `math.FA` (operator theory), `math.HO` (history and overview) |

## Keywords (eight)

`formalization audit` · `Lean 4` · `AI-generated mathematics` · `verification methodology` ·
`concordance checking` · `Lamport conversion` · `invariant subspace problem` · `operator theory`

## The remaining form fields

| field | value |
|---|---|
| contributors | **Paul Pajo** — sole author, *Independent Researcher*, ORCID `0000-0002-0044-3114`, `paulamerigo.pajojr@benilde.edu.ph`. One human contributor, ORCID-linked. The venue's rule: *artificial-intelligence systems cannot be contributors* |
| Hexagon account | `pageman`, signed in with ORCID `0000-0002-0044-3114` — the same iD the paper prints, since the venue reads the ORCID from the sign-in |
| licence | CC BY-SA 4.0 (chosen at deposit; Hexagon keeps copyright, and the deposit is distributed under it. our own material; the audited artefact and any fragment of it we vendor keep Apache-2.0 with their `NOTICE` intact) |
| TeX source | `method_paper.tex` — the ten-section method paper — compiled with pdfLaTeX to `method_paper.pdf` (32 pages, 0 errors, 0 undefined references, 0 overfull boxes). The clean-room check: the uploaded ZIP is extracted to an empty directory and compiled with `pdflatex`; exit status 0, no errors, PDF produced |
| disclosure labels | "Primarily AI-generated text" + "Human understanding: all parts". Note: the live guidelines page describes the AI-use *supplementary upload* ("such as prompts and transcripts of model responses") rather than a disclosure label; the labels are what the deposit form carries |
| supplementary (AI-use slot) | upload 2: the AI-use record, the two referee reports (one Lean listing each replaced by prose, because the repository does not accept code such as Lean formalizations as part of a submission), the session review, the execution records and the logs |

## Author comments (the link block)

```
Verification bundle, mirror and citable identifier: https://doi.org/10.5281/zenodo.25225409
  (concept DOI https://doi.org/10.5281/zenodo.25176952; the first version of this record is
  10.5281/zenodo.25176953). The manuscript PDF deposited with this work is byte-identical in
  version 10.5281/zenodo.25225409 and in version 10.5281/zenodo.25217583 (SHA-256
  ada74372d2385a1ada07167f64f40d0be274668d246dda4b6a9f56751a18c617), and the version DOI the
  manuscript itself prints is the one of the record that carries that PDF.
Public mirror (the bundle's mutable home: the checkers, the manifests, the ledgers, the logs, our own
  Lean, and the paper's source):
  https://github.com/pageman/formalization-audit-isp
Registry package (our own audit propositions, not the audited theorem), at the submitted commit
  96aacc76a6d683534762c29065c3b1885152d540:
  https://github.com/pageman/isp-audit-palomar
Registry verification run -- the registry's own public run over that package (Comparator, Lean's kernel,
  a second independent checker, an advisory kernel): conclusion success, no error, no warning:
  https://github.com/PalomarRegistry/PalomarSubmission/actions/runs/49241657554
  There is no registry entry for this package: the registry's editorial review identified blocking
  problems, the registry does not register such a review, and we did not register it. We cite the run,
  not a permalink.
Second registry package (seventeen propositions about the audited construction itself), submitted to the
  registry on 15 December 2026 at the commit 9488ea75bd112817be5f36e969bd4654bfa392b2:
  https://github.com/pageman/isp-audit-construction
Registry verification run over that package -- the registry's own public run: conclusion success, no error,
  no warning:
  https://github.com/PalomarRegistry/PalomarSubmission/actions/runs/49435376773
  Its editorial review arrived on 15 December 2026 at 04:59:19Z and rejected the package on
  research-interest grounds; the registry does not register a review that identifies blocking problems,
  and we did not register it, so it is not a registry entry either. We cite the run, not a permalink.
Proof-checking service entries (eleven block estimates, each proved by the service in its own
  environment; all eleven are listed in the paper's Table 5. A card page is addressed by the
  platform's identifier for it, not by the name of the declaration):
  https://prove2.me/theorems/7a694edc-3d02-5b46-9a84-721f774d250b

Manuscript-to-proof map: every converted step is anchored to a declaration name and a file:line in the
audited artefact at commit <40-char SHA>; the anchors are verified by the accompanying checker, which needs
no proof assistant. The checker requires the cited line to declare the symbol, requires each paper reference
to be a literal quotation lying inside the claimed section of the paper, runs six negative controls (each of
which must fire) and a subset sweep (every row load-bearing).

Priority. This deposit reports on a method and on two worked examples: a public formalization published by
Anthropic, and a second that extends it. It asserts nothing about the truth of either audited theorem; the
priority of those results belongs to their authors, whose own announcements are separate from this note.
Priority in this field attaches to the checkable record rather than to the announcement, and this deposit is
meant to sit on the checkable side of that line: every claim it makes ships with a checker that can fail, with
negative controls that must fire, so that a reader can reach its conclusions without trusting the authors.
```

*The four lines above are the four roles the venue's rules distinguish: the formalization links point at the
sanctioned hosts (Palomar, prove2.me); the GitHub and Zenodo lines are the versioned archive and mirror of
the bundle, which is the venue's own deposit convention. The repository does not accept code such as Lean
formalizations as part of a submission, so neither audited development is uploaded; both are public and
cited by commit.*

## What the reader gets, in one paragraph

A method for auditing a machine-checked formalization against its paper: four layers that must not be
collapsed; a concordance checker whose rows are literal quotations and exact declaration anchors, with six
negative controls and a redundancy sweep; a Lamport-style conversion that anchors every numbered step twice;
and ledgers of falsification probes for the load-bearing steps. Then two worked examples in one lineage —
Anthropic's Lean 4 formalization of a claimed counterexample to the invariant subspace problem on ℓ², and
Mathur and Gupta's extension of it to all reflexive L^p — in which the method separates three things that are
easy to confuse: the proofs are sound, the papers' wording is not always precise about scope, and the
operators described in the papers are not the operators the code builds. The second artefact is also where
the instrument's value shows most sharply: the same under-specified statement appears again five days later,
in a paper that advertises itself as extending the first.

## Compliance against the live venue rules

Every rule below is quoted from `venue/hexagon_guidelines_live.txt` (fetched 2026-12-13). The machine
check is `venue/compliance_gate.py`; its report is `venue/compliance_gate_report.txt`.

| live rule | status | how this deposit satisfies it |
|---|---|---|
| "Hexagon accepts pdfLaTeX sources only." | PASS | `method_paper.tex` compiles with pdfLaTeX from a clean extraction of the uploaded ZIP: exit 0, no errors, 27-page PDF |
| "Code such as Lean formalizations is not accepted as part of a Hexagon submission." | PASS | neither upload contains a Lean file, and no shipped document contains a code listing; the paper carries declaration names and `file:line` pointers only |
| "Contributors may instead link to formalizations in mathlib, Palomar, prove2.me, or Tau Ceti." | PASS | the formalization links in the Author comments point at Palomar and prove2.me; GitHub and Zenodo appear only as the versioned archive and mirror |
| "Works are linked to contributors through their ORCID iDs." | ACTION | the paper and the form both carry the ORCID field; the account holder must fill it before upload |
| "Artificial-intelligence systems cannot be contributors." | PASS | one human contributor; the AI is disclosed in the paper's disclosure section and in the supplementary upload, never credited |
| "Contributors may also upload supplementary information about their use of AI, such as prompts and transcripts of model responses." | PASS | upload 2 carries the AI-use record, the referee reports, the session review, the execution records and the logs |
| "uploads the TeX source files, lists the contributors, and chooses the license under which the work will be distributed." | PASS | TeX source uploaded; one contributor listed; licence CC BY-SA 4.0 |
| "Each deposit is screened automatically to ensure that the work compiles without error, is a scholarly contribution to the mathematical sciences or theoretical computer science, and that it does not contain offensive or abusive material." | PASS | compiles without error; a verification study of two public artefacts is a scholarly contribution; no abusive material — people and institutions are named only as the subjects of checks |
| "Submissions to Hexagon are not rejected on grounds of significance or novelty (as long as appropriate sources are cited)." | PASS | 29 bibliography entries, every one cited in the text: both audited artefacts, Mathlib, Lean, Palomar, the classical invariant-subspace literature, and the December 2026 episode |
| "Acceptance of a work represents a decision to disseminate and preserve the work, and is not a judgment about its correctness, quality, or novelty." | PASS | nothing in the deposit depends on the venue judging the mathematics; the paper states twice that it claims nothing about the truth of either audited theorem |
| "its contributor(s) must reasonably believe that the work is correct and of interest to the mathematical community, and have made a good faith effort to ensure that it accurately cites prior work that should be cited" | PASS | the classical literature (Enflo, Read, Lomonosov, Argyros–Haydon, Radjavi–Rosenthal, Chalendar–Partington) and the two artefacts' own papers are cited; the two historical attributions that could not be verified against primary sources are recorded as unverified in the referee report and in the paper's limitations |
| "A new Hexagon account can submit one deposit per day, counted from 00:00 to 23:59 UTC." | INFO | the day's slot is unspent |
| "A ZIP upload may be at most 100 MiB. After expansion, the ZIP and its extracted files together may total at most 250 MiB." | PASS | upload 1: 0.03 MiB zipped, 0.10 MiB expanded; upload 2: 0.09 MiB zipped, 0.24 MiB expanded |
| "the work, and every file in it, can lawfully be distributed, and any third-party material is properly licensed or otherwise permitted" | PASS | no copy of either audited paper or development is redistributed; the quotations inside the manifests and ledgers are the scholarly quotations the comparison rests on |
| "We may authorize trusted account holders to submit on behalf of other people or organizations." | N/A | a single human contributor submits, so no third-party authorisation is needed |

## Still open

1. **Timing — the constraint is gone.** The authors' announcement *is* the venue's own deposit `2612.00240v1`
   (2 December 2026, verified live on 2026-12-13); the README's 'link to appear' placeholder was simply never
   updated. The one-deposit-per-UTC-day slot can be spent whenever. What remains open is a *scope* decision, not a
   timing one — see `PRIOR_ART.md`.
2. **The manuscript body — written, and the contributor fields are filled.** `method_paper.tex` (32 pages, pdfLaTeX, 0 errors, 0 undefined references, 0 overfull boxes) implements §2–§7 of
   `DEPOSIT_METHODOLOGY_PLAN.md` and carries this front matter unchanged. The four contributor macros were filled
   on 2026-12-14 (*Paul Pajo*, Independent Researcher, ORCID `0000-0002-0044-3114`,
   `paulamerigo.pajojr@benilde.edu.ph`) and the PDF was recompiled: the byline on the title page, the address
   block on the last page and the PDF metadata now all carry the same name.
3. **The link slots** — the Zenodo DOI is filled (`10.5281/zenodo.25217583`, concept DOI `10.5281/zenodo.25176952`); the two registry
   permalinks and the prove2.me entry remain account-holder steps, and the two registry verification runs are
   cited instead.
4. **The uploads are built and checked** — `venue/hexagon_upload_1_source.zip` and
   `venue/hexagon_upload_2_ai_use.zip`, with the gate's report alongside them.
