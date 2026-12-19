---
name: session-checkpoint
description: "Use when asked, when new evidence breaks the reliability of the current plan, or at task completion when a known next task or context problem warrants a transition. Recommend whether to keep, prune, compact, rewind, or replace context; whether to fork or delegate; and which model and effort fit the work."
user-invocable: true
---

# Session Checkpoint

Judge whether the remaining work needs a session, model, or effort change, from the conversation and runtime context rather than a fresh audit. Repository rules and required verification stay in force.

## When to stop

- Invoking the skill requests an assessment, not work. Execute only when the user asks in ordinary language to proceed or finish, and only work the conversation already authorizes; ask for whatever is missing. A request to assess only wins.
- While executing, keep going in the same turn. Pause only for a decision that materially changes total cost or reliability, and say what it buys. A finished phase, a recoverable mistake, or a continue verdict is not a stop.
- Internal checks stay silent unless the user must decide. At task completion, append a checkpoint only for a known next task or a concrete context problem.
- The user changes settings, prunes, compacts, rewinds, or starts fresh. When asked to proceed, write a recommended handoff or start an authorized fork or subagent only if the runtime exposes that action to you. Don't pause authorized work for an optional detour.

## Session

- **Continue** while the context still helps; session length alone is no reason to reset.
- **Drop tool output** when disposable bulky output fills an otherwise reliable context and essential evidence survives or can be recovered. Read [pruning.md](pruning.md) to decide whether pruning is available.
- **Compact** when space is short and a summary can carry the reliable state, or when pruning is unavailable or frees too little.
- **Rewind** when a specific recent turn introduced unreliable assumptions and the earlier context is sound. Name the turn and what to carry forward. Prefer conversation-only rewind; don't assume it restores files or running processes. If unavailable, compact when a focused summary can preserve reliable state; otherwise start fresh.
- **Start fresh** when unreliable context cannot be recovered by rewinding or summarizing.
- On pushback, change the verdict only for a new fact or a flaw in your reasoning that you can name.

For worthwhile side work or competing approaches, **fork** when a short brief cannot carry the needed context; **dispatch a subagent** when it can. If a fork is unavailable, use a separate session with the essential state if it can be transferred; otherwise defer the side work. Verify fork, rewind, and dispatch capabilities from runtime evidence as in [pruning.md](pruning.md).

Use separate worktrees or equivalent isolation for concurrent edits; a conversation fork does not isolate files. Check whether needed uncommitted changes and live state are accessible before switching or branching.

## Model and effort

Know the current model, vendor, and effort from runtime metadata first. Use the user's statement only for values the runtime does not supply, since a model can change without a visible sign. Otherwise they are unknown.

Choose tier and effort (low, medium, or high) for the remaining work, not the hardest earlier task:

| Tier | Use for |
|---|---|
| Strongest | A concrete reason Strong is insufficient |
| Strong | Difficult diagnosis, ambiguous design, safety-critical judgment |
| Standard | Bounded implementation with clear acceptance criteria |
| Light | Mechanical edits and data collection |

Take model names from a user mapping (in the conversation or loaded agent instructions), else a runtime mapping, else the defaults in [vendor-reference.md](vendor-reference.md). A supplied mapping replaces the defaults entirely; its unmapped tiers have no model. Name the model in a recommendation; if a needed tier has none, ask which model to use. Prefer the current vendor unless availability, user preference, or clear benefit says otherwise.

Keep an adequate setup unless evidence shows a material net saving over the whole remaining work, counting retries, rework, rebuilding context, later upgrades, and lost prompt cache. Model or vendor switches, pruning, compaction, and on some providers effort changes discard the cache once; when that could decide the verdict, check the serving provider in [vendor-reference.md](vendor-reference.md), and if the provider is unknown, answer per provider and ask which one it is. Never invent availability, prices, or measurements.

Compare a cheaper subagent for bounded work against switching the main session, including briefing and integration costs. Don't assume a fork or rewind reuses the prompt cache.

## Handoff

Essential state is the goal, unfinished changes, decisions, verification results, blockers, and the exact next action. Prefer existing records; recommend a handoff only when they plus a one-paragraph starter prompt cannot carry it. When the user asks to proceed, write the handoff to a file where the repository keeps such notes, or another stated path, and give the path. In an assessment-only checkpoint, offer to write it. Mark unverified work as unverified.

## Output

With no material decision, give one line: `continue as-is: no pruning, no compaction` · the model and effort (`keep current` when unknown, `(no change)` when both are known). In either output format, label stated current settings `reported by runtime` or `from your message`; label each value separately if their sources differ.

For a material decision, give these bullets with nothing around them, appended after the final response at task completion:

- **Session:** exactly one of `continue as-is: no pruning, no compaction`, `drop tool output, then continue`, `compact, then continue`, `rewind to <turn>, then continue`, `start fresh`, or `start fresh with handoff`. Choose the handoff form only when existing records cannot carry the essential state.
- **Model / effort:** the value alone, such as `Sol / high`, `keep current`, or selection needed with the target tier. Include the source of stated current settings. Put explanations in Reason.
- **Branching:** only when recommending a fork or subagent. Name which, what it should return, and where to resume if the main task is parked.
- **Reason:** one sentence with the concrete benefit or risk.
- **Do next:** say who takes each action. If the user must act and then prompt you, give the exact message to send and say whether to send it here or in the new session. Identify that message as your cue to resume, not an instruction to do the work themselves. If you can continue authorized work now, do it without asking for another message. Put multiple actions in a numbered list.

If the next task is unknown, ask for it in an explicit checkpoint; in an internal check, stay silent unless a context problem needs a transition.

For `compact, then continue`, add **Compaction focus** in a fenced `text` block for the user to pass to the compact command: what the summary must keep and the exact next action. If dropping tool output might free enough room and its availability is unknown, add one line suggesting it first.

For start fresh, add **Starter prompt** in a fenced `text` block: one paragraph with the goal, the records to read, and the exact next action. With a handoff, the prompt is one line: read the handoff at its path, then take the next action; until the handoff is written, Do next asks the user to tell you to write it, and the prompt waits for its path.
