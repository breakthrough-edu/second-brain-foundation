---
type: sop
lane:
owner:
last_verified:
playbook:
tags: []
---

# <What this process achieves>

## When this runs

**Trigger**: <the event that starts it>
**Finished when**: <the test that says it is done>

| # | Step | R | A | C | I | Done looks like | Read first |
|---|---|---|---|---|---|---|---|
| 1 |  |  |  |  |  |  |  |
| 2 |  |  |  |  |  |  |  |

| Gap today | Noticed only when |
|---|---|
|  |  |

The step table above is the Before: how the work is done today, and what staff follow until something lands. The After below is the decided new way; `## Data flow` and `## Records` belong to its steps. The day something lands (a machine is installed, or people really work the new way), the matching Before step is rewritten to read exactly as its After step.

## After

| # | Step | R | A | C | I | Done looks like | Read first |
|---|---|---|---|---|---|---|---|
| 1 |  |  |  |  |  |  |  |
| 2 |  |  |  |  |  |  |  |

## Data flow

| Step | Hand | Writes | Reads | Class |
|---|---|---|---|---|
|  |  |  |  |  |

## Records

| Record | Born in | Reaches the Data Hub by |
|---|---|---|
|  |  |  |

## Only the owner can do

(one line per step, tagged authority / skill / access. Empty is a finding, not a gap.)

## Special cases

(branches that are real but do not belong in the main line)

## Known unresolved

(raised, not settled. Kept on purpose so the next reader sees it too.)

## Company layer

| Question | For | Answer |
|---|---|---|
|  |  |  |

(with a vault only: the company's answers that have no other home in this note, and one Lark automation recipe per step with someone to inform)

## Attachments

(the swimlane and any blank forms live in the folder next to this note)

<!--
How to fill this in (only what §8 of the structure doctrine does not already say)

Filename is the process name, plain, flat in the SOP folder this note sits in (with a vault that
is the wing's SOP floor; the doctrine's floor map, not this comment, says where that is). The
swimlane HTML lives in `<Process-Name>/` next to it: this note is the address, that folder is its
closet.

lane: multi-value, from the closed list deliver / grow / run / build. A process that serves a
  named customer is deliver; if it would still exist with zero growth, it is run. Leave empty
  only when this vault has no lane model.
owner: the one person who answers for the whole process. This is the A of every row unless a
  row says otherwise, which is why the table does not repeat it.
last_verified: the date someone actually walked the process and confirmed the steps still match
  reality. Not the date this file was edited. A stale date is information; a date bumped by an
  edit is a lie. The day this note is first written IS a real first verification, because the
  owner just walked the whole process out loud in the session that produced it, so put that
  date in rather than leaving the key empty.
playbook: optional. Link it when a step needs a judgment call rather than an instruction.

Every step needs a verb and something visible in the Done column. If a row's Done column is
empty, that row is not a step yet.
The Before (the table under When this runs) is always today. The After is the decided new way;
an After step that does not change is the Before step word for word. Data flow and Records
belong to the After's steps (closed vocabulary in the skill's references/data-flow.md); whether
a machine is built lives in the registry, never here. The day something lands, the Before step
is rewritten to read exactly as its After step.
Without a vault the After changes only steps and who does them, Data flow has no Hand column,
Records has no third column, and the sentence under the step table is the no-vault one in
data-flow.md section 1.
An SOP written before Read first, After, Data flow and Records existed is still a valid SOP:
nothing in it has to change, and the scripts read it as steps only.
Company layer: with a vault only, filled at stage 6 by the skill's references/data-flow.md
  section 8. Question is one of: Stand-in and overdue hours (For: After step N), Watcher stand-in
  and overdue hours (For: the Watcher), Data Owner (For: the record), Pipe how often (For: the
  record), Gate bot group (For: the Gate bot), Who maintains (For: this SOP), Notice (For: After
  step N; the Answer is the Lark automation recipe). Answer is the answer, or `ask when going
  organization`, or `not needed`, or `proposal: <answer>` in a vault that joined a company. A
  question whose answer has a home elsewhere (the approver is the step's A, a person's Lark and
  Company role lines on their page, who may see as audience:) gets a row here only while it reads
  `ask when going organization` or `not needed` (Lark and role, For: the person; Who may see, For:
  this SOP). Leave the section out without a vault, and when no question applied.
Only the owner can do: an empty section means every step has a backup. That is the good outcome,
so write "None" rather than leaving it blank, or the next reader will think it was skipped.
-->
