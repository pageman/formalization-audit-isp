# The submission

This upload is the source of the manuscript *Auditing AI-generated Lean 4 formalizations: a layered method,
applied to two claimed counterexamples to the invariant subspace problem*. It holds three files: the
manuscript's pdfLaTeX source, this note, and the licence and attribution notice.

## Why there is no code in this upload

The repository does not accept code such as Lean formalizations as part of a submission. This upload
therefore contains no Lean source, no scripts, and no copy of either audited development: it contains the
manuscript's source, which is what the repository asks a contributor to upload, and nothing else.

Everything the manuscript's claims rest on --- the checkers, the concordance manifests, the cards, the
kernel logs and the ledgers of falsification probes --- is published elsewhere, and the manuscript links
each item where it is used. The table below is the map; the manuscript's own section on reproducibility
gives the same map with, for each record, what it certifies and what it does not.

## How to build the manuscript

pdfLaTeX only, as the repository requires. From this directory:

    pdflatex -interaction=nonstopmode method_paper.tex

Run it twice, and a third time if the references are cited before they are defined. The manuscript has no
external file dependencies: its bibliography is typeset by the article class's own bibliography
environment, no package beyond the standard ones is required, and no font beyond the default is used.

## Where everything else is

| record | address | what it holds |
|---|---|---|
| the citable archive of this work | https://doi.org/10.5281/zenodo.25245650 (release v1.0.10, the latest published release as of 17 December 2026; concept DOI https://doi.org/10.5281/zenodo.25176952) | the frozen copy of the bundle: the checkers, the manifests, the cards, the ledgers, the logs, the manuscript's source and PDF, and the two upload archives as deposited |
| the public mirror | https://github.com/pageman/formalization-audit-isp | the mutable home of the same files |
| the eleven machine-checked cards | https://prove2.me/theorems/7a694edc-3d02-5b46-9a84-721f774d250b and ten sibling pages | the eleven block estimates of the manuscript's section 4, each carrying the status PROVED, reached by the identifier the service assigns to the card |
| the registry package | https://github.com/pageman/isp-audit-palomar | the audit's own ten propositions, stated in the library's own vocabulary, with their proofs |
| the second registry package | https://github.com/pageman/isp-audit-construction | seventeen propositions about the audited construction itself, in four groups, with their proofs; submitted to the registry on 15 December 2026 |
| the registry's run over the second package | https://github.com/PalomarRegistry/PalomarSubmission/actions/runs/49435376773 | the registry's own public run over that package: the Comparator, Lean's kernel, a second independent checker and an advisory kernel; the conclusion was success |
| the registry's verification run | https://github.com/PalomarRegistry/PalomarSubmission/actions/runs/49241657554 | the registry's own public run over that package: the Comparator, Lean's kernel, a second independent checker and an advisory kernel; the conclusion was success |
| the artefact's own tracker | https://github.com/anthropics/formal-math/issues/80 | our statement-level observation on the audited development, posted under our own names |

Two things the map deliberately does not contain. There is no registry entry for the package: the
registry's editorial review identified blocking problems, the registry does not register such a review,
and the submission was not registered; the run above is public, the entry does not exist. And there is
no mission page on the proof-checking service: the mission proposal is still a draft, unconfirmed, so the
manuscript cites the eleven card pages individually rather than a mission that does not yet exist.

## What this work does not claim

It claims nothing about the truth of either audited theorem, and no priority over either audited result:
that belongs to their authors. The manuscript's section on layers separates what the kernel certifies
from what the papers state, from the correspondence of the proof route, and from mathematical
correctness, and it keeps them apart throughout.
