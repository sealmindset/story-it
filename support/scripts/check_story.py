"""Fail if a story says more than its sources do, or is missing a step of a loop.

  python3 -I check_story.py <story dir>

The telling may be dramatic; the facts may not move (references/story-loop.md). It fails when:
Rule 1: brief.json lacks who it is for, what they should do afterwards, how it is delivered, a hero or a
        villain; a cast member is not marked real or invented; a real one rests on no fact.
Rule 2: a fact has no claim or quote, its source is not a file under sources/, or the quote is not in that file
        word for word (only white space is normalised).
Rule 3: a loop lacks a step: stakes (a character, something at risk, urgency), the big question, the head fake
        (what the listener expects, and what is true instead), its script; any loop but the last lacks a
        re-hook; the head fake neither rests on a fact nor is marked as made up for the telling ("twist_kind":
        "telling", and listed under "invented"); it cites a fact that does not exist.
Rule 4: a figure in a loop's script is in none of the facts that loop cites. Small counts are written as words.
Rule 6: brief.json does not answer one of the four questions the story is for (points: problem, why_care,
        can_we, ask); or a loop's script uses an abbreviation in capitals that is not in the brief's "terms".
Rule 7: brief.json does not say how the story opens (headline, scene, question, number, confession, other); a
        loop does not say the shape of its head fake (wrong villain, wrong size, wrong fix, wrong clock,
        reversal, other); or two loops use the same shape, other than "other".
Rule 5: script.txt, when it is there, holds a figure that is in no fact at all (a change made by hand).
Each failure prints as "FAIL <reason>"; any failure exits 1.
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import story_build  # noqa: E402

POINTS = (("problem", "what is the problem"), ("why_care", "why do I care"), ("can_we", "can we do anything about it"),
          ("ask", "what do you need me to do"))
SHAPES = ("wrong villain", "wrong size", "wrong fix", "wrong clock", "reversal", "other")
OPENINGS = ("headline", "scene", "question", "number", "confession", "other")
NUMBER = r"(?<![\w.])\d[\d,]*(?:\.\d+)?%?"


def squash(s):
    return " ".join(str(s).split())


def figures(text):
    return {m.replace(",", "").rstrip(".") for m in re.findall(NUMBER, str(text or ""))}


def problems(root):
    root = os.path.realpath(root)
    if not os.path.isdir(root):
        return [f"{root} is not a story folder"]
    brief, facts, loops = story_build.load(root)
    out = []
    for key in ("audience", "after", "delivery"):
        if not brief.get(key):
            out.append(f"brief.json does not say '{key}': ask, do not guess")
    for key, name in POINTS:
        if not (brief.get("points") or {}).get(key):
            out.append(f"brief.json does not answer '{name}' (points.{key}): the story is for people who need that answered")
    if brief.get("opening") not in OPENINGS:
        out.append(f"brief.json must say how the story opens ('opening'): one of {', '.join(OPENINGS)}")
    for role in ("hero", "villain"):
        c = (brief.get("cast") or {}).get(role) or {}
        if not c.get("who"):
            out.append(f"brief.json has no {role}: the person picks one in the interview")
        elif c.get("kind") not in ("real", "invented"):
            out.append(f"the {role} must be marked 'real' or 'invented'")
        elif c["kind"] == "real" and not [f for f in c.get("facts") or [] if f in facts]:
            out.append(f"the {role} is marked real and rests on no fact: cite one, or mark it invented")
    held = {}
    for fid, f in facts.items():
        rel = str(f.get("source") or "")
        path = os.path.realpath(os.path.join(root, rel))
        if not f.get("quote") or not f.get("claim"):
            out.append(f"fact {fid}: needs its claim and the quote it rests on")
        elif not path.startswith(os.path.join(root, "sources") + os.sep) or not os.path.isfile(path):
            out.append(f"fact {fid}: its source {rel!r} is not a file under sources/")
        else:
            with open(path, encoding="utf-8", errors="replace") as fh:
                if squash(f["quote"]) not in squash(fh.read()):
                    out.append(f"fact {fid}: the quote is not in {rel} word for word")
        held[fid] = figures(f.get("quote")) | figures(f.get("claim"))
    if not loops:
        out.append("no loop yet: a story is at least one loop")
    for i, l in enumerate(loops, 1):
        s = l.get("stakes") or {}
        for key in ("character", "at_risk", "urgency"):
            if not s.get(key):
                out.append(f"loop {i}: the stakes lack '{key}'")
        for key, name in (("question", "the big question"), ("expect", "what the listener expects"),
                          ("twist", "what is true instead"), ("script", "its script")):
            if not l.get(key):
                out.append(f"loop {i}: lacks {name}")
        if i < len(loops) and not l.get("rehook"):
            out.append(f"loop {i}: lacks a re-hook, and it is not the last loop")
        cited = (l.get("facts") or []) + (l.get("twist_facts") or [])
        missing = sorted({f for f in cited if f not in facts})
        if missing:
            out.append(f"loop {i}: cites {', '.join(missing)}, which is not in facts/")
        if l.get("twist_kind") == "telling":
            if not l.get("invented"):
                out.append(f"loop {i}: its head fake is made up for the telling, so it must be listed under 'invented'")
        elif not [f for f in l.get("twist_facts") or [] if f in facts]:
            out.append(f"loop {i}: the head fake rests on no fact: cite one, or mark it \"twist_kind\": \"telling\" and list it under 'invented'")
        ok = set()
        for f in cited:
            ok |= held.get(f, set())
        for fig in sorted(figures(l.get("script")) - ok):
            out.append(f"loop {i}: the script says {fig}, which is in none of the facts this loop cites")
    used = {}
    for i, l in enumerate(loops, 1):
        shape = l.get("shape")
        if shape not in SHAPES:
            out.append(f"loop {i}: must say the shape of its head fake ('shape'): one of {', '.join(SHAPES)}")
        elif shape != "other" and shape in used:
            out.append(f"loop {i}: its head fake is a '{shape}', and so is loop {used[shape]}'s: turn one of them another way")
        else:
            used[shape] = i
    terms = set(brief.get("terms") or [])
    for i, l in enumerate(loops, 1):
        for word in sorted(set(re.findall(r"\b[A-Z]{2,}s?\b", str(l.get("script") or ""))) - terms):
            out.append(f"loop {i}: the script uses the abbreviation {word}: say it in plain words, or add it to 'terms' in brief.json if this audience uses it")
    script = os.path.join(root, "script.txt")
    if os.path.isfile(script):
        every = set()
        for figs in held.values():
            every |= figs
        with open(script, encoding="utf-8") as fh:
            for fig in sorted(figures(fh.read()) - every):
                out.append(f"script.txt says {fig}, which is in no fact: put the change in the loop's file and cite its fact")
    return out


if __name__ == "__main__":
    found = problems(sys.argv[1])
    for p in found:
        print("FAIL", p)
    if found:
        sys.exit(1)
    print("check_story: OK")
