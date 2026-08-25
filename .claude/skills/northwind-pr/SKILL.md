---
name: northwind-pr
description: Write a pull request description in the Northwind Payments team format. Use when a branch is finished and needs a PR description, or when the user asks to draft, write, or open a PR for the current branch.
---

# northwind-pr

Write the pull request description for the work on this branch, in the format this team requires.

The description is read before the diff. It is the reviewer's only account of intent, and the only place a limitation gets stated before someone else discovers it.

## Order of work

Read first, write second. Do not draft any section until all three sources below have been read.

### 1. Read the branch

```bash
git diff main...HEAD --stat
git diff main...HEAD
git log main..HEAD --oneline
```

The `--stat` tells you the shape; the full diff tells you what the app can now do. The log tells you how the work was sequenced and whether anything was reverted or reworked along the way.

### 2. Read the ticket

Find the ticket in `docs/tickets/` matching the ticket ID in the branch name. Read its acceptance criteria verbatim — you will be copying the checkboxes, not paraphrasing them.

If `docs/epics/` holds a plan for this ticket, read it too, and note where the build departed from it.

### 3. Establish what was actually verified

Before writing the verification section, determine what was really run in this session or is recorded in the branch:

- Test runs and their actual output lines
- Type checks, lint runs, builds
- Anything exercised in the browser, and what appeared on screen

If a check has not been run and it belongs in the description, run it now and use the real output. If it cannot be run, the section says so.

## The format

Write the description to a file so it can be passed to `gh pr create --body-file`.

### Title

```
<TICKET-ID>: <what it does>
```

Lowercase after the colon, present tense, describes the behavior — `NWP-101: add CSV export options to the payments table`. Not the implementation, not the file names.

### What changed

One paragraph, plain language. What can the app do now that it could not do before, and for whom.

Not a file list. The diff is already a file list, and repeating it tells the reviewer nothing they cannot see.

> Ops can now export the payments table with a date range and a status filter applied, instead of always getting the full unfiltered set.

### How I verified it

The commands actually run, with what they actually printed.

```
npm test — 47 passing, 0 failing, including 6 new cases in src/lib/csv.test.ts
npx tsc --noEmit — clean
```

For anything checked in a browser: the route, what was clicked, and what appeared.

"Tests pass" is not evidence. A command and its output is evidence.

### Acceptance criteria

The ticket's checkboxes, copied across and ticked honestly.

- `- [x]` — met, and the code that meets it exists
- `- [ ]` — not met, with a one-line note on why
- Partial — tick it or not, then state plainly which half is done and which is not

### Deliberately not done

Everything out of scope, deferred, or left for a follow-up. Stretch goals not attempted. A test that was meant to be written. A rough edge that is known.

This section is never empty. If nothing was deliberately left out, say what was considered and rejected, and why.

## Rules

- **Never claim a verification step that was not run.** Not a test, not a browser check, not a type check. If it was not run, either run it now or write that it was not run. There is no third option, and no phrasing that makes an unrun check acceptable.
- **Never tick a criterion you have not traced to code.** Intent is not completion. An unmet criterion stated plainly costs less than one the reviewer discovers.
- **Plain language.** "Ops can filter the export by date" beats "implemented export filtering functionality".
- **No file lists in prose.** The diff covers that.
- **Scannable.** Short paragraphs, real bullets.
- **No emoji, no filler, no summary of the summary.**

## Finishing

Print the finished description in full. Then offer to open the PR:

```bash
gh pr create --title "<TICKET-ID>: <what it does>" --body-file <file>
```

Ask before running it. Opening a pull request is the user's call.
