"""Say what the person's earlier stories did, so the next one does not do the same again.

  python3 -I story_history.py <story dir>

Reads the other story folders beside this one (newest first, by folder name, at most five) and prints, for each,
how it opened, its setting, its kind of document and the shape of each head fake. Then one line per thing the
two most recent both did: that is what to avoid this time. It changes nothing and judges nothing.
"""
import glob
import json
import os
import sys


def earlier(root, limit=5):
    """[{name, opening, frame, kind, shapes}] for the stories beside root, newest first."""
    root = os.path.realpath(root)
    out = []
    for d in sorted(glob.glob(os.path.join(os.path.dirname(root), "*", "brief.json")), reverse=True):
        folder = os.path.dirname(d)
        if os.path.realpath(folder) == root:
            continue
        try:
            with open(d, encoding="utf-8") as f:
                b = json.load(f)
            shapes = []
            for p in sorted(glob.glob(os.path.join(folder, "loops", "*.json"))):
                with open(p, encoding="utf-8") as f:
                    shapes.append(json.load(f).get("shape") or "not recorded")
        except (OSError, ValueError):
            continue  # a story that cannot be read says nothing about what to avoid
        out.append({"name": os.path.basename(folder), "opening": b.get("opening") or "not recorded",
                    "frame": b.get("frame") or "none", "kind": b.get("kind") or "not recorded", "shapes": shapes})
    return out[:limit]


def repeats(stories):
    """What the two most recent stories both did: {"opening": ..., "frame": ..., "first shape": ...}."""
    if len(stories) < 2:
        return {}
    a, b = stories[0], stories[1]
    pairs = {"opening": (a["opening"], b["opening"]), "frame": (a["frame"], b["frame"]),
             "first shape": ((a["shapes"] or [None])[0], (b["shapes"] or [None])[0])}
    return {k: x for k, (x, y) in pairs.items() if x == y and x not in (None, "none", "not recorded", "other")}


if __name__ == "__main__":
    found = earlier(sys.argv[1])
    if not found:
        print("story_history: no earlier story beside this one")
    for s in found:
        print(f"{s['name']}: opened on {s['opening']}; setting: {s['frame']}; kind: {s['kind']}; head fakes: {', '.join(s['shapes']) or 'none'}")
    for what, value in repeats(found).items():
        print(f"AVOID {what}: the last two stories both used '{value}'")
