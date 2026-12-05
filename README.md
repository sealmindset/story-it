# /story-it

A Claude Code skill that turns dense, tedious documents into a story people stay with to the end.

Give `/story-it` a long report: a threat model, an audit, a 140-page assessment. It reads all of it, finds the
few things in it that would surprise the people who need to hear it, interviews you about who the story is for
and who its hero and villain are, and writes a script built on story loops: stakes, a big question, a head
fake, and a re-hook into the next loop.

The telling may be dramatic. The facts may not move: every figure in the script is held to a quote from your
documents by a check that fails the build, and anything made up for the telling is listed for you.

## Install

macOS or Linux, from a clone or without one:

```bash
bash install.sh
curl -fsSL https://raw.githubusercontent.com/sealmindset/story-it/main/install.sh | bash
```

Windows (PowerShell):

```powershell
.\install.ps1
irm https://raw.githubusercontent.com/sealmindset/story-it/main/install.ps1 | iex
```

It installs `~/.claude/commands/story-it.md` and the support files in `~/.claude/story-it-support/`. To update,
type `/story-it update` in Claude Code (it checks, shows what is new, then runs this installer), or run the
installer again. If you changed an installed file, it stops and names the file instead of overwriting it
(`--overwrite` replaces it). Restart Claude Code afterwards.

You also need Python 3, `pdftotext` (from poppler) for PDFs, and `pandoc` for other formats.

## How to run it

| You type | What happens |
|---|---|
| `/story-it <document> [<document> ...]` | Reads the documents, interviews you, then writes the story |
| `/story-it <story folder>` | Goes on with a story that was started: from where it stopped, or to make edits |
| `/story-it review <story folder>` | Reviews a story's draft against the loop, step by step, weakest point first |
| `/story-it update` | Updates the skill and does nothing else |
| `/story-it help` | Shows this list and does nothing else |
| `/story-it` | Asks which documents to read |

A document is a PDF, Markdown, plain text, or anything pandoc reads. The story folder is under `~/stories/`.

```
/story-it ~/Downloads/annual-audit.pdf
/story-it report.pdf appendix.md
/story-it ~/stories/2026-12-05-annual-audit
```

## Who the story is for

Business people who are not technical, unless you say otherwise. The story is short, in plain words, with
three or four numbers. They leave able to answer four questions: what is the problem, why do I care, can we do
anything about it, and what do you need me to do.

The best twists are beliefs put to the test. It asks what your listeners believe and what you believe the
documents show, tests both against the documents, and tells you the verdict, including when the documents
disagree with you.

## Consistent, and never the same story twice

Every story answers the same four questions and holds its facts the same way. What changes: each plot twist
has a shape (the wrong villain, the wrong size, the wrong fix, the wrong clock, the reversal) and a story never
uses one twice; the kind of document (a risk assessment, an audit, a financial report, a project review, a
vendor assessment) picks how its method is told; and it looks at your earlier stories so the next one does not
open or turn the way the last two did.

## What it asks you

Before it writes, it interviews you. Each creative question comes with three suggestions drawn from your
documents, and you can always give your own:

- Who is this for, and what should they do afterwards?
- Do you have a hero in mind to root for?
- Do you have a villain in mind? What is motivating the villain?
- Is there a plot twist you want to use? Is there an old story or setting to tell it in?

## What you get

In `~/stories/<date>-<name>/`:

| File | What it is |
|---|---|
| `script.txt` | The words, loop after loop. No length or timing is imposed: it is yours to review and edit |
| `story-notes.md` | Each loop's four steps, the facts behind it with their quotes, and what was made up for the telling |
| `brief.json`, `facts/`, `loops/` | The small files the story is built from, one fact and one loop per file |
| `sources/` | Your documents as text, with where each came from |

## The rule it keeps

| May be made up for the telling | Never made up |
|---|---|
| A hero or villain who stands for a kind of person or a force | Any number, date, count, system name or finding |
| A scene told as "picture this" | A made-up surprise presented as a finding |
| A plot twist of your own: an anecdote, an old story, a distraction | A real, named person cast as the villain |

## Your documents stay on your machine

Each story is a local folder and git repository under `~/stories/`. A folder that syncs to the cloud is
refused, because source documents are often confidential. Nothing is sent anywhere unless you ask.

## Tests

`bash tests/test-<name>.sh` for each file in `tests/`. They use made-up documents; nothing real is in this
repository.

See [CHANGELOG.md](CHANGELOG.md).
