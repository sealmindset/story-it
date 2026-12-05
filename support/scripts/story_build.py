"""Put a story together from its small files. Nothing here is typed by hand twice.

  python3 -I story_build.py <story dir>

Reads brief.json, facts/<id>.json and loops/<nn>.json (references/story-loop.md) and writes:
  script.txt       the words to say or read, loop after loop, and nothing else
  story-notes.md   for the author: the brief, each loop's four steps, the facts behind it with their quotes,
                   and everything that was made up for the telling
A file that is not valid JSON is named and the script exits 1; script.txt and story-notes.md from an earlier
run are removed first, so neither is left looking like this run's result. It judges nothing: check_story.py does.
"""
import glob
import json
import os
import sys


def load(root):
    """(brief, {id: fact}, [loops in order]); exits 1 naming a file that cannot be read."""
    def read(path):
        try:
            with open(path, encoding="utf-8") as f:
                return json.load(f)
        except (OSError, ValueError) as e:
            sys.exit(f"story_build: {os.path.relpath(path, root)} cannot be read ({e}): write that file again")
    brief = read(os.path.join(root, "brief.json")) if os.path.isfile(os.path.join(root, "brief.json")) else {}
    facts = {}
    for path in sorted(glob.glob(os.path.join(root, "facts", "*.json"))):
        f = read(path)
        facts[str(f.get("id"))] = f
    loops = [read(p) for p in sorted(glob.glob(os.path.join(root, "loops", "*.json")))]
    return brief, facts, loops


def render(brief, facts, loops):
    """{"script.txt": ..., "story-notes.md": ...}"""
    script = "\n\n".join(str(l.get("script") or "").strip() for l in loops) + "\n"
    cast = brief.get("cast") or {}
    n = ["<!-- written by story_build.py from brief.json, facts/ and loops/: do not edit -->",
         f"# Story notes: {brief.get('title')}", "",
         f"For: {brief.get('audience')}. Afterwards they should: {brief.get('after')}. Delivered as: {brief.get('delivery')}."
         + (f" Set as: {brief['frame']}." if brief.get("frame") else "")
         + f" Kind of document: {brief.get('kind') or 'not recorded'}. Opens on: {brief.get('opening')}.", "",
         "## What the listener leaves with", ""]
    pts = brief.get("points") or {}
    n += [f"- **{q}** {pts.get(k)}" for k, q in (("problem", "What is the problem?"), ("why_care", "Why do I care?"),
                                                   ("can_we", "Can we do anything about it?"), ("ask", "What do you need me to do?"))]
    n += ["", "## Cast", ""]
    for role in ("hero", "villain"):
        c = cast.get(role) or {}
        basis = ", ".join(c.get("facts") or []) if c.get("kind") == "real" else "made up for the telling"
        n += [f"- **{role.capitalize()}:** {c.get('who')} ({c.get('kind')}: {basis})"
              + (f". Wants: {c.get('motive')}" if c.get("motive") else "")]
    for i, l in enumerate(loops, 1):
        s = l.get("stakes") or {}
        n += ["", f"## Loop {i}", "",
              f"- **Stakes:** {s.get('character')} could lose {s.get('at_risk')}; the clock: {s.get('urgency')}",
              f"- **Big question:** {l.get('question')}",
              f"- **Head fake ({l.get('shape')}):** the listener expects {l.get('expect')}. In fact: {l.get('twist')} ({'made up for the telling' if l.get('twist_kind') == 'telling' else ', '.join(l.get('twist_facts') or [])})",
              f"- **Re-hook:** {l.get('rehook') or 'none: this is the last loop'}", "", "Facts this loop rests on:", ""]
        for fid in dict.fromkeys((l.get("facts") or []) + (l.get("twist_facts") or [])):
            f = facts.get(fid) or {}
            n += [f"- {fid}: {f.get('claim')} — `{f.get('source')}`: \"{' '.join(str(f.get('quote')).split())}\""]
        if l.get("invented"):
            n += ["", "Made up for the telling in this loop:", ""] + [f"- {x}" for x in l["invented"]]
    made_up = [f"the {r}, {(cast.get(r) or {}).get('who')}" for r in ("hero", "villain") if (cast.get(r) or {}).get("kind") == "invented"]
    made_up += [x for l in loops for x in l.get("invented") or []]
    n += ["", "## What is real and what is the telling", "",
          "Every figure in the script comes from a fact above, word for word from its source. "
          + ("Made up for the telling: " + "; ".join(made_up) + "." if made_up else "Nothing was made up for the telling."), ""]
    return {"script.txt": script, "story-notes.md": "\n".join(n)}


if __name__ == "__main__":
    root = sys.argv[1]
    for name in ("script.txt", "story-notes.md"):
        if os.path.exists(os.path.join(root, name)):
            os.remove(os.path.join(root, name))
    brief, facts, loops = load(root)
    if not loops:
        sys.exit("story_build: no loop file in loops/ yet")
    for name, text in render(brief, facts, loops).items():
        with open(os.path.join(root, name), "w", encoding="utf-8") as f:
            f.write(text)
    print(f"story_build: {len(loops)} loops and {len(facts)} facts in script.txt and story-notes.md")
