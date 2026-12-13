# The audit bundle

This bundle accompanies the deposit *Auditing AI-generated Lean 4 formalizations: a layered method,
applied to two claimed counterexamples to the invariant subspace problem*.

It holds the paper's source and the instruments that produced the paper's claims: the concordance
manifests, the checkers, the card statements, the falsification-probe ledgers, the comparative audit
and the logs of the kernel-level runs. Every claim the paper makes that can be checked without a proof
assistant comes with a checker that can fail: each checker runs negative controls that must fire, and
the concordance checker also sweeps its own table for rows that would be redundant.

**No Lean source is included, and none is needed.** The repository does not accept code such as Lean
formalizations as part of a submission, so the two audited developments are not in this bundle. They are
public, and the paper cites each by commit. What is here is the instrument that reads them; the
developments are at the addresses below.

## The two audited artefacts

|  | artefact A | artefact B |
|---|---|---|
| repository | `anthropics/formal-math`, directory `isp-hilbert-spaces` | `DaidipyaMathur/ISP-LP` |
| commit | `6bb031d7ecd6f25331359cd20e5d4333f389da9b` | `8412216e82c9f065ce9e0a5c9c1fd1cf2d9f6d03` |
| paper source | `paper.tex`, in the directory above | the arXiv source of `arXiv:2612.12033` (`main__1_.tex`) |
| toolchain | Lean 4.34.1, Mathlib `d13f23b7` | Lean 4.34.1, Mathlib `d13f23b7` |

## Pointing the checkers at your own checkouts

Each checker reads its roots from the environment, so a reader can run the instrument against their own
checkouts rather than ours. The variables are:

- `HEXAGON_ARTEFACT_ROOT` — artefact A's development root
- `HEXAGON_PAPER` — artefact A's paper source
- `HEXAGON_ARTEFACT_B_ROOT` — artefact B's development root
- `HEXAGON_PAPER_B` — artefact B's paper source
- `HEXAGON_MATHLIB_ROOT` — a Mathlib tree (optional: a declaration index is bundled, so the checkers run
  without one)
- `HEXAGON_DECL_INDEX` — the declaration index to use instead of the bundled one (optional)
- `HEXAGON_MANIFEST` — the manifest the concordance checker reads (optional)
- `HEXAGON_TOOLCHAIN_DIR` — the pinned Lean checkout (optional; kernel-level checks only)

Each script's own docstring gives its invocation and its exit-status convention: the exit status is zero
if and only if every row passes and every negative control fires.

## What is here

| file | what it is |
|---|---|
| `method_paper.tex` | the paper's source, for pdfLaTeX |
| `concordance_manifest_v3.json` | the concordance table for artefact A: 74 rows, 63 step rows and 11 support rows |
| `concordance_manifest_lp.json` | the concordance table for artefact B: 13 rows |
| `cards/concordance_cards_check.py` | the concordance checker: exact anchors, non-vacuous paper references, six negative controls, a redundancy sweep |
| `cards/comparative_claims_scan.py` | one claim scanner, run over both artefacts by one code path, ending with a planted-file control that must fire |
| `cards/disproof_d6_scan.py` | the falsification-probe scanner |
| `cards/cards_anchor_check.py` | the card anchor checker: the cited text exists at the cited place |
| `cards/artefact_sorry_axiom_scan.py` | the `sorry`- and axiom-scan used by the comparative scanner |
| `cards/CARD_*.md` | the card statements: one per card, each anchored to a declaration and a line |
| `DISPROOF_TARGETS.md` | artefact A's ledger of falsification probes: what a probe would have to show |
| `DISPROOF_TARGETS_B.md` | artefact B's ledger: nine probes with their outcomes |
| `COMPARATIVE_AUDIT.md` | the comparative evidence behind the paper's comparison section |
| `PRIORITY_EPISODE.md` | the measured record of the December 2026 priority episode |
| `PRIOR_ART.md` | the prior-art survey the priority discussion rests on |
| `mathlib_decl_index.txt` | the declaration index the checkers use when no Mathlib tree is present |
| `_build_lamport_step.py`, `_build_lp_manifest.py` | the builders that regenerate the manifests from the step tables, so that manifest and document cannot drift apart |
| `_lp_serial_elab.sh`, `_stage_lp_deps.sh` | the serial elaboration of artefact B and the dependency staging it needs |

## What the checks report

Artefact A: 74 rows, 74 exact anchors, 0 weakly anchored, 0 failed, 74 verified paper references of which
13 are Lean-only rows, 0 vacuous, all six negative controls detected, 74 of 74 rows load-bearing; the
verdict is that concordance holds.

Artefact B: 13 rows, 13 exact anchors, 0 failed, 13 verified paper references, 0 vacuous, all six
negative controls detected, 13 of 13 rows load-bearing; the verdict is that concordance holds.

The claim scanner reports, for artefact A, 16 files scanned and an import closure of 13, one file with a
`sorry` outside the closure and none inside it, and no axiom or opaque declarations; for artefact B, 18
files scanned and an import closure of 14, one file with a `sorry` outside the closure and none inside it,
and no axiom or opaque declarations. The planted-file control is detected.

## Requirements

The checkers need Python 3 and nothing else. The kernel-level checks need the pinned Lean toolchain and
about 4.3 GB of resident memory per elaboration, so they must be run one file at a time; the scripts
here do that for you.
