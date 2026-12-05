# Changelog

## 1.3.0 -- 2026-12-05

From a story that got its main point wrong: it told 634 agents as one number, when nearly all of them were the
same product names repeated, and it made up who built them.

- Every big count is broken down before it is used (by maker, kind, name, owner), and the story tells what it
  is mostly made of.
- It asks for the documents a document points to: the appendix, the companion, the data.
- It never makes up a cause or who is to blame. What the documents do not establish is said to be unrecorded,
  and the problem is not laid on the listener.
- The review now checks cause, blame and counts.

## 1.2.0 -- 2026-12-05

Stories stay consistent without all sounding alike.

- Each head fake now has a shape: wrong villain, wrong size, wrong fix, wrong clock or reversal. A story never
  uses the same shape twice; the check fails if it does.
- The skill recognises the kind of document and uses its playbook: a risk assessment, an audit, a financial
  report, a project review or a vendor assessment. It tells you which.
- `story_history.py` reads your earlier stories and says what the last two both did, so the next one opens and
  turns another way. You can overrule it.
- A story started before this version needs `opening` in its brief and `shape` in each loop before it checks.

## 1.1.0 -- 2026-12-05

- The head fake is now defined in three parts: what someone who only read the headlines believes, what the
  facts say instead, and the open door (where that could be wrong, and what would change it).
- Every draft is reviewed against the loop before you see it: stakes, big question, head fake and re-hook,
  loop by loop. `/story-it review <story folder>` gives you that review as a table.

## 1.0.0 -- 2026-12-05

First release.

- `/story-it <documents>` reads dense documents in full, interviews you, and writes a story built on story
  loops: stakes, the big question, the head fake, the re-hook.
- Written by default for business people who are not technical: short, plain words, no abbreviations they
  would not use. The story answers four questions: what is the problem, why do I care, can we do anything
  about it, what do you need me to do.
- Beliefs are put to the test: what the listener believes and what you believe the documents show each get a
  verdict from the documents, and an overturned belief becomes a head fake.
- The interview offers three suggestions for each creative question (the hero, the villain, the villain's
  motive, the plot twist), drawn from your documents. Your own answer is always possible.
- The facts do not move: `check_story.py` holds every figure in the script to a quote from a source. A head
  fake is a finding from the documents or a telling of your own (an anecdote, a distraction), and says which. What was made up for the telling is listed in `story-notes.md`.
- The story is written one small file per fact and per loop, and `story_build.py` puts it together, so a long
  story is never lost to a cut-off answer and a stopped run goes on from what is on disk.
- No length or timing is imposed; the script is yours to review and edit. It can be handed to `/teleprompt-it`.
- One-line install (`install.sh`, `install.ps1`) and `/story-it update`.
