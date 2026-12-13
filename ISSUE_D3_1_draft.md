# GitHub issue for `anthropics/formal-math` — approved for posting

*Target repository:* `anthropics/formal-math`, directory `isp-hilbert-spaces`
*Pin the report refers to:* commit `6bb031d7ecd6f25331359cd20e5d4333f389da9b`
*Status:* **approved by the contributor on 2026-12-13** — *revise to add the comparative point, then post*.
The body is final and lives in **`ISSUE_D3_1_body.md`** (kept separate so that the fenced Lean snippets
inside it survive verbatim) and, with the #75 cross-reference and the checkable-record paragraph added, in
**`ISSUE_D3_1_body_posted.md`**.

**Posted on 2026-12-13:** [anthropics/formal-math issue #80](https://github.com/anthropics/formal-math/issues/80),
author `pageman`. The posted body is byte-identical to `ISSUE_D3_1_body_posted.md` (5728 bytes, sha256
`0a02c48fd22b2cca3ae1b3d3cb34d85a9db2fe9dfad7d01ec57ee319b769cec0`), and it is public in the audit mirror at
https://raw.githubusercontent.com/pageman/formalization-audit-isp/621294dae4168a3c5006b51706eb1db9471d6468/issue/ISSUE_D3_1_body_posted.md
*Cross-reference:* issue #75 on that repository posts a line-by-line audit concluding the argument is
*airtight. This issue does not dispute the mathematics; it concerns what one formalized statement exposes.

---

## Title

> The formalized Step Lemma's statement does not expose the bound its own Reach lemma requires (one line)

---

## What the body says (for your review)

* The Lean statement `IspMinimal.lemma2` concludes `2 ≤ d`; the Lean Reach lemma `IspMinimal.qual_reach`
  demands `(hd : 2 * q ≤ d)` explicitly; the bound arrives inside the proof from `exists_multipliers`.
  The **paper is unaffected** — Lemma 3.2's existential statement is adequate and its proof legitimately
  takes a stronger `D`. The defect is in the *formalized interface*.
* **The comparative point (new):** the same shape appears five days later in Mathur–Gupta's `ISP-LP`
  (arXiv:2612.12033), which is built on this artifact and says so in its own Remark 9.4 — `lemma2`
  concludes `2 ≤ d` (`Minimal/Lemma2.lean`:42), `qual_reach` requires `(hd : 2 * q ≤ d)`
  (`Minimal/Lemma2Reach.lean`:22), and `exists_multipliers` (`Minimal/Lemma1.lean`:298) supplies it. The
  body notes that we have not reported this to those authors, and claims no priority over either artifact.
* A one-line change that closes it, and a machine-checked equivalence certificate (`Card_D3_1.lean`).

---

## Posting it

```sh
# with gh
gh issue create --repo anthropics/formal-math \
  --title "The formalized Step Lemma's statement does not expose the bound its own Reach lemma requires (one line)" \
  --body-file /workspace/HEXAGON/ISSUE_D3_1_body.md
```

or, with a token:

```sh
export GITHUB_TOKEN=…            # a token with public_repo scope
TITLE="The formalized Step Lemma's statement does not expose the bound its own Reach lemma requires (one line)"
jq -n --arg t "$TITLE" --rawfile b /workspace/HEXAGON/ISSUE_D3_1_body.md '{title:$t, body:$b}' > /tmp/issue.json
curl -sS -X POST https://api.github.com/repos/anthropics/formal-math/issues \
  -H "Authorization: Bearer $GITHUB_TOKEN" -H 'Accept: application/vnd.github+json' \
  --data-binary @/tmp/issue.json
```

**If you would rather I post it**, store a token with `public_repo` scope in the secret store under the
name `GITHUB_TOKEN` and I will run the `curl` above and report the issue URL.

**One thing to decide before you post:** the comparative table names `ISP-LP` and arXiv:2612.12033 and notes
that we have not reported it to those authors. If you would rather the issue stay strictly about this
artifact, say so and I will cut that section before posting.

**A second post is not covered by the approval above:** the identical observation applies to
`DaidipyaMathur/ISP-LP` itself, and we have not opened that issue. It waits for you.