Thank you for the artefact, and for the deviations file — it made this audit much easier.

We have read issue #75 (4 December), which audits these sections line by line and reports a set of renewals.
Nothing here disputes that: #75 is about the mathematics of the construction, and so is nothing below. What
follows is narrower — it is about what one *formalized statement* exposes to a consumer of it. We make no
claim about the theorem, and we would be glad to be corrected if we have misread the statements.

This is a statement-level observation about Lemma 3.2. It is **not** a claim about the theorem, and it is
**not** a criticism of the proof: the Lean proof is sound.

### The observation

The Lean statement `IspMinimal.lemma2` (`Minimal/Lemma2.lean:45`) concludes

```
    ∃ d : ℕ, 2 ≤ d ∧ ∃ (S : Pw d K →L[ℂ] Pw d K) (μ : ℝ), 0 < μ ∧ IsBlock S (q * (d + 1)) ∧ …
```

while the Lean Reach lemma `IspMinimal.qual_reach` (`Minimal/Lemma2Reach.lean:42`) takes the bound

```
    (hd : 2 * q ≤ d)
```

as an **explicit hypothesis**:

```
theorem qual_reach (T : K →L[ℂ] K) (q : ℕ) (hT0 : T ^ q = 0) (hq : 1 ≤ q) (hd : 2 * q ≤ d) …
```

So the formalized statement of the Step Lemma does not carry the bound that the formalized Reach lemma
consumes. The bound is of course available — `IspMinimal.exists_multipliers` (`Minimal/Lemma1.lean:297`)
delivers exactly `2 * q ≤ d` — and the proof of `lemma2` uses it, which is why the development is sound.
The point is only about the theorem's *interface*: a consumer of `lemma2` cannot obtain `2 * q ≤ d` from it
and must re-derive it.

### The paper is not affected

For clarity: the paper's own statement is adequate. Lemma 3.2 (paper.tex:61) announces *"There are
$D \ge 3$"*, and the proof (paper.tex:79) legitimately chooses a stronger `D`:

> … which contains $\operatorname{ran}S^{d^2+1} \supseteq \operatorname{ran}S^{Q-d^2}$ because $Q - d^2 \ge d^2 + d$.

with `Q = d·D`, i.e. `D ≥ 2d+1`, which Lemma 3.1 supplies. In the paper's indexing the same inequality is

```
      q·(d+1) − q² ≥ q² + q      ⟺      2q ≤ d
```

and the Multipliers Lemma (paper.tex:52) does state `D ≥ 2d+1`. So the paper's existential statement is
fine; it is the Lean statement, which mirrors the paper's *weaker* `D ≥ 3`, that under-specifies.

### The same shape appears in a later, independent formalization

We mention this because it suggests a pattern of machine-written developments rather than a one-off slip.
Mathur and Gupta's generalization to all reflexive $L^p$ (arXiv:2612.12033, 7 December 2026; development at
`github.com/DaidipyaMathur/ISP-LP`) is built on this artifact — it says so in its own Remark 9.4 — and its
Lean statements reproduce the same shape:

| | this artifact | `ISP-LP` (arXiv:2612.12033) |
|---|---|---|
| the Step-Lemma statement | `lemma2` concludes `2 ≤ d` (`Minimal/Lemma2.lean:45`) | `lemma2` concludes `2 ≤ d` (`Minimal/Lemma2.lean:42`) |
| where `2 * q ≤ d` comes from | `exists_multipliers` (`Minimal/Lemma1.lean:297`) | `exists_multipliers` (`Minimal/Lemma1.lean:298`) |
| who demands it | `qual_reach` requires `(hd : 2 * q ≤ d)` (`Minimal/Lemma2Reach.lean:42`) | `qual_reach` requires `(hd : 2 * q ≤ d)` (`Minimal/Lemma2Reach.lean:22`) |

The same one-line change closes both. We have not reported this to the `ISP-LP` authors; we mention it here
only because it bears on how the defect should be understood. We make no priority claim over either
artifact.

### A one-line change, if you want it

Expose the bound in the conclusion of `lemma2`, for example

```
    ∃ d : ℕ, 2 ≤ d ∧ 2 * q ≤ d ∧ ∃ (S : Pw d K →L[ℂ] Pw d K) (μ : ℝ), …
```

or equivalently `2 * q + 1 ≤ d + 1`; the proof already has `2 * q ≤ d` in hand from `exists_multipliers`.
After that, `lemma2` would license the same argument the paper gives, for any consumer of the theorem.

As it stands, §3(b) is verified *inside the artifact's proof* but not *by the artifact's statement*.

### Verification, and where to check it

The equivalence `q·(d+1) − q² ≥ q² + q ⟺ 2q ≤ d`, and a concrete case that satisfies the stated bound but
violates the needed one (`q = 3, d = 2`), are machine-checked in a small Lean file compiled under the pinned
toolchain (Lean 4.34.1, Mathlib at `d13f23b7`) with exactly the three standard axioms (`propext`,
`Classical.choice`, `Quot.sound`) and no `sorry`.

Everything we used is public, at a pinned commit, so the check can be repeated rather than taken on trust:

- the audit bundle: **https://github.com/pageman/formalization-audit-isp** at commit
  `f7e79f99c4ebd8bb3c9589c522440ce8e6b5d439`;
- the Lean file that machine-checks the equivalence quoted above: `cards/Card_D3_1.lean` there;
- the checker that verifies every anchor and every quotation in our tables — with six negative controls that
  must fire, and a sweep that checks no row is redundant: `cards/concordance_cards_check.py`. It needs no
  proof assistant, only Python 3.

We are glad to open a pull request adding the check to this repository, if that is preferred to a link.

### Scope, and disclosure

This is a statement/interface observation only. We make **no** claim about the truth of the theorem, and we
have not reviewed the mathematics of the construction beyond this point.

The check was carried out by an AI system working under human supervision and reviewed by a human; the
bundle linked above contains the checkers, the manifests, the ledgers and the logs, so every claim above that
does not need a proof assistant can be re-run by a reader. The audited artefact is the work of its authors, and
the priority of its results is theirs.
