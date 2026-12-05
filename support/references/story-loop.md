# The story loop, and how to build one from dense documents

A dense document (a threat model, an audit, a 140-page report) is read by almost nobody. A story about what is
in it gets heard. The loop below is how attention is held: people keep listening while the outcome is still open.

The telling may be dramatic. The facts may not move. That is the one rule this file keeps coming back to.

## 0. Who it is for, and what they leave with

Unless the person says otherwise, the listener is a **business person who is not technical**. They are busy,
they are smart, and they did not read the document. The story is short and uses plain words.

They leave able to answer four questions, and the story answers them in this order:

1. **What is the problem?**
2. **Why do I care?**
3. **Can we do anything about it?**
4. **What do you need me to do?**

Write the four answers in `brief.json` as `points` (one or two plain sentences each) before writing a loop.
The loops are how those answers are revealed. A loop that serves none of the four is cut.

Everything else in the document is too much information for this listener. The story does not walk through
the document, read out its tables or sound like a set of accounts. It gives the insight and the point.

## 1. One loop, four steps

1. **Stakes.** The listener has to care before anything else works. Stakes are three things together:
   - a **character** they can root for,
   - **something at risk** for that character,
   - **urgency**: a reason it matters now and not next quarter.
   Stakes do not need to be life or death. They need to matter to this audience.
2. **The big question.** Give just enough context that a question forms in the listener's mind, and do not
   answer it yet. The stakes get attention; the open question keeps it.
3. **The head fake.** Let the stakes and the question point the listener toward one answer, then show them a
   different one. The gap between what they expected and what is true is what makes the story hard to leave.
4. **The re-hook.** The moment a loop closes, open the next one: a new question the answer just raised.

**The head fake is the takeaway of any story, and it has three parts:**
- **A: what the headlines say.** What someone believes who has only read the headlines. Say it out loud, as
  theirs ("if you've read the headlines…"), and let it stand for a beat. A twist nobody was led toward is not one.
- **B: what the facts say.** The contrarian view, resting on the documents. The sharpest form turns A around
  ("the danger isn't that it stops listening; it's that it never stops").
- **The open door.** Say where B could be wrong and what would change it ("for most of these we could not yet
  see; if they turn out fine, I'll come back and say so"). Contrarian and closed-minded is just another
  headline. This is also where a limit the documents state gets said.

One loop makes a story. Loops that run one into the next make a story people stay with to the end. Run as many
loops as the documents hold real surprises, and no more: one loop per surprise, usually one to five.

## 2. Where each step comes from in a dense document

Read every source in full first.

**Get the documents behind the document.** A report often says its names, lists or data are somewhere else
("the names are in the appendix", "see the technical companion"). Ask for those before the interview, in one
line naming each. A summary gives the counts; the pattern is usually in the list behind them.

**Break every big count down before using it.** A number like "634 agents" is not one thing. Ask what it is
made of: by who or what made them, by kind, by name, by age, by owner. Count the groups and tell the person
what you found ("all but 11 carry the same few dozen product names"). A count that is nearly all one thing is
often the real story, and telling it as an undivided number gets the story wrong. When the breakdown is your
own count from a list, save it as a fact whose claim says "counted from", and list it as a count, not a quote.

Then look for:

- **Surprises (head fakes).** Anything a reasonable reader would get wrong before seeing the data: the top
  recommendation is a process and not a product; the biggest number is what could not be checked; the thing
  everyone worries about is not where the exposure is. A head fake states both sides: what the listener
  expects, and what the document shows.
- **Beliefs put to the test: the best head fakes.** List what the listener believes about the subject before
  they hear a word ("these things think for themselves", "we need to buy something"), and what the person
  telling the story believes (their thesis). Then test each against the documents and give a verdict:
  **supported**, **not supported**, **partly** (say which part), or **the documents cannot say**. Tell the
  person every verdict, with the evidence, including when the documents go against their own thesis.
  A belief the documents overturn is a head fake. A thesis the documents support is the point of the story.
  A thesis they do not support is not told as though they did.
  When one of the documents already lists beliefs with verdicts (a threat model's "what the model revealed"),
  start from those: offer them in the interview, and do not test them a second time.
- **A head fake can also be a telling.** The person may bring one of their own: an anecdote, an old story, or
  a distraction (everyone watches the gate while the way in is the drain). That is allowed and often better.
  It is marked `"twist_kind": "telling"` and listed under `invented`, so nobody mistakes it for a finding.
  What you may not do is present a made-up surprise as something the documents found.
- **Stakes.** Who in the document owns the problem, what they stand to lose, and any date, deadline, count
  that is growing, or review that is coming.
- **Big questions.** The question each surprise answers. Write the question first, then check the story does
  not answer it before the head fake.
- **Re-hooks.** What each answer makes the listener ask next. The order of the loops follows these.

Write each candidate as a fact file the moment it is found (section 4). A candidate with no quote is not a fact.

**When the document is a risk assessment or a threat model,** its own method is a story the listener can
follow, and it is usually where the insights are. In plain words:
1. We wrote down everything that could go wrong, however unlikely.
2. We crossed off what cannot happen here, and what is safe to ignore.
3. For what is left, we asked how likely it is, how bad it would be, and how far it would spread.
4. We worked out what someone would have to do to make it happen.
5. We grouped the problems by what stops them, because one fix often stops many.
6. The fixes come in layers, so that when one misses, the next one catches it.
Use a step only where it carries an insight. Say what a layer does ("something that asks before it acts",
"a record of what it did"), never the product category or its abbreviation.

## 3. The interview

Never start writing before the person has answered. Ask in rounds of at most four questions, each a select,
and stop when you can write.

**Every creative question comes with three suggestions**, so the person is choosing and reacting, not facing a
blank page. A fourth choice, their own answer, is always open (the select's "Other"). Each suggestion:
- is specific to these documents: it names the role, the number or the event it draws on;
- is different in kind from the other two (a person, a force, a situation), not three versions of one idea;
- says in a few words why it would work for this audience;
- may draw on a real-world example. A real event offered as a suggestion is one you can name and the person
  can look up. If you are recalling it and have not checked it in this run, say "from memory, not checked".

Round 1, the brief:
- **What does the listener believe about this subject today?** Three suggestions, from the documents and from
  what people commonly say. And: **what do you believe the documents show?** (their thesis; three suggestions.)
- **Who is this for?** Do not ask: it is business people who are not technical, unless the person said otherwise.
- **What should they do afterwards?** One thing: fund it, stop it, ask about it, remember it.
- **How will it be delivered?** Spoken is the default (a talk, a video, a meeting); or to be read.
- **Anything that must be said, or must not?** Names, numbers, a phrase; subjects to stay away from.

Round 2, the cast and the turn. Ask each of these, with three suggestions:
- **"Do you have a hero in mind to root for?"** Someone the audience can see themselves in or wants to win.
- **"Do you have a villain in mind?"** A person, a group, or a force (time, drift, nobody owning it).
- **"What is motivating the villain?"** What it wants, or why it keeps happening.
- **"Is there a plot twist you want to use?"** Offer the three strongest surprises found in the documents,
  and say that a twist of their own (an anecdote, a distraction) is welcome.

There may be several villains, each with its own motive: one per loop works well.

Round 3, only if still open: what is at risk for the hero, why now, and **"Is there an old story or a
setting to tell it in?"** (a siege, a heist, a ship, a kitchen), with three suggestions. A setting gives every
loop the same picture to return to. Save it in `brief.json` as `frame`.

Save the answers in `brief.json` as they are given. Then show the plan in a few lines (the loops in order, one
line each: question, expected answer, real answer) and write.

## 4. What may be made up, and what may not

| | May be made up for the telling | Never made up |
|---|---|---|
| Cast | A hero or villain who stands for a kind of person or a force | A real, named person cast as the villain |
| Scenes | A scene that shows how something could happen, told as "picture this" or "imagine" | A scene told as though it happened |
| Stakes | Why it would matter to someone like the hero | A deadline, a loss or a cost the documents do not hold |
| Figures | Nothing | Every number, date, count, name of a system, and finding |
| The twist | How it is revealed; or the whole twist, when it is an anecdote or a distraction, marked as a telling | A made-up surprise presented as a finding of the documents |
| Named products and companies | Nothing | What a real, named product or company does or cannot do: quote a source, or say it without the name |

- **Never make up a cause, or who is to blame.** Who made a thing, why it is there, whose fault it is: if the
  documents do not establish it, the story says nobody recorded it. A made-up scene may show how something
  could happen; it may never say who did it or how it came to be ("somebody built it one afternoon").
- **Do not put it on the listener** ("in your name", "you built these") unless the documents show it is theirs.
  The listener is the hero because they can act, not because they are at fault.
- Everything made up is listed: the cast member is marked `invented` in `brief.json`, and each loop lists what
  it made up under `invented`. `story-notes.md` then says what is real and what is the telling.
- A real-world event used in the script is a fact like any other: save the page that reports it as text under
  `sources/`, and quote it in a fact file. An event that is not saved and quoted is not in the script.
- The story never says more than the document. "Could not be checked" stays "could not be checked"; it is
  never told as "exposed". A limit the document states is said once, plainly, in the story.

## 5. The files, written one at a time

A whole story in one answer is long enough to be cut off. So each piece is its own small file, written as soon
as it is settled, and a script puts the story together. A run that stopped goes on from what is on disk.

- `brief.json`: `title`, `audience`, `kind` and `opening` (section 9), `points` (`problem`, `why_care`, `can_we`, `ask`), `after`, `delivery`,
  `frame` (optional), `terms` (abbreviations this audience uses, such as `AI`), `must`, `must_not`, and `cast`: `hero` and `villain`,
  each `{who, kind, facts, motive}` where `kind` is `real` (with the fact ids it rests on) or `invented`.
- `facts/<id>.json`, one per fact (`F1.json`): `id`, `claim` (one plain sentence), `source` (a file under
  `sources/`), `quote` (copied from that file, never retyped).
- `loops/<nn>.json`, one per loop (`01.json`), one loop per answer: `stakes` (`character`, `at_risk`,
  `urgency`), `question`, `shape` (section 9), `expect`, `twist`, `twist_facts` (the fact ids the twist rests on) or `twist_kind`:
  `telling` (the twist is an anecdote or a distraction, and is listed under `invented`), `rehook` (empty
  only in the last loop), `facts` (every other fact id the script uses), `invented` (a list, may be empty),
  and `script` (the words).
- `story_build.py` then writes `script.txt` (the words only) and `story-notes.md` (the brief, each loop's four
  steps, the facts with their quotes, and what was made up). `check_story.py` must pass.

Write figures in the script as digits (`31`), so the check can hold them to a fact. Small counts of the
story's own ("three things", "the second surprise") are written as words.

## 6. Writing the words

- **Plain words.** No jargon the listener would not use at dinner. An abbreviation is spelled out or replaced
  by what the thing does; the check fails on one that is not in the brief's `terms`. Name a product only when
  the listener knows it.
- **Short.** A few minutes, a few hundred words, unless the person asks for more. There is still no fixed limit.
- **Few numbers.** Three or four in the whole story, each one the listener could repeat to someone else.
  Never read out a table, a percentage with a decimal, or an id.
- Open on the stakes, in the first two sentences. No greeting, no agenda, no "today I want to talk about".
- One idea per sentence. Say a number once, with what it counts.
- Raise the question before the answer, and let a beat pass: a sentence of what people assume.
- Turn on a plain word: "But", "Except", "Here is what the report found."
- End each loop on its re-hook, as a question or an unfinished thought.
- End the story on what the audience should do, from the brief. Not on a question.
- No timing is imposed here. The person reviews and cuts; timing and pacing belong to the delivery step.
- The person's voice: if `~/.claude/story-it/voice.md` exists, read it and write that way. If the
  `/teleprompt-it` skill is installed and has a voice section, follow it for a spoken script.

## 7. Review, edits, and handing over

- Show the script in full, then the list of what was made up, then ask what to change. Their rewrite of a
  line is the line: put it in that loop's file as they wrote it, build and check again.
- If an edit adds a figure no fact holds, say which one and ask for its source. Do not drop it quietly and do
  not keep it unchecked.
- When they are happy and the delivery is spoken, offer to hand it to `/teleprompt-it` if that skill is
  installed: copy `script.txt` into a new talk folder as its script, with the brief, and tell them the command
  to run. That skill sets pace, length and rehearsal. Offer it; never do it unasked.
- The story and its sources stay on this computer. Sending it anywhere (a page, a message, a post) is the
  person's call, asked each time.

## 8. Review the draft against the loop, before showing it

Read the built script as the listener, loop by loop, and answer plainly. Fix what fails in the loop's file,
then build and check again. Tell the person what you found and changed. If they ask for a review, give them
this table for every loop, the weakest point first.

| Step | It holds when | Common failure |
|---|---|---|
| Stakes | In the first two sentences the listener knows whose problem this is (theirs), what they could lose, and why now | "Everyone worries about…": no one in particular, nothing at risk, no clock |
| Big question | One question is open, and nothing answers it for at least a beat | Answered in the next breath; or two questions at once |
| Head fake | A is said as the headline belief; B rests on a fact; the open door is there | The answer is given away in the set-up ("you expect X; it's not"); two twists in one loop, so the second gets no set-up |
| Re-hook | The last line raises a question the listener now wants answered, and the next loop opens by answering it | A flat hand-over ("so how many things…"); a list; a summary |

| Cause and blame | Every "who made it" and "whose fault" in the script rests on a fact, or the script says nobody recorded it | A cause supplied by a scene; the problem laid on the listener |
| Counts | Every big number was broken down first, and the story tells what it is mostly made of | An undivided total that hides that nearly all of it is one thing |

And for the whole story: each loop is needed for one of the four answers; no paragraph reads like a list or a
table; the numbers are few; it ends on what to do, tied back to the headline it overturned.

No story is impossible to stop listening to, and never tell the person this one is. Say which steps hold and
which are weak.

## 9. The same every time, and different every time

What never changes is in sections 0, 1 and 4: the four answers, the three-part head fake, the facts. A story
goes flat when everything else is the same too. Three things keep it from that.

### Shapes of head fake

A head fake turns the listener one of these ways. Save the one each loop uses as its `shape`. A story never
uses the same shape twice (the check fails), so its turns do not all feel alike.

| Shape | The listener expects | The facts show |
|---|---|---|
| `wrong villain` | Someone is doing this to us | Nobody is; it is neglect, habit, or us |
| `wrong size` | The big number is the problem | The number that matters is another one, often what could not be seen |
| `wrong fix` | Something to buy or build | Something to decide, name or stop doing |
| `wrong clock` | It is new, or it can wait | It is old and overdue; or what changed is only the speed |
| `reversal` | The danger is X | The danger is the opposite of X |
| `other` | Anything else | Say which in the loop's `twist` |

Pick the shape from what the documents hold. Never force a fact into a shape.

### How it opens

Save it in `brief.json` as `opening`: `headline` (what everyone has read), `scene` (a moment, told as
"picture this"), `question` (asked of the listener), `number` (one figure, then what it counts),
`confession` (something the teller got wrong), or `other`.

### Do not tell the last story again

Before the plan, run `python3 -I scripts/story_history.py <story>`. It lists what the person's earlier stories
did and prints `AVOID` for anything the last two both did (the opening, the setting, the first head fake's
shape). Do something else, and tell the person in a line: "your last two opened on a headline, so this one
opens on a scene." They can overrule it.

### A playbook for each kind of document

Recognise the kind from the document itself, tell the person which you are using, and save it in `brief.json`
as `kind`. Each playbook is the document's own method in plain words, with where its surprises usually are.
Use a step only where it carries an insight. A document that fits none of them is `other`: use sections 1 and 2.

- **`risk`: a risk assessment or threat model.** The six steps in section 2. Surprises: what was crossed off;
  how much could not be checked; a fix that is a decision and not a purchase.
- **`audit`: an audit or a compliance review.** We agreed what good looks like. We looked at a sample. We
  found where practice differs from the rule. We asked whether it matters. Surprises: the rule everyone
  follows that protects nothing; the gap nobody was asked about; a finding repeated from last time.
- **`financial`: a financial report, budget or forecast.** Where the money came from. Where it went. What
  changed since last time. What that means for next time. Surprises: the small line that grew fastest; the
  saving that cost more elsewhere; the figure that depends on one assumption.
- **`project review`: a post-mortem or lessons learned.** What we set out to do. What happened. Where it
  turned. What we would do again. Surprises: the cause is earlier and duller than the failure; the thing that
  worked was not in the plan; the warning that was given and filed.
- **`vendor`: an assessment of a supplier or a product.** What we rely on them for. What they can reach. What
  has gone wrong for them before. What we would do if they stopped tomorrow. Surprises: the supplier nobody
  chose; access granted once and never reviewed; who they in turn depend on.
