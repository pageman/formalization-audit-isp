#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Audit the prove2.me payload against the platform's rules.

Ten rules, each of which must be able to fail:

  R1  every card module declares exactly one theorem and ends in 'by sorry';
  R2  the card is named IspAudit.Section2.<name>;
  R3  the card's statement and the solution's statement are the same text,
      and both agree with the manifest;
  R4  the solution declares exactly one theorem named 'solution', and it is at
      the root -- after the helper namespace has been closed;
  R5  the solution carries no 'sorry' in its code;
  R6  the solution imports no target module;
  R7  the helper namespace is opened and closed before the theorem 'solution';
  R8  the solution carries no block comment (the platform allows one; zero is
      strictly safer, and every note in the file is a line comment);
  R9  the solution's proof body is the artifact's proof body, transcribed --
      checked against the source file by an independent extraction, with only
      the helper references qualified;
  R10 every helper the manifest lists is declared in the solution, and no
      unqualified helper reference survives in the proof body.

Usage:
  check_payload.py <payload-root> [<source.lean>]
  check_payload.py --self-test <payload-root> [<source.lean>]
"""
import json
import os
import re
import shutil
import sys
import tempfile

ROOT = None
SRC = None
MANIFEST = None

THEOREM_RE = re.compile(
    r"^theorem\s+([A-Za-z_][A-Za-z0-9_'.]*)\s*(.*?)\s*:=", re.M | re.S)
BODY_RE = re.compile(r"^theorem solution\b.*?:=\s*by\s*\n", re.M | re.S)


def load(root, src):
    global ROOT, SRC, MANIFEST
    ROOT = root
    SRC = src
    with open(os.path.join(root, "payload_manifest.json"), encoding="utf-8") as handle:
        MANIFEST = json.load(handle)


def read(path):
    with open(path, encoding="utf-8") as handle:
        return handle.read()


def strip_comments(text):
    """Remove block and line comments, so that prose cannot trigger a rule."""
    text = re.sub(r"/-(?!!)(?:[^-]|-(?![-]))*-/", " ", text, flags=re.S)
    text = re.sub(r"/-(?!!).*?-/", " ", text, flags=re.S)
    text = re.sub(r"^\s*--.*$", "", text, flags=re.M)
    return text


def norm(text):
    return re.sub(r"\s+", " ", text).strip()


def statements(text):
    """Every top-level theorem's name and statement text."""
    out = []
    for match in THEOREM_RE.finditer(text):
        out.append((match.group(1), match.group(2).strip()))
    return out


def source_body(name):
    """The artifact's proof body for a theorem, extracted independently."""
    lines = read(SRC).split("\n")
    start = None
    for i, line in enumerate(lines):
        if re.match(r"^(private\s+)?theorem\s+%s\b" % re.escape(name), line):
            start = i
            break
    if start is None:
        return None
    for j in range(start, len(lines)):
        if ":=" in lines[j]:
            tail = lines[j].split(":=", 1)[1].strip()
            body = []
            if tail and tail != "by":
                body.append(tail)
            k = j + 1
            while k < len(lines) and lines[k].strip() != "":
                body.append(lines[k])
                k += 1
            return "\n".join(body)
    return None


def card_path(entry):
    return os.path.join(
        ROOT, "Theorems", "Thm_%s_%s.lean" % (
            MANIFEST["namespace"].replace(".", "_"), entry["name"]))


def solution_path(entry):
    return os.path.join(ROOT, "Solutions", "Sol_%s.lean" % entry["name"])


def check_card(entry):
    """R1, R2, R3a."""
    problems = []
    path = card_path(entry)
    if not os.path.isfile(path):
        return ["R1 missing card module %s" % path]
    text = read(path)
    code = strip_comments(text)
    found = statements(code)
    if len(found) != 1:
        problems.append("R1 card %s declares %d top-level theorems" % (
            entry["name"], len(found)))
    if not code.rstrip().endswith("sorry"):
        problems.append("R1 card %s does not end in 'by sorry'" % entry["name"])
    if found and found[0][0] != entry["card"]:
        problems.append("R2 card %s is named %s" % (entry["name"], found[0][0]))
    if found and norm(found[0][1]) != norm(entry["statement"]):
        problems.append("R3a card %s statement differs from the manifest" % entry["name"])
    return problems


def check_solution(entry):
    """R3b, R4, R5, R6, R7, R8, R9, R10."""
    problems = []
    name = entry["name"]
    path = solution_path(entry)
    if not os.path.isfile(path):
        return ["R4 missing solution module %s" % path]
    text = read(path)
    code = strip_comments(text)

    solutions = re.findall(r"^theorem\s+solution\b", code, re.M)
    if len(solutions) != 1:
        problems.append("R4 solution %s declares %d theorems named solution" % (
            name, len(solutions)))

    if re.search(r"(?<![A-Za-z0-9_'])sorry(?![A-Za-z0-9_'])", code):
        problems.append("R5 solution %s mentions sorry" % name)

    for match in re.finditer(r"^import\s+(\S+)", code, re.M):
        if match.group(1).startswith("Theorems."):
            problems.append("R6 solution %s imports target module %s" % (
                name, match.group(1)))

    namespace = "%s.Sol_%s" % (MANIFEST["namespace"], name)
    open_at = code.find("namespace %s" % namespace)
    close_at = code.find("end %s" % namespace)
    theorem_at = code.find("theorem solution")
    if not (0 <= open_at < close_at < theorem_at):
        problems.append("R7 helper namespace of %s is not closed before the theorem" % name)

    blocks = re.findall(r"/-(?!!)(?:[^-]|-(?![-]))*-/", text, re.S)
    if blocks:
        problems.append("R8 solution %s carries %d block comment(s)" % (
            name, len(blocks)))

    for helper in entry["helpers"]:
        if not re.search(r"^(?:noncomputable\s+)?(?:theorem|def)\s+%s\b" % re.escape(helper),
                         code, re.M):
            problems.append("R10 solution %s does not declare helper %s" % (
                name, helper))

    body = None
    match = re.search(r"^theorem\s+solution\b", code, re.M)
    if match:
        arrow = code.find(":=", match.end())
        if arrow != -1:
            body = code[arrow + 2:].lstrip()
            if body.startswith("by\n"):
                body = body[3:]
            elif body.startswith("by "):
                body = body[3:]
    if body is None:
        problems.append("R9 solution %s has no proof body to compare" % name)
    else:
        expected = source_body(name)
        if expected is None:
            problems.append("R9 source has no body for %s" % name)
        else:
            unqualified = re.sub(
                r"%s\.([A-Za-z_][A-Za-z0-9_']*)" % re.escape(namespace), r"\1", body)
            if norm(unqualified) != norm(strip_comments(expected)):
                problems.append("R9 solution %s body is not the artifact's body" % name)
        for helper in entry["helpers"]:
            if re.search(r"(?<![A-Za-z0-9_'.])%s(?![A-Za-z0-9_'])" % re.escape(helper),
                         body):
                problems.append("R10 solution %s leaves %s unqualified" % (name, helper))

    for found_name, found_statement in statements(code):
        if found_name == "solution" and norm(found_statement) != norm(entry["statement"]):
            problems.append("R3b solution %s statement differs from the manifest" % name)

    return problems


def check_all():
    problems = []
    for entry in MANIFEST["cards"]:
        problems += check_card(entry)
        problems += check_solution(entry)
    return problems


def self_test(root, src):
    """Mutate copies of the payload and confirm each rule fires."""
    load(root, src)
    base = check_all()
    if base:
        print("BASELINE FAILURES:")
        for problem in base:
            print("  " + problem)
        return 1
    flat = MANIFEST["namespace"].replace(".", "_")
    mutations = [
        ("R1", "card loses its sorry", "Theorems", "Thm_%s_l1_nonneg.lean" % flat,
         lambda t: t.replace(":= by\n  sorry\n", ":= by\n  trivial\n")),
        ("R2", "card is renamed", "Theorems", "Thm_%s_l1_nonneg.lean" % flat,
         lambda t: t.replace("theorem IspAudit.Section2.l1_nonneg",
                             "theorem IspAudit.Section2.renamed")),
        ("R3", "solution statement is altered", "Solutions", "Sol_l1_nonneg.lean",
         lambda t: t.replace(": 0 ≤ l1 p", ": 0 ≤ l1 p + 1")),
        ("R4", "solution is not named solution", "Solutions", "Sol_l1_nonneg.lean",
         lambda t: t.replace("theorem solution", "theorem soluzion")),
        ("R5", "solution carries a sorry", "Solutions", "Sol_l1_nonneg.lean",
         lambda t: t.replace("  Finset.sum_nonneg", "  sorry\n  Finset.sum_nonneg")),
        ("R6", "solution imports its target", "Solutions", "Sol_l1_nonneg.lean",
         lambda t: t.replace("import Definitions.Def_IspAudit_Section2_l1",
                             "import Theorems.Thm_IspAudit_Section2_l1_nonneg")),
        ("R7", "helper namespace stays open", "Solutions", "Sol_l1_nonneg.lean",
         lambda t: t.replace("end IspAudit.Section2.Sol_l1_nonneg\n", "")),
        ("R8", "a second block comment appears", "Solutions", "Sol_l1_nonneg.lean",
         lambda t: t.replace("theorem solution", "/- extra -/\ntheorem solution")),
        ("R9", "the proof body is edited", "Solutions", "Sol_l1_nonneg.lean",
         lambda t: t.replace("Finset.sum_nonneg fun _ _ => norm_nonneg _",
                             "Finset.sum_nonneg fun _ _ => norm_nonneg _ -- edited")),
        ("R10", "a helper reference is left unqualified", "Solutions",
         "Sol_ell_X2_mul_le.lean",
         lambda t: t.replace("IspAudit.Section2.Sol_ell_X2_mul_le.ell_eq_wt", "ell_eq_wt")),
    ]

    failures = 0
    for rule, description, subdir, filename, mutate in mutations:
        with tempfile.TemporaryDirectory() as tmp:
            work = os.path.join(tmp, "payload")
            os.makedirs(work)
            for sub in ("Theorems", "Solutions", "Checks", "Definitions"):
                src_dir = os.path.join(root, sub)
                if os.path.isdir(src_dir):
                    shutil.copytree(src_dir, os.path.join(work, sub))
            shutil.copy(os.path.join(root, "payload_manifest.json"), work)
            path = os.path.join(work, subdir, filename)
            if not os.path.isfile(path):
                print("  %-4s %-45s SKIPPED (no such file)" % (rule, description))
                failures += 1
                continue
            text = read(path)
            changed = mutate(text)
            if changed == text:
                print("  %-4s %-45s NOT MUTATED" % (rule, description))
                failures += 1
                continue
            with open(path, "w", encoding="utf-8") as handle:
                handle.write(changed)
            load(work, src)
            problems = check_all()
            fired = [p for p in problems if p.startswith(rule)]
            if fired:
                print("  %-4s %-45s fires: %s" % (rule, description, fired[0]))
            else:
                print("  %-4s %-45s DID NOT FIRE" % (rule, description))
                failures += 1
    load(root, src)
    print("self-test: %d of %d negative controls failed to fire" % (
        failures, len(mutations)))
    return 1 if failures else 0


def main():
    args = sys.argv[1:]
    if args and args[0] == "--self-test":
        args = args[1:]
        root = args[0] if args else "/workspace/leanenv"
        src = args[1] if len(args) > 1 else "/workspace/HEXAGON/Blocks_lamport.lean"
        return self_test(root, src)
    root = args[0] if args else "/workspace/leanenv"
    src = args[1] if len(args) > 1 else "/workspace/HEXAGON/Blocks_lamport.lean"
    load(root, src)
    problems = check_all()
    if problems:
        print("%d problem(s):" % len(problems))
        for problem in problems:
            print("  " + problem)
        return 1
    print("payload audit: %d cards, all rules pass" % len(MANIFEST["cards"]))
    return 0


if __name__ == "__main__":
    sys.exit(main())
