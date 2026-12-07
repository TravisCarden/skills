---
name: session-checkpoint
description: "Recommend whether to continue, drop tool output, compact, or start fresh, and which model tier and effort fit the remaining work. Use when asked, when new evidence breaks the reliability of the current plan, or at task completion when a known next task or context problem warrants a transition."
user-invocable: true
---

# Session Checkpoint

Judge whether the remaining work needs a session, model, or effort change, from the conversation and runtime context rather than a fresh audit. Repository rules and required verification stay in force.

## When to stop

- Invoking the skill requests an assessment, not work. Execute only when the user asks in ordinary language to proceed or finish, and only work the conversation already authorizes; ask for whatever is missing. A request to assess only wins.
- While executing, keep going in the same turn. Pause only for a decision that materially changes total cost or reliability, and say what it buys. A finished phase, a recoverable mistake, or a continue verdict is not a stop.
- Internal checks stay silent unless the user must decide. At task completion, append a checkpoint only for a known next task or a concrete context problem.
- The user performs transitions: settings, pruning, compaction, and new sessions. The one exception is a recommended handoff, which you write when the user asks to proceed.

## Session

- **Continue** while the context still helps; session length alone is no reason to reset.
- **Drop tool output** when disposable bulky output fills an otherwise reliable context and essential evidence survives or can be recovered. Read [pruning.md](pruning.md) to decide whether pruning is available.
- **Compact** when space is short and a summary can carry the reliable state, or when pruning is unavailable or frees too little.
- **Start fresh** when stale assumptions, unrelated work, or repeated corrections make the context unreliable; pruning and compaction cannot fix that.
- On pushback, change the verdict only for a new fact or a flaw in your reasoning that you can name.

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

## Handoff

Essential state is the goal, unfinished changes, decisions, verification results, blockers, and the exact next action. Prefer existing records; recommend a handoff only when they plus a one-paragraph starter prompt cannot carry it. When the user asks to proceed, write the handoff to a file where the repository keeps such notes, or another stated path, and give the path. In an assessment-only checkpoint, offer to write it. Mark unverified work as unverified.

## Output

With no material decision, give one line: `continue as-is: no pruning, no compaction` · the model and effort (`keep current` when unknown, `(no change)` when both are known). Name the source of a stated current setting, runtime or user, so a stale value shows.

For a material decision, give these bullets with nothing around them, appended after the final response at task completion:

- **Session:** exactly one of `continue as-is: no pruning, no compaction`, `drop tool output, then continue`, `compact, then continue`, `start fresh`, or `start fresh with handoff`. Choose the handoff form only when existing records cannot carry the essential state.
- **Model / effort:** the value alone, such as `Sol / high`, `keep current`, or selection needed with the target tier. Add the source of known current settings, such as `(no change; runtime)`. Nothing else: no commentary, and no remarks about the current settings being unknown. Explanations go in Reason.
- **Reason:** one sentence with the concrete benefit or risk.
- **Do next:** the user's actions, numbered when there are several.

If the next task is unknown, ask for it in an explicit checkpoint; in an internal check, stay silent unless a context problem needs a transition.

For `compact, then continue`, add **Compaction focus** in a fenced `text` block for the user to pass to the compact command: what the summary must keep and the exact next action. If dropping tool output might free enough room and its availability is unknown, add one line suggesting it first.

For start fresh, add **Starter prompt** in a fenced `text` block: one paragraph with the goal, the records to read, and the exact next action. With a handoff, the prompt is one line: read the handoff at its path, then take the next action; until the handoff is written, Do next asks the user to tell you to write it, and the prompt waits for its path.
