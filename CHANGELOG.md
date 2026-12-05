# Changelog

## 1.0.0 -- 2026-12-05

First release.

- `/story-it <documents>` reads dense documents in full, interviews you, and writes a story built on story
  loops: stakes, the big question, the head fake, the re-hook.
- The interview offers three suggestions for each creative question (the hero, the villain, the villain's
  motive, the plot twist), drawn from your documents. Your own answer is always possible.
- The facts do not move: `check_story.py` holds every figure in the script to a quote from a source. A head
  fake is a finding from the documents or a telling of your own (an anecdote, a distraction), and says which. What was made up for the telling is listed in `story-notes.md`.
- The story is written one small file per fact and per loop, and `story_build.py` puts it together, so a long
  story is never lost to a cut-off answer and a stopped run goes on from what is on disk.
- No length or timing is imposed; the script is yours to review and edit. It can be handed to `/teleprompt-it`.
- One-line install (`install.sh`, `install.ps1`) and `/story-it update`.
