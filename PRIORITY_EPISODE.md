# The priority episode of 7–12 December 2026, measured

*Recorded 2026-12-13. Why this file exists: the field's priority criterion is now visible in a live case, and
our own instrument produces a one-line verdict on every artefact in it. We record the sequence because it is
the clearest recent demonstration of what layer 1 of the method is for — and because our deposit's own
priority hygiene should be written against the criterion the community is actually applying.*

**We take no position on the priority of any result mentioned here.** The facts below are what the artefacts
and the release notes say, with the sources listed in §6.

---

## 1. The sequence

| when (UTC) | what | source |
|---|---|---|
| 20 Nov 2026 | Levent Alpöge (Anthropic) announces a proof of RH and of GRH for Dirichlet *L*-functions, with a Lean archive of about 17 million lines | Rubinstein's summary page; Wikipedia |
| 21–26 Nov 2026 | independent checks by A. Sutherland (MIT) and M. Rubinstein (Waterloo); a joint statement of the Lean FRO and the Mathlib Initiative: *"We have full confidence that Alpöge's proof of the Riemann Hypothesis is correct"* | as above |
| **7 Dec 2026, 23:21** | Alpöge announces a further set of results — abc over number fields, effective Roth, effective Mordell, Vojta, effective Zilber–Pink, a candidate notion of absolute shtuki, a new proof of the extended Riemann hypothesis with Artin and Dedekind, and corollaries — and publishes `alpo.ge/statements_only.tar.gz` | his announcement, linked from `openai/math/history.md` |
| **12 Dec 2026, 17:28** | OpenAI merges commit `2c4c41b` into `openai/math`: twelve new manuscripts (families 382, 383, 384), 748 manuscripts in the collection, about 4.5 million lines added, about 42 % of top-line results formalised. `history.md` carries an **N.B. naming Alpöge** | `openai/math` at `0a7d702ba75db81ba09de7600adeefcd637588c1` |
| 12–13 Dec 2026 | Sutherland (MIT) and Rubinstein (Waterloo) independently re-run the checks of the Lean proofs: build clean, three standard axioms only, Comparator accepted, and the independent checkers (nanoda, con-ron, con-leche, the Lean kernel, the paranoid kernel, lean4lean) all accept | MIT verification page; Rubinstein's page |
| as of 13 Dec 2026, 10:00 | no public response from Alpöge to the 12 December release was found in the sources consulted | — |

---

## 2. What we measured ourselves: the 7 December archive

We downloaded the archive the announcement points to and ran our own static scan on it. Nothing here is
second-hand: the numbers are ours, from the artefact.

```
URL                  https://alpo.ge/statements_only.tar.gz
files                      41  (.lean)
total lines             7,424
theorems/lemmas declared   41   (exactly one per file)
sorry occurrences          41   (exactly one per file)
files with no sorry         0
'admit'                     0
'native_decide'             0
'axiom' declarations        0
'opaque' declarations       0
imports                    40 × 'import Mathlib', 1 × a 'module'/'public import' header
```

**The shape is uniform.** Every file has the form

Each file declares one theorem whose proof is the `sorry` placeholder; the statement above it is
fully specified. In the shape the archive actually uses: a proposition definition `Statement`,
followed by a theorem declaration `statement : Statement` whose proof is `sorry`.

and that is the whole file's proof content. The statements themselves are precise and, in places, sharp: the
rational abc statement, for instance, is

The `abc` statement carries an explicit constant: the proposition `AbcInequality` quantifies over
`n : ℕ` and demands `NaturalInequalityAt (1 / (n + 1))` at the explicit tower height
`tower 3 (12 * n + 90)`.

with an explicit constant. So the archive is a **machine-checkable table of contents**: the claims are
precisely stated, the syntax is checkable, and not one proof is present.

---

## 3. The instrument's verdict on the three artefacts

Run unchanged, the layer-1 part of our method gives one line for each:

| artefact | statements | proofs | layer-1 verdict |
|---|---|---|---|
| Alpöge, 7 Dec 2026 | 41, precise | 41 `sorry`, no proof content | **stated, not derivable** — the checkers have nothing to check |
| Alpöge, 20 Nov 2026 | 5 theorems | full Lean proofs, certified | **derivable** — independently replayed |
| OpenAI, 12 Dec 2026 | statements + proofs | proofs present | **derivable** — independently replayed within hours |

That is the priority criterion the community is applying, expressed as a mechanical test: a result counts when
there is something to run.

---

## 4. What this settles, and what it does not

**It settles this.** An announcement carrying a precise statement and a placeholder proof carries no
evidential weight, and the mechanism by which it carries none is not rhetorical: it is that the artefact has no
derivation in it. Anyone with a Lean toolchain can confirm this in a minute; we did.

**It does not settle the priority of the overlapping results.** The claims are not the same claims:

* the November record proves RH and GRH **for Dirichlet *L*-functions**; the 12 December manuscript claims
  ERH **for Dedekind zeta functions of every number field** — a strictly broader statement;
* the two abc statements differ in their explicit constants, and the independent analysis of the 12 December
  batch reports OpenAI's constant as a far taller tower than Alpöge's, so OpenAI's bound does not establish
  Alpöge's statement and the two are not comparable without a comparison of the statements.

Deciding priority in either case requires reading the two statements against each other — which is the
statement-fidelity layer of our method, and the reason the layer exists separately from the kernel layer.

**It does not impugn the November record.** That archive is derivable, was certified by the Lean FRO and the
Mathlib Initiative, and has not been withdrawn.

**On the naming.** `openai/math/history.md` names Alpöge in the 12 December entry, and the stated reason is

> "We wanted to share our own approach, especially the remarkable connection it reveals between number theory
> and the Euclidean geometry of tensors."

The repository's `README.md` says, of the collection as a whole:

> "In our view, these manuscripts are best understood as a form of raw research data, rather than polished
> academic papers. We defer to the math community completely on matters of credit, precedence, and concurrent
> work."

and `CONTENTS.md` shows the convention in use elsewhere in the same collection, where it credits a third party
with priority for a concurrent result (Gaia Carenini, on the 3-SAT threshold). We record the naming as a fact
about the release; whether it is pointed or merely informative is a question of interpretation, and the
deference in the README is a commitment the community may hold the release to.

---

## 5. What it means for this deposit

1. **Our claim is unchanged.** We claim no priority over either audited artefact, and we say so in the
   manuscript's Priority subsection and in the deposit's author comments.
2. **Our own claims are meant to sit on the other side of that line.** Every claim in the manuscript ships with
   a checker that can fail, with six negative controls that must fire and a redundancy sweep, so a reader can
   reach our conclusions without trusting us. The bundle's integrity baseline is itself a checksum.
3. **The layer separation earns its keep.** The episode is a clean demonstration: one of the three artefacts
   is derivable, one is not, and the difference between them is decidable by a checker rather than by
   argument.
4. **Timing.** The episode argues for shipping our own checkable record promptly rather than late, and for
   posting the specific, checkable finding on the first artefact (the reach lemma's statement) to the
   artefact's own issue tracker, where it is checkable rather than merely assertable. **Done on 2026-12-13:**
   [anthropics/formal-math issue #80](https://github.com/anthropics/formal-math/issues/80).

---

## 6. Sources

* `openai/math` at commit `0a7d702ba75db81ba09de7600adeefcd637588c1` (2026-12-12 09:28:30 -0800) —
  `history.md` (12 December entry, with the N.B. naming Alpöge), `README.md` (the "raw research data" and
  precedence sentences), `CONTENTS.md` (the priority-credit convention). Read from a sparse checkout at that
  commit.
* `https://alpo.ge/statements_only.tar.gz` — the 7 December archive. Downloaded and scanned by us; the numbers
  in §2 are our measurements.
* Andrew Sutherland (MIT), verification pages for the Lean formalisations, including the 12 December batch.
* Michael Rubinstein (Waterloo), *Alpöge/Claude proof of the Generalized Riemann Hypothesis* and his
  independent check of the Lean archives; also his notes on the 7 December announcement.
* The joint statement of the Lean Focused Research Organization and the Mathlib Initiative (21 November 2026).
* The announcement of 7 December 2026 (X), linked from `openai/math/history.md`.
* Secondary coverage consulted only for orientation, never as the source of a number above: the startuphub
  article of 12 December, sysnote's analysis of 8 and 12 December, the AI and Mathematics Research Watch
  entries for 8 and 13 December, and the thinkfacility and findgoodai pieces of 8 December.
