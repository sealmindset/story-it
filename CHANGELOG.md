# Changelog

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
