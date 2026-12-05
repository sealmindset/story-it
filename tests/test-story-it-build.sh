#!/usr/bin/env bash
# A story is written one small file per fact and per loop, a script puts it together, and a check holds every
# figure to its source (owner, 2026-12-05). The sample is made up: a two-loop story about a fictional audit.
# Part 1: new_story.sh. Part 2: story_build.py and a stopped run. Part 3: check_story.py, a failing case per rule.
set -uo pipefail
cd "$(dirname "$0")/.."
fail=0
S="$PWD/support/scripts"
t="$(mktemp -d)"; trap 'rm -rf "$t"' EXIT
say() { if "${@:2}"; then echo "ok   $1"; else echo "FAIL $1"; fail=1; fi; }

# --- Part 1: starting a story from documents ------------------------------------------------------------
printf 'Audit of the widget store.\nOf 40 storerooms, 31 had no named keeper.\nThe first fix is a list, not a lock.\n' > "$t/audit.md"
out="$(STORY_IT_HOME="$t/stories" sh "$S/new_story.sh" 2026-12-05 widgets "$t/audit.md" "$t/missing.pdf" 2>"$t/err")"; rc=$?
d="$t/stories/2026-12-05-widgets"
say "a document that cannot be read is named, and the run says so (exit 2)" sh -c "[ $rc -eq 2 ] && grep -q 'NOT READ: .*missing.pdf' '$t/err'"
say "the documents that could be read are in sources/ as text" grep -q "31 had no named keeper" "$d/sources/audit.txt"
say "where each came from and its hash are recorded" sh -c "grep -q 'audit.md' '$d/sources/SOURCES.tsv' && [ \"\$(wc -l < '$d/sources/SOURCES.tsv' | tr -d ' ')\" = 1 ]"
say "the folder has facts/ and loops/ and its path is printed" sh -c "[ -d '$d/facts' ] && [ -d '$d/loops' ] && [ '$out' = '$d' ]"
STORY_IT_HOME="$t/Dropbox/stories" sh "$S/new_story.sh" 2026-12-05 widgets "$t/audit.md" >/dev/null 2>"$t/err"; rc=$?
say "a folder that syncs to the cloud is refused, and nothing is made (exit 3)" sh -c "[ $rc -eq 3 ] && grep -q REFUSED '$t/err' && [ ! -e '$t/Dropbox' ]"

# --- Parts 2 and 3 --------------------------------------------------------------------------------------
python3 -I - "$S" "$d" <<'PY' || fail=1
import copy, json, os, shutil, subprocess, sys
scripts, d = sys.argv[1:]
bad = 0
def say(name, ok, detail=""):
    global bad
    print(("ok   " if ok else "FAIL ") + name + ("" if ok else f"\n     {str(detail).strip()[-500:]}")); bad |= not ok
def py(name):
    p = subprocess.run([sys.executable, "-I", os.path.join(scripts, name), d], capture_output=True, text=True)
    return p.returncode, p.stdout + p.stderr
BRIEF = {"title": "The storerooms", "audience": "the board", "opening": "scene", "kind": "audit", "after": "fund the list", "delivery": "spoken",
         "points": {"problem": "nobody keeps the storerooms", "why_care": "stock walks", "can_we": "yes, a list", "ask": "fund the list"},
         "cast": {"hero": {"who": "the new stores manager", "kind": "invented"},
                  "villain": {"who": "nobody owning it", "kind": "real", "facts": ["F1"], "motive": "it was always someone else's job"}}}
FACTS = {"F1": {"id": "F1", "claim": "31 of 40 storerooms had no named keeper", "source": "sources/audit.txt", "quote": "Of 40 storerooms, 31 had no named keeper."},
         "F2": {"id": "F2", "claim": "The first fix is a list", "source": "sources/audit.txt", "quote": "The first fix is a list,   not a lock."}}
LOOPS = {"01": {"stakes": {"character": "the new stores manager", "at_risk": "her first audit", "urgency": "the board meets Friday"},
                "question": "How many storerooms are at risk?", "shape": "wrong size", "expect": "a handful", "twist": "31 of 40 have no keeper", "twist_facts": ["F1"],
                "rehook": "So what do you buy to fix that?", "facts": [], "invented": ["Picture her first morning with the keys."],
                "script": "Picture a new stores manager. She has until Friday. Of 40 storerooms, 31 have nobody's name on them. So what do you buy to fix that?"},
         "02": {"stakes": {"character": "the board", "at_risk": "the budget", "urgency": "this quarter"},
                "question": "What do we buy?", "shape": "wrong fix", "expect": "new locks", "twist": "a list of names", "twist_facts": ["F2"], "rehook": "",
                "facts": ["F1"], "invented": [], "script": "Nothing. The first fix is a list, not a lock. Put a name on all 40."}}
def write(brief=BRIEF, facts=FACTS, loops=LOOPS):
    for sub in ("facts", "loops"):
        shutil.rmtree(os.path.join(d, sub)); os.makedirs(os.path.join(d, sub))
    json.dump(brief, open(os.path.join(d, "brief.json"), "w"))
    for k, v in facts.items(): json.dump(v, open(os.path.join(d, "facts", k + ".json"), "w"))
    for k, v in loops.items(): json.dump(v, open(os.path.join(d, "loops", k + ".json"), "w"))

write()
rc, out = py("story_build.py"); say("the build puts the story together from the small files", rc == 0 and "2 loops and 2 facts" in out, out)
script = open(os.path.join(d, "script.txt")).read(); notes = open(os.path.join(d, "story-notes.md")).read()
say("script.txt is the loops' words in order and nothing else", script == LOOPS["01"]["script"] + "\n\n" + LOOPS["02"]["script"] + "\n", script)
for name, text in [("the notes give each loop's four steps", "- **Head fake (wrong size):** the listener expects a handful. In fact: 31 of 40 have no keeper (F1)"),
                   ("the notes quote the fact behind a loop", '- F1: 31 of 40 storerooms had no named keeper — `sources/audit.txt`: "Of 40 storerooms, 31 had no named keeper."'),
                   ("the last loop is said to have no re-hook", "- **Re-hook:** none: this is the last loop"),
                   ("a real cast member names its fact", "- **Villain:** nobody owning it (real: F1). Wants: it was always someone else's job"),
                   ("what was made up is listed, cast and scenes", "Made up for the telling: the hero, the new stores manager; Picture her first morning with the keys.")]:
    say(name, text in notes, notes)
rc, out = py("check_story.py"); say("a story held to its sources passes", rc == 0, out)

# a run that stopped: one loop on disk is a story so far; a cut-off file is named and nothing stale is left
os.rename(os.path.join(d, "loops/02.json"), os.path.join(d, "02.later"))
rc, out = py("story_build.py"); say("with one loop not written yet, the story holds the loop that is on disk", rc == 0 and "1 loops" in out, out)
rc, out = py("check_story.py"); say("and the check says that loop still needs its re-hook? no: it is now the last loop, so it passes", rc == 0, out)
open(os.path.join(d, "loops/02.json"), "w").write('{"stakes": {"character": "the bo')
rc, out = py("story_build.py"); say("a loop file that was cut off is named", rc != 0 and "loops/02.json cannot be read" in out, out)
say("and no script from the earlier run is left", not os.path.exists(os.path.join(d, "script.txt")) and not os.path.exists(os.path.join(d, "story-notes.md")))
os.remove(os.path.join(d, "loops/02.json")); os.rename(os.path.join(d, "02.later"), os.path.join(d, "loops/02.json"))
rc, out = py("story_build.py"); say("writing that loop again finishes the story", rc == 0 and "2 loops" in out, out)

def case(name, want, brief=BRIEF, facts=FACTS, loops=LOOPS, after=None, expect_ok=False):
    write(copy.deepcopy(brief), copy.deepcopy(facts), copy.deepcopy(loops)); py("story_build.py")
    if after: after()
    rc, out = py("check_story.py")
    say(name, rc == 0 if expect_ok else (rc != 0 and want in out and all(l.startswith("FAIL ") for l in out.strip().splitlines())), f"exit {rc}: {out}")
def B(**kw):
    b = copy.deepcopy(BRIEF); b.update(kw); return b
def C(role, **kw):
    b = copy.deepcopy(BRIEF); b["cast"][role].update(kw); return b
def F(fid, **kw):
    f = copy.deepcopy(FACTS); f[fid].update(kw); return f
def L(n, **kw):
    l = copy.deepcopy(LOOPS); l[n].update(kw); return l
case("a brief that does not say who it is for fails", "brief.json does not say 'audience'", brief=B(audience=""))
case("a brief that does not say what they should do afterwards fails", "brief.json does not say 'after'", brief=B(after=""))
case("a brief that does not answer 'why do I care' fails", "brief.json does not answer 'why do I care'", brief=B(points={"problem": "p", "can_we": "c", "ask": "a"}))
case("an abbreviation the audience does not use fails", "loop 2: the script uses the abbreviation EDR", loops=L("02", script="Nothing. The EDR has it."))
case("an abbreviation listed in the brief's terms passes", "", brief=B(terms=["EDR"]), loops=L("02", script="Nothing. The EDR has it."), expect_ok=True)
case("a brief that does not say how the story opens fails", "brief.json must say how the story opens", brief=B(opening=""))
case("a loop with no shape for its head fake fails", "loop 1: must say the shape of its head fake", loops=L("01", shape="twisty"))
case("two loops with the same shape fail", "loop 2: its head fake is a 'wrong size', and so is loop 1's", loops=L("02", shape="wrong size"))
case("two loops marked other pass", "", loops=dict(L("01", shape="other"), **{"02": dict(LOOPS["02"], shape="other")}), expect_ok=True)
case("no hero fails", "brief.json has no hero", brief=C("hero", who=""))
case("a cast member not marked real or invented fails", "the villain must be marked 'real' or 'invented'", brief=C("villain", kind="composite"))
case("a real cast member resting on no fact fails", "the villain is marked real and rests on no fact", brief=C("villain", facts=[]))
case("a quote that is not in the source fails", "fact F1: the quote is not in sources/audit.txt word for word", facts=F("F1", quote="Of 40 storerooms, 35 had no named keeper."))
case("a quote that differs only in white space passes", "", facts=F("F2", quote="The first fix is a list,\nnot a lock."), expect_ok=True)
case("a fact with no quote fails", "fact F2: needs its claim and the quote it rests on", facts=F("F2", quote=""))
case("a source outside sources/ fails", "is not a file under sources/", facts=F("F1", source="brief.json"))
case("a loop with no urgency fails", "loop 1: the stakes lack 'urgency'", loops=L("01", stakes={"character": "x", "at_risk": "y", "urgency": ""}))
case("a loop with no big question fails", "loop 1: lacks the big question", loops=L("01", question=""))
case("a loop that does not say what the listener expects fails", "loop 2: lacks what the listener expects", loops=L("02", expect=""))
case("a loop that is not the last and has no re-hook fails", "loop 1: lacks a re-hook", loops=L("01", rehook=""))
case("a head fake resting on no fact fails", "loop 1: the head fake rests on no fact", loops=L("01", twist_facts=[]))
case("a head fake of the person's own, marked as a telling and listed, passes", "", loops=L("01", twist_facts=[], facts=["F1"], twist_kind="telling"), expect_ok=True)
case("a telling that is not listed as made up fails", "loop 2: its head fake is made up for the telling, so it must be listed", loops=L("02", twist_facts=[], twist_kind="telling"))
case("a loop citing a fact that does not exist fails", "loop 2: cites F9, which is not in facts/", loops=L("02", facts=["F9"]))
case("a figure in the script that no cited fact holds fails", "loop 1: the script says 35, which is in none of the facts this loop cites",
     loops=L("01", script="Of 40 storerooms, 35 have nobody's name on them."))
case("a figure held by a fact the loop does not cite fails", "loop 2: the script says 40", loops=L("02", facts=[]))
case("a figure typed into script.txt by hand fails", "script.txt says 90%, which is in no fact",
     after=lambda: open(os.path.join(d, "script.txt"), "a").write("That is 90% of them.\n"))
write(); py("story_build.py")
say("the notes name each head fake's shape, the kind of document and the opening", "- **Head fake (wrong size):**" in open(os.path.join(d, "story-notes.md")).read()
    and "Kind of document: audit. Opens on: scene." in open(os.path.join(d, "story-notes.md")).read())
# earlier stories beside this one: what the last two both did is to be avoided
home = os.path.dirname(d)
def old(name, opening, frame, shapes):
    os.makedirs(os.path.join(home, name, "loops"))
    json.dump({"opening": opening, "frame": frame, "kind": "risk"}, open(os.path.join(home, name, "brief.json"), "w"))
    for i, s in enumerate(shapes): json.dump({"shape": s}, open(os.path.join(home, name, "loops", f"0{i}.json"), "w"))
rc, out = py("story_history.py"); say("with no earlier story it says so", rc == 0 and "no earlier story" in out, out)
old("2026-11-01-a", "headline", "a siege", ["reversal", "wrong fix"])
old("2026-11-20-b", "headline", "a kitchen", ["reversal"])
old("2026-10-01-c", "number", "a siege", ["wrong size"])
os.makedirs(os.path.join(home, "2026-11-25-broken")); open(os.path.join(home, "2026-11-25-broken", "brief.json"), "w").write("{cut")
rc, out = py("story_history.py")
say("it lists the earlier stories, newest first, and not this one", rc == 0 and out.index("2026-11-20-b") < out.index("2026-11-01-a") < out.index("2026-10-01-c") and "widgets" not in out, out)
say("it says to avoid the opening and first shape the last two both used", "AVOID opening: the last two stories both used 'headline'" in out and "AVOID first shape: the last two stories both used 'reversal'" in out, out)
say("a setting only one of the last two used is not flagged, and a story that cannot be read is passed over", "AVOID frame" not in out and "broken" not in out, out)
sys.exit(bad)
PY

# --- the rules are written down ---------------------------------------------------------------------------
has() { if grep -qF -- "$1" "$2"; then echo "ok   $3"; else echo "FAIL $3"; fail=1; fi; }
C=commands/story-it.md; R=support/references/story-loop.md
has 'Small files, one per answer' "$C" "the skill writes one small file per answer"
has 'One loop per answer' "$C" "a loop is written on its own"
has 'A run that stopped goes on from the files on disk' "$C" "a stopped run resumes"
has 'story_build.py' "$C" "the skill lists the builder"
has 'check_story.py' "$C" "the skill lists the checker"
has 'The facts do not move' "$C" "the skill states the rule on facts"
has 'A real, named person is never the villain' "$C" "the skill never casts a real person as the villain"
has 'present a made-up surprise as a finding' "$C" "a made-up surprise is never presented as a finding"
has 'No length or timing is imposed' "$C" "no length or timing is imposed"
has '/teleprompt-it' "$C" "the skill can hand over to the teleprompter skill"
has 'Every creative question comes with three suggestions' "$R" "the interview offers three suggestions"
has 'Do you have a villain in mind?' "$R" "the interview asks for the villain"
has 'What is motivating the villain?' "$R" "the interview asks for the motive"
has 'Do you have a hero in mind to root for?' "$R" "the interview asks for the hero"
has 'Is there a plot twist you want to use?' "$R" "the interview asks for the twist"
has 'Is there an old story or a' "$R" "the interview asks for a setting"
has 'What a real, named product or company does or cannot do' "$R" "a claim about a named product needs a source"
has 'from memory, not checked' "$R" "a recalled real-world example is labelled"
for step in '**Stakes.**' '**The big question.**' '**The head fake.**' '**The re-hook.**'; do has "$step" "$R" "the reference defines $step"; done
has 'For business people who are not technical, by default' "$C" "the default listener is a non-technical business person"
has 'Beliefs put to the test' "$C" "beliefs are tested against the documents"
has 'What do you need me to do?' "$R" "the story answers the four questions"
has 'including when the documents go against their own thesis' "$R" "a verdict against the person's thesis is told"
has 'We grouped the problems by what stops them' "$R" "a risk document's method is told in plain words"
has 'The head fake is the takeaway' "$C" "the head fake is the takeaway"
has 'A: what the headlines say.' "$R" "a head fake starts from the headline belief"
has 'The open door.' "$R" "a head fake says where it could be wrong"
has 'Review the draft against the loop, before showing it' "$R" "a draft is reviewed against the loop"
has 'never tell the person this one is' "$R" "the review does not promise the impossible"
has '| `/story-it review <story folder>` |' README.md "the README lists the review"
has 'uses the same shape twice (the check fails)' "$R" "a story never uses a shape twice"
has 'A playbook for each kind of document' "$R" "the reference has a playbook per kind of document"
for kind in '`risk`' '`audit`' '`financial`' '`project review`' '`vendor`'; do has "**$kind:" "$R" "the reference has the $kind playbook"; done
has 'They can overrule it.' "$R" "the person can overrule the sameness check"
has 'story_history.py' "$C" "the skill lists the history script"
has 'Break every big count down before using it.' "$R" "a big count is broken down first"
has 'Get the documents behind the document.' "$R" "it asks for the documents a document points to"
has 'Never make up a cause, or who is to blame.' "$R" "a cause is never made up"
has 'Do not put it on the listener' "$R" "the problem is not laid on the listener"
has '| Cause and blame |' "$R" "the review checks cause and blame"
has 'Break every big count down, and never make up a cause.' "$C" "the skill states both rules"
has 'When the input is exactly `help`' "$C" "help shows the list and stops"
has '| `/story-it help` | Shows this list and does nothing else |' README.md "the README lists how to run it"
exit $fail
