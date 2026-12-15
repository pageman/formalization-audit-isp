# Use of artificial intelligence in this work

The repository allows contributors to upload supplementary information about their use of AI, "such as
prompts and transcripts of model responses". This file is that supplementary material, and it is
accompanied by the curated record listed below.

## How the work was produced

The analysis, the scripts, the checkers, the ledgers and the text of the paper were produced by AI systems
working under human supervision: **MiniMax (M3)**, the model that ran the session in which the work was done,
and **Google's Gemini (Neon)**. The human in the loop set the scope, decided what would count as
evidence, reviewed the claims before they entered the paper, checked the anchors against the artefacts,
and approved the deposit. The paper's own disclosure section states the labels: *Primarily AI-generated
text*; human understanding: some parts of the mathematics and the technical claims.

What the AI system did, in the order the work was done:

1. read both artefacts and both papers at their pinned commits and wrote the ledgers of falsification
   probes (`DISPROOF_TARGETS.md`, `DISPROOF_TARGETS_B.md`);
2. wrote the concordance checker, its manifests, its six negative controls and the redundancy sweep;
3. wrote the differential-testing harness and the claim scanner, and ran one code path over both
   artefacts;
4. elaborated the second artefact's modules one at a time and ran the axiom probe after the last module
   succeeded;
5. measured the December 2026 priority episode from primary sources and wrote the comparative audit.

What a human did: chose the four-layer separation and refused to collapse them; required every checker to
carry negative controls that must fire; required that a claim about the kernel be labelled separately from
a claim about the mathematics; reviewed the findings before they were written; and decided that the
deposit would make no claim about the truth of either audited theorem and no claim about the priority of
any result in the December episode.

## What is in this supplementary upload

| file | what it is |
|---|---|
| `referee/ISP_REFEREE_REPORT_2026-12-05.md` | the long-form referee assessment on artefact A, from which the paper's method and findings were taken |
| `referee/ISP_REFEREE_REPORT_2026.md` | the earlier version of the same assessment |
| `referee/ISP_SESSION_REVIEW.md` | the review of the auditing session: what was checked, what was left open, and the evidence labels used |
| `execution/METHOD_PAPER_execution.md` | the execution record for the paper: what was written, what was checked, and the results of each check |
| `execution/DISPROOF_TARGETS_execution.md` | the execution record for artefact A's ledger of falsification probes |
| `logs/axiom_audit_lp2.log` | the axiom probe of artefact B's eight audited theorems |
| `logs/alpoge_statements_scan.log` | our own scan of the 7 December 2026 announcement archive, measured by us rather than quoted |
| `logs/concordance_report.txt` | the concordance checker's report on the pilot manifest |
| `logs/concordance_cards_report.txt` | the concordance checker's report on the card manifest |

## Two substitutions made for this upload

The repository does not accept code such as Lean formalizations as part of a submission, so two
substitutions were made in the copies uploaded here, and only in these copies; the working originals are
unchanged.

1. The referee reports contained one Lean listing each: the two statements of the V1 objection, which
   the harness appends to `Minimal/Main.lean`. In the uploaded copies that listing is replaced by a prose
   description of what the two statements say. The report's text, its verdicts and its tables are
   otherwise unchanged.
2. No raw session transcript is uploaded. The transcripts exist, and they are the most complete record
   of the model's work, but they contain credentials for third-party services used during the session.
   Rather than publish a redacted transcript, the curated record above is offered; it contains every
   check, every log and every ledger that the paper's claims rest on, and the checkers that produce them
   travel with the bundle, which is published at the mirror and at the citable archive, where a reader
   can re-run them.
3. The source upload carries the manuscript's source and nothing else. The repository does not accept
   code such as Lean formalizations as part of a submission, so the checkers, the manifests and the
   cards are not uploaded with it: the source upload is the manuscript's pdfLaTeX source together with
   its readme and its licence notice, and the bundle is linked from the manuscript and from that
   readme.
