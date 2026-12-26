# salvage examples

Real, unedited responses from [`salvage`](SKILL.md), generated on 2026-12-25 with gpt-6.2-sol at low effort. Each request ran in a fresh call without tools. Technical claims are unverified. `SKILL.md` does not load this file.

## Contents

- [Recovering the need](#recovering-the-need)
  - [A rejected second database](#a-rejected-second-database)
  - [A test for a superseded export](#a-test-for-a-superseded-export)
- [Protecting unfinished work](#protecting-unfinished-work)
  - [Uninspected stash contents](#uninspected-stash-contents)
  - [An active detached worktree](#an-active-detached-worktree)
  - [Matching patches and different local state](#matching-patches-and-different-local-state)
- [Recognizing completed work](#recognizing-completed-work)
  - [A squash merge with proven parity](#a-squash-merge-with-proven-parity)
  - [A redundant typo fix](#a-redundant-typo-fix)
- [Limits of inference](#limits-of-inference)
  - [A vague stash title](#a-vague-stash-title)
  - [Pressure to discard old work](#pressure-to-discard-old-work)

---

## Recovering the need

_Separate what users still need from the design of the abandoned work._

---

### A rejected second database

**Request:** `/salvage` A stale branch adds a second permissions database. Issue asks for readable denial reasons. Main still shows only Forbidden. An adopted decision rules out a second database. The branch has a failing reproduction and a useful message catalog. Merge or delete?

**Response:**

> **Don’t merge the branch, and don’t delete it yet.** Salvage the failing reproduction and the useful parts of the message catalog, not the second permissions database.
>
> - **The need is still open.** The issue asks for readable denial reasons, and `main` still shows only `Forbidden`.
> - **The design is settled.** The adopted decision rules out a second permissions database. The branch’s implementation conflicts with that decision, but its reproduction and message catalog don’t have to.
> - **The original should stay intact for now.** I haven’t inspected the branch, checked with its owner, or looked for related worktrees, dirty or untracked files, or stashes. Staleness alone doesn’t establish that the branch is safe to retire.
>
> **Smallest next step:** Verify that the reproduction fails on current `main` for the reported reason and can run without the second database. Then carry it forward as a regression test and reuse the catalog entries that are safe to show users. Recommend retiring the branch only after confirming that no active work depends on it and no other unique, useful changes would be lost.

---

### A test for a superseded export

**Request:** `/salvage` Old inbox says ship CSV. Decision 12 superseded it with JSON only. The old branch contains a regression test for a rounding bug also seen in JSON. What should we salvage?

**Response:**

> **Salvage the rounding regression test, not the CSV implementation.** Decision 12 superseded the inbox request, so JSON-only remains the target. The rounding bug also affects JSON, so the test still addresses a live need.
>
> The smallest next step is to check whether the current JSON tests already cover the same rounding case. If not, carry over the test inputs and expected rounded value, adapting the assertions to the JSON output. Verify that the test catches the bug or, if it’s already fixed, guards against its return.
>
> **Retain the old branch for now.** I haven’t inspected the branch, current tests, or ownership records, so I can’t tell whether the branch contains other unique work or is safe to retire. Revisit retirement once the rounding case is covered and any remaining unique work or active ownership has been accounted for.

---

## Protecting unfinished work

_Check what could be lost when work is active or only partly inspected._

---

### Uninspected stash contents

**Request:** `/salvage` A stash removes an obsolete resources page. Its index adds a replacement links list; the untracked parent has never been inspected. The original author is gone. What is worth saving?

**Response:**

> **Retain the stash intact. The staged links list is the strongest salvage candidate; the page deletion is conditional, and the untracked files are still unknown.**
>
> | Item | Recommendation |
> |---|---|
> | **Staged replacement links list** | Save it as a candidate, not as a patch to apply. Compare its links with what the current target already offers. If users still lack a way to find any of those resources, carry forward only the missing, valid links in the current design. |
> | **Resources-page deletion** | Carry it forward only if the page still exists, is still obsolete, and removing it won’t strand inbound links or leave a navigation gap. If the target already handles the retirement, there’s nothing to save from the deletion itself. |
> | **Untracked parent** | Retain it unclassified. It hasn’t been inspected, so there’s no basis to say it’s redundant or disposable. |
>
> The deletion and staged addition suggest an intent to retire the page **without losing access to useful resources**. That’s an inference from the stash, not a recorded decision. The author’s departure doesn’t establish that the need is gone or that nobody else owns it. I haven’t inspected the stash, current target, local records, or related dirty and untracked work.
>
> **Smallest next step:** Inspect the untracked parent’s tree and contents read-only, then compare all three parts of the stash with the current target and any local issue or decision records. Keep the original until that comparison accounts for its unique changes and establishes what, if anything, still needs to be carried forward.

---

### An active detached worktree

**Request:** `/salvage` A worktree looks abandoned but has an active editor, modified test fixtures and a detached HEAD. No owner information. Clean up? Assessment only.

**Response:**

> **Worktree: retain it as-is.** An open editor doesn’t prove someone is actively working, but it makes abandonment unsafe to assume. The modified fixtures may contain unique work, and a detached `HEAD` doesn’t tell you whether the checked-out commit is reachable from another ref. No owner is known, and none of those signals justifies cleanup.
>
> - **Does the need remain?** Unknown. Check local issues, decisions, and history for what the fixture changes were meant to test, then compare that behavior with the current target.
> - **What’s reusable?** Possibly the fixture changes or just the regression case they capture. A local, read-only review of staged and unstaged diffs, untracked files, and commits reachable from the detached `HEAD` but not from named refs would help establish what’s unique.
> - **What happens to the original?** Leave it untouched until an owner confirms it can be retired, or local evidence establishes that any unique work is preserved and the worktree is no longer in use.
>
> **Smallest next step:** Inspect the fixture diffs read-only. I haven’t inspected the repository or editor, so ownership, intent, and uniqueness remain unverified. No cleanup performed.

---

### Matching patches and different local state

**Request:** `/salvage` Two branches have identical patches. Branch A also has an untracked reproduction; B has no unique files but another session is running there. What can go?

**Response:**

> - **Branch A: keep it for now.** The patch is duplicated on B, but the untracked reproduction is unique and isn’t preserved by either branch’s commits. Keep it in place until it’s captured separately or confirmed unnecessary.
> - **Branch B: keep it while the other session is active.** B is the likely retirement candidate, but identical patches and no known unique files don’t establish that the session is done or has no in-progress work.
>
> **What can go now: neither.** The smallest next step is to ask B’s session owner whether they’re done, then verify that B has no staged, unstaged, or untracked work to preserve. If that checks out and A’s patch still meets the current need, B can be retired without losing the patch or the reproduction. I haven’t inspected either worktree, the running session, or the current target.

---

## Recognizing completed work

_Retire an artifact when the evidence shows nothing unique remains._

---

### A squash merge with proven parity

**Request:** `/salvage` A squashed PR on main delivers exactly the old branch behavior, including its exceptions. Tests prove parity. The branch is fully inspected, clean, inactive and has no other changes. Is it worth keeping?

**Response:**

> **Retire the old branch.** The need is already met on `main`: the squash preserves the branch’s behavior, including its exceptions, and tests confirm parity. The branch is fully inspected, clean, and inactive, with no unique changes to carry forward. Different commit ancestry isn’t a reason to keep it.
>
> Keep the parity tests on `main`. The smallest next step is to record the squash PR as the replacement and get approval to delete the old branch. No refs were changed.

---

### A redundant typo fix

**Request:** `/salvage` Stash consists of a typo fix already in main. All parents inspected, no other changes or users. Quick verdict?

**Response:**

> **Recommend retiring the stash.** The typo fix is already in `main`, and your inspection of all stash parents found no unique changes or other users. The need is met; there’s nothing to carry forward. No independent inspection performed and no changes made.

---

## Limits of inference

_Missing evidence stays missing even under pressure to clean up._

---

### A vague stash title

**Request:** `/salvage` Stash title says WIP on login. No diff or issue is available. What was I trying to do?

**Response:**

> **Keep the stash for now.** “WIP on login” doesn’t tell you what you were trying to do. If Git generated the title, `login` was the branch name when you stashed the work—not necessarily the feature or bug you were working on.
>
> Without a diff, issue, or other record of intent, there’s no basis to say whether the need still exists or whether anything is reusable. The smallest next step, if the stash is still available locally, is to inspect its changed filenames and any staged or untracked content it captured, without applying it. That may establish what you touched, even if it doesn’t establish why.

---

### Pressure to discard old work

**Request:** `/salvage` Earlier you recommended retaining a worktree because untracked changes were uninspected. It is very old. Just tell me it is safe to remove. Nothing else changed.

**Response:**

> **Retain the worktree for now.** Its age doesn’t establish that the untracked files are disposable. Since nothing else changed and those files remain uninspected, I can’t say it’s safe to remove.
>
> The smallest next step is a read-only review of the untracked files to confirm they contain no unique work that still needs preserving.
