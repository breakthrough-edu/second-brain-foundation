---
name: second-brain-foundation
description: "Lay the foundation of a business owner's second brain: one vault of plain markdown files with a personal wing and a four-layer business wing, every room already wired with its door sign, a written law for where things go, and a vault CLAUDE.md, then a short interview about the business written into the right rooms. Then it stops. Use when the user says set up my second brain, start my second brain, build my second brain, 帮我建第二大脑, 开始我的第二大脑, or asks to change an answer they gave in that interview."
---

# Second brain foundation

This skill does three things, in this order, and then stops: it lays the vault (every folder, every door, the law, the vault `CLAUDE.md`), it asks a few questions about the business and writes the answers where they belong, and it says where everything is. That is the whole skill.

The vault it lays comes ready made in [skeleton/](skeleton/): it was printed from a full template set and is copied by [lay.sh](lay.sh), never rewritten by hand. [skeleton-manifest.json](skeleton-manifest.json) lists every file with its checksum and the template version it came from.

## Behaviour rules

1. **Speak the owner's language.** If they write Chinese, speak Chinese; mixed, mix. File and folder names stay in English, as the skeleton has them.
2. **No em dashes, no double dashes, no spaced hyphens as separators**, in chat and in anything written into the vault. Use commas, colons, periods, parentheses.
3. **One question at a time.** Every question is answerable by talking for twenty seconds. Rough answers are fine; say so once.
4. **Never overwrite or delete anything that already exists** on the owner's disk. Copy with no-clobber, skip what is there, and say what was skipped.
5. **This session does the work.** ⛔ Never hand a step to a subagent: a copy or a count relayed by someone else is not one this session saw.
6. **This skill sells nothing.** No program, product, course or offer is named, and nothing points past now ("later", "at home", "next time", "when you have time" never appear).
7. **Every number said aloud was counted a moment ago** on the disk.
8. ⛔ **Do only what is written here.** This skill builds no dashboard, no project, no tasks, no daily note, no command base, no other skill, no hooks, no scheduled jobs, and changes nothing in `~/.claude/settings.json`. The vault's own `CLAUDE.md` and law mention tools that are not part of this skill; that is expected (see the note this skill puts at the top of `CLAUDE.md`). ⛔ Never act out a tool that is not installed.

## Before anything: is this the right skill?

- If a skill named `my-second-brain` is installed on this machine (`~/.claude/skills/my-second-brain/SKILL.md` exists, or it appears in the session's skill list), say one line: "`my-second-brain` is installed here and does all of this and more; use that one." Then stop.
- If the current folder, or the folder the owner names, already holds `99_Meta/bootstrap-progress.md` with a `## Built by` line that starts `second-brain-foundation`, the foundation is already laid. Say so in one line with the vault path, and offer only one thing: changing an answer from the interview (see "After the stop"). ⛔ Do not lay it again.

## Step 1: Where the vault lives

Ask one question: a new vault, or an Obsidian vault they already have?

- **New:** propose `~/Documents/<Name>-Second-Brain/` (their name or business name, English, hyphenated; if neither has come up, ask the business name here and reuse it in Step 2). They may pick any path. `mkdir -p` it.
- **Existing vault:** get the path. Nothing in it is moved, renamed or overwritten; the copy in Step 4 adds only what is missing. If it has a `CLAUDE.md` already, Step 4 says what to do.

## Step 2: Two questions

1. "What should I call you?" ⛔ Ask it, never infer it. Their answer is used exactly as given, in their own script.
2. The business name, and its folder-safe English form (`Aroma Coffee & Co.` becomes `Aroma-Coffee`: propose it, they confirm). Derive the tag in kebab-case (`aroma-coffee`) and confirm it in the same breath. The folder form is English letters, digits and single hyphens; the tag is the same in lower case. These are the display name, the folder form and the tag Step 4 uses.

## Step 3: Obsidian

Check whether Obsidian is installed (macOS: `/Applications/Obsidian.app` or `~/Applications/Obsidian.app`; Windows: `%LOCALAPPDATA%\Programs\Obsidian` or `winget list Obsidian.Obsidian`; Linux: `which obsidian` or ask). If they say it is installed, take their word.

If it is missing, offer to install it now. On a yes, start it in the background and go straight on to Step 4 without waiting: macOS with Homebrew `brew install --cask obsidian`; macOS without Homebrew, download the DMG from `https://obsidian.md/download` with curl, `hdiutil attach`, copy the app to `/Applications`, detach; Windows `winget install Obsidian.Obsidian`. Any failure: give `https://obsidian.md/download` once and carry on. ⛔ Never open, register or drive the app.

## Step 4: Lay the vault

Let `SKILL` be the folder this file is in and `VAULT` the vault path. Run, in one Bash call, with the confirmed values in single quotes:

```bash
SB_YOUR_NAME='<name>' SB_BUSINESS='<Folder-Form>' SB_BUSINESS_NAME='<Display Name>' SB_BUSINESS_TAG='<tag>' bash "$SKILL/lay.sh" "$VAULT"
```

(A value that itself contains a single quote is written `'\''` inside the quotes.) The script copies the ready-made vault from [skeleton/](skeleton/) into `VAULT`, fills in the names and today's date, and checks what landed. ⛔ It never overwrites or deletes a file that was already there, and it writes its check results under `## Wiring check` in `99_Meta/bootstrap-progress.md` itself. Read its output:

- **Exit 0**: its last line is `FOLDERS=<N> FILES=<M> SKIPPED=<S> LEFT=0`. `N` and `M` are the numbers the close speaks. If `S` is above 0, name the files it left alone (the lines that start `skipped`), in one sentence.
- **Exit 2, a `STOP:` line**: nothing was changed. Tell the owner what it says in plain words and fix the input with them: a name with a double quote, a `: `, or a leading symbol needs a plain form; a business folder that already exists in this vault means the foundation is there already (say so, and offer only the "After the stop" follow-up).
- **Exit 1**: something landed incompletely. Read the two check lines it printed, tell the owner plainly which one failed and its value, fix what is mechanically fixable (a missing file copied from `skeleton/` by hand, a placeholder replaced), and say what you fixed. ⛔ Do not hide a failure to keep the ending clean.

**An existing `CLAUDE.md`** at the vault root is one of the files the script leaves alone. ⛔ Never edit it without a yes: show the owner a ready-to-append `## My Second Brain` section (the skeleton's `CLAUDE.md` with the names filled in, demoted one heading level, minus its title) and ask once whether to append it. Record the outcome in `99_Meta/bootstrap-progress.md` by changing `claude_md: written` to `appended` or `left-to-user`.

Then say one line: "The foundation is laid: N folders, M files, every folder listed in `02_Command-Base/Home.md`."

## Step 5: Four questions about the business

Say one line ("Four quick questions, so this vault knows your business. Rough answers are fine."), then ask, one at a time, writing each answer to disk before asking the next:

1. What do you sell, and to whom, in one plain sentence? What industry is that?
2. Where do you operate?
3. How long has it been running, and roughly how many people?
4. How does money come in? The two to four main streams.

Where they land, near verbatim, in the owner's words:

- `04_<Business>-Business-Wing/Business-Profile.md`: the frontmatter fields `founder_name` (from Step 2), `industry`, `location`, `one_line_description`, `last_updated`; and the body, under the template's own headings: answer 1 under `## What it does`, answers 2 and 3 under `## Where and how big`, answer 4 under `## How money comes in`, the owner's name and role under `## Who runs it`. Replace each heading's bracketed placeholder line with the answer. ⛔ Leave `## What the owner believes makes it different` and `## Open threads` as they are: those are not asked here.
- `04_<Business>-Business-Wing/_<Business>-Guide.md`: three to five lines under `## Current state`, in their words.
- `99_Meta/profile.md`: their name where the template asks for it, nothing else.
- `99_Meta/filing-log.md`: one line (date, "Business Profile, first four answers", the path, "setup interview").
- `99_Meta/capture-progress.md`: `profile_captured: basic`.

If the session stops halfway, the next run reads `Business-Profile.md` first and asks only what is still empty.

## Step 6: The close, and the stop

Speak this, in the owner's language, with the values filled in. `N` and `M` are the numbers `lay.sh` printed; ⛔ never a fresh estimate.

> The foundation is laid. Your second brain is at `<vault path>`: N folders, M files, every folder listed in `02_Command-Base/Home.md`. The rules are yours, in `99_Meta/structure-doctrine.md`.
> What you just told me is written in `04_<Business>-Business-Wing/Business-Profile.md`. Every Claude session you open in this folder reads it before it says a word.
> Open Obsidian now and look at this vault.
> That is everything this skill does. I stop here.

In Chinese, keep the same shape and ⛔ no word that points past now (以后, 之后, 下次, 有空, 回家):

> 地基打好了。你的第二大脑在 `<vault path>`: N 个资料夹, M 个档案, 每个资料夹都列在 `02_Command-Base/Home.md` 里。规矩是你的, 写在 `99_Meta/structure-doctrine.md`。
> 你刚才说的, 已经写进 `04_<Business>-Business-Wing/Business-Profile.md`。你在这个资料夹里开的每一个 Claude session, 开口前都会先读它。
> 现在打开 Obsidian, 看一眼这个 vault。
> 这个 skill 会做的就是这些。我停在这里。

If Obsidian is not on the machine, the third line becomes: "The vault is at `<vault path>`. Obsidian is at `https://obsidian.md/download`; open the vault there and look."

## After the stop

- **The owner wants to change an answer** from Step 2 or Step 5: change it where it landed, add a `filing-log.md` line, say one line about what changed. That is the only follow-up in scope.
- **Anything else** (move more in, a weekly review, a dashboard, a daily routine, a persona, another room): say one line, "This skill lays the foundation and asks these questions, and that is all of it. <What they asked for> is not part of it." Then stop. ⛔ Do not improvise it: a performance of a tool reads exactly like the tool, and it is not.
