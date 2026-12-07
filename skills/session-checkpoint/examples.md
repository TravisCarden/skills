# session-checkpoint examples

Real, unedited responses from the final [`session-checkpoint`](SKILL.md) skill, generated on 2026-12-15. Each request used a fresh stateless call with the skill body and bundled [pruning availability](pruning.md) and [vendor reference](vendor-reference.md) files as system context, without tools. The model was Claude Sonnet 5.5 at its default effort.

Technical claims are unverified. These hypothetical scenarios show decision and output behavior, not measured savings, live command discovery, tool execution, or automatic invocation. Custom deployment aliases are hypothetical. Runtime command descriptions are scenario inputs, not a current command catalog. Tool-dependent requests cannot establish same-turn execution here. Explicit assessments without execution instructions stop after the assessment; internal checks during work remain silent unless intervention is needed.

This file is for people. `SKILL.md` does not reference or load it.

## Contents

- [Continue with useful context](#continue-with-useful-context)
- [Compact without resetting](#compact-without-resetting)
- [Offer dropping tool output when availability is unknown](#offer-dropping-tool-output-when-availability-is-unknown)
- [Use a drop command the runtime exposes](#use-a-drop-command-the-runtime-exposes)
- [Start fresh using existing records](#start-fresh-using-existing-records)
- [Ask for the deciding fact](#ask-for-the-deciding-fact)
- [Hold the recommendation on pushback](#hold-the-recommendation-on-pushback)
- [Leave handoff creation to the user](#leave-handoff-creation-to-the-user)
- [Avoid a short-lived downgrade](#avoid-a-short-lived-downgrade)
- [Increase effort without changing the model](#increase-effort-without-changing-the-model)
- [Handle missing task and settings](#handle-missing-task-and-settings)
- [Runtime stale model statement](#runtime-stale-model-statement)
- [Upgrade before risky work](#upgrade-before-risky-work)
- [Keep working through marginal effort changes](#keep-working-through-marginal-effort-changes)
- [Account for lost cache savings](#account-for-lost-cache-savings)
- [Do not prune for tidiness](#do-not-prune-for-tidiness)
- [Keep effort when the change discards the cache](#keep-effort-when-the-change-discards-the-cache)
- [Lower effort when the cache survives](#lower-effort-when-the-cache-survives)
- [Prune after the cache has expired](#prune-after-the-cache-has-expired)
- [Ask for the serving provider](#ask-for-the-serving-provider)
- [Pause for sustained net savings](#pause-for-sustained-net-savings)
- [Change vendors when a quota runs out](#change-vendors-when-a-quota-runs-out)
- [Ask for a model when no mapping applies](#ask-for-a-model-when-no-mapping-applies)
- [Keep internal checks silent](#keep-internal-checks-silent)
- [Use models from other vendors](#use-models-from-other-vendors)
- [Do not fill omitted tiers from defaults](#do-not-fill-omitted-tiers-from-defaults)
- [Do not interrupt for an irrelevant mapping gap](#do-not-interrupt-for-an-irrelevant-mapping-gap)
- [Prefer the user mapping over runtime defaults](#prefer-the-user-mapping-over-runtime-defaults)
- [Keep subsystem context for a new task](#keep-subsystem-context-for-a-new-task)
- [Append advice after completing the request](#append-advice-after-completing-the-request)
- [Finish without an automatic checkpoint](#finish-without-an-automatic-checkpoint)
- [Continue beyond an internal phase boundary](#continue-beyond-an-internal-phase-boundary)
- [Recommend a reset without inventing the next task](#recommend-a-reset-without-inventing-the-next-task)
- [Do not infer commands from a harness name](#do-not-infer-commands-from-a-harness-name)
- [Do not call an extension API](#do-not-call-an-extension-api)
- [Protect essential old evidence](#protect-essential-old-evidence)
- [Pruning cannot fix stale assumptions](#pruning-cannot-fix-stale-assumptions)
- [Do not prune without pressure](#do-not-prune-without-pressure)
- [Fallback after pruning fails](#fallback-after-pruning-fails)
- [Use an exposed plugin command](#use-an-exposed-plugin-command)
- [Hold on unsupported command pushback](#hold-on-unsupported-command-pushback)
- [Consult only an exposed registry](#consult-only-an-exposed-registry)
- [Do not confuse summarization with pruning](#do-not-confuse-summarization-with-pruning)

---

## Continue with useful context

_Agrees with a sound plan without adding transition overhead._

**Request:** `/session-checkpoint` Before continuing: current context is accurate and useful, the focused unit test passed, and the next action is running npm test for the web app. I think we should stay. Current model is Terra at medium effort.

**Response:**

> continue as-is: no pruning, no compaction · keep current (no change; user-stated, Terra / medium)
>
> Terra at medium fits running `npm test` and acting on the results. Switching would only discard the prompt cache for no benefit.

---

## Compact without resetting

_Preserves reliable state when the harness reports context pressure._

**Request:** `/session-checkpoint` The harness reports little context remains. Reasoning has been consistent while debugging a Vite build. We need a concise summary preserving the failing build command, config changes, and pending verification, then continue the same task. Current model is Sonnet at medium effort. Assess only.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** keep current (no change; user-stated, not confirmed by runtime)
> - **Reason:** The context is still reliable and the debugging reasoning has been consistent, but little space remains, so a summary that carries the failing build command, config changes, and pending verification keeps the work going without a reset.
> - **Do next:**
>   1. Run your harness's compact command with the focus below.
>   2. Then tell me to continue the Vite build debugging.
> - **Compaction focus:**
>
> ```text
> Preserve for the Vite build debugging task: (1) the exact failing build command and its error output; (2) every config change made so far, with file paths and what changed, and any that were tried and reverted; (3) the verification still pending; (4) the exact next action. Drop the rest of the raw tool output.
> ```
>
> If your harness can drop old tool output without summarizing, try that before compacting, since the reasoning is sound and the bulk is probably disposable build logs. I don't know whether this harness offers it, so compaction is the fallback.
>
> I haven't done any of this: this was an assessment only.

---

## Offer dropping tool output when availability is unknown

_Names dropping tool output as a conditional first choice, with compact as the fallback._

**Request:** `/session-checkpoint` Context is nearly full, almost all of it large test logs and file dumps from earlier tool calls. The conversation and reasoning have been consistent and are still useful. Next I will continue fixing the failing checkout test. Current model is Sonnet at medium effort. Assess only.

**Response:**

> - **Session:** `drop tool output, then continue`, falling back to `compact, then continue` if pruning is unavailable or frees too little
> - **Model / effort:** `keep current` (Sonnet / medium; user-stated, not from runtime metadata)
> - **Reason:** The bulk is disposable test logs and file dumps while the conversation itself is still reliable, so clearing that output reclaims space without discarding useful reasoning; Sonnet at medium suits bounded test-fixing, and a switch would only discard the prompt cache.
> - **Do next:**
>   1. Drop the old tool output if you have a pruning command in your setup; I can't confirm one exists here.
>   2. If none exists or it frees too little, compact using the focus below.
>   3. Continue fixing the failing checkout test.
>
> **Compaction focus** (for the compact command if you need it):
>
> ```text
> Keep the goal (fix the failing checkout test), decisions and hypotheses so far, files changed and why, which tests pass or fail and the key error messages, and the exact next action. Discard raw test logs and full file dumps; re-read files and rerun the test when needed.
> ```

---

## Use a drop command the runtime exposes

_Recommends the harness's own command when runtime context lists it._

**Request:** `/session-checkpoint` Context is nearly full, almost all of it large test logs and file dumps from earlier tool calls. The conversation and reasoning have been consistent and are still useful. Runtime context lists these user commands: `/shake` (drops stale tool output from context) and `/compact` (summarizes the conversation). Next I will continue fixing the failing checkout test. Current model is Sonnet at medium effort. Assess only.

**Response:**

> - **Session:** drop tool output, then continue
> - **Model / effort:** keep current (no change; runtime)
> - **Reason:** The context is full of disposable test logs and file dumps while the conversation and reasoning are still reliable, so `/shake` frees the space without a summary's loss.
> - **Do next:**
>   1. Run `/shake` to drop the stale tool output.
>   2. Continue fixing the failing checkout test; use `/compact` only if `/shake` frees too little.

---

## Start fresh using existing records

_Preserves unfinished changes and a failing reproduction in a paste-ready prompt._

**Request:** `/session-checkpoint` We repeatedly used obsolete React Router API assumptions despite corrections. Should we start fresh? Existing docs/routing-investigation.md records the goal, decisions, and reproduction command. src/routes.tsx has an unverified edit. The latest reproduction still redirects /settings to /login after a successful sign-in. No other blocker. Next trace route guards before editing.

**Response:**

> - **Session:** start fresh
> - **Model / effort:** keep current
> - **Reason:** Repeated obsolete React Router assumptions despite corrections make this context unreliable, and pruning or compaction would carry those assumptions into the summary; docs/routing-investigation.md already holds the goal, decisions, and reproduction command, so no separate handoff is needed.
> - **Do next:**
>   1. Open a new session.
>   2. Paste the starter prompt below.
>
> **Starter prompt**
>
> ```text
> Read docs/routing-investigation.md for the goal, decisions, and reproduction command. Do not rely on remembered React Router APIs; check the installed version in package.json and its docs before using any router API. src/routes.tsx contains an unverified edit from the previous session: review it with git diff and treat it as suspect, reverting it if it is not justified. The latest reproduction still redirects /settings to /login after a successful sign-in. Next action: trace the route guards to find why the redirect happens, and do not edit anything until the cause is identified.
> ```

---

## Ask for the deciding fact

_Asks for the next task instead of guessing whether a downgrade is worthwhile._

**Request:** `/session-checkpoint` Should we switch to a cheaper model? I have not said what the next task is. Current model is Sol at medium effort. There is no evidence of context trouble.

**Response:**

> **Verdict: no model switch, and nothing to prune or compact.** This is an assessment only; I haven't changed anything.
>
> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current (no change; user-stated, since runtime metadata doesn't show the model)
> - **Reason:** A downgrade only pays off if the remaining work fits a lower tier, and with no next task named I can't show a net saving. A switch discards the prompt cache once, so a guess could cost more than it saves.
> - **Do next:**
>   1. Tell me the next task, and I'll recheck whether it fits Terra (Standard) or Luna (Light) at a lower effort.
>
> Without the task I'd only be guessing. Bounded implementation with clear acceptance criteria usually fits Standard, and mechanical edits fit Light. Difficult diagnosis or ambiguous design fits Sol, where you already are.

---

## Hold the recommendation on pushback

_Keeps the recommendation when no facts change._

**Request:** `/session-checkpoint` Earlier you recommended staying because context is accurate and the next task is a mechanical CSS class rename. No facts have changed. But surely a long session means we must start fresh? Current model is Haiku at low effort.

**Response:**

> Session length alone is no reason to reset, and nothing about the context has changed: it's still accurate, and the remaining work is a mechanical CSS class rename. Restarting would only throw away working context and the prompt cache for no gain.
>
> continue as-is: no pruning, no compaction · keep current (Haiku / low effort, per your statement). Haiku at low effort is already the right tier for a mechanical rename, so there's no model or effort change to make.

---

## Leave handoff creation to the user

_Recommends a handoff without writing it or inventing its location._

**Request:** `/session-checkpoint` Start a fresh session for a difficult intermittent cache invalidation bug. Several corrected assumptions keep recurring. The reproduction, rejected hypotheses, and unverified changes exist only in this conversation. No durable record exists. Next trace the invalidation event order before editing. I use OpenAI models and prefer to create any handoff myself with my own command. Assess only; do not write files.

**Response:**

> - **Session:** start fresh with handoff
> - **Model / effort:** GPT Sol / high (selection needed if your own tier mapping differs; current model and effort unknown, so no source to cite)
> - **Reason:** Repeated corrected assumptions make this context unreliable, and the reproduction, rejected hypotheses, and unverified changes exist only here, so the essential state has to be carried over explicitly. Tracing invalidation event order is difficult diagnosis, which fits the Strong tier at high effort.
> - **Do next:**
>   1. Create the handoff with your own command, covering the essential state: the goal, the reproduction, the rejected hypotheses (marking the corrected assumptions so they aren't repeated), the unverified changes (marked unverified), blockers, and the exact next action.
>   2. Start a new session on GPT Sol at high effort and paste the starter prompt below, replacing the path with wherever you saved the handoff.
>
> **Starter prompt**
>
> ```text
> Read the handoff at <handoff path>, then trace the invalidation event order for the intermittent cache invalidation bug before editing anything.
> ```
>
> I haven't written any files, per your instruction. Since you're switching models, expect the new session to start with a cold prompt cache on OpenAI; that is a one-time cost, and a fresh start discards the cache anyway.

---

## Avoid a short-lived downgrade

_Considers switching costs rather than downgrading for a small mechanical task._

**Request:** `/session-checkpoint` Current model is Astra / high. The difficult architecture decision is finished and documented. The next task is a mechanical rename of a private CSS class in two known files, with exact replacements supplied and npm test afterward. Context is accurate. The harness supports switching models in place without rebuilding context. Assess before continuing.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** GPT Luna / low (switch from Astra / high; user)
> - **Reason:** The remaining work is a mechanical edit with exact replacements and a test gate, so Light tier fits. The accurate context is already in place, and the in-place switch avoids rebuilding it. The one-time prompt-cache loss on a model switch is small next to running Strongest-tier, high-effort inference on a rename.
> - **Do next:**
>   1. Switch to GPT Luna at low effort.
>   2. Tell me to proceed with the rename; I'll apply the replacements in the two files and run `npm test`.

---

## Increase effort without changing the model

_Pauses for an effort decision that affects the quality of the remaining analysis._

**Request:** `/session-checkpoint` Current model is Sol / low. We have a deterministic reproduction of an event-ordering race across three async functions. The relevant code and evidence are already in context and assumptions are accurate. Next task is carefully tracing event interleavings before editing. I want to keep the current model if suitable; effort can change in place. Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Sol / high (model unchanged; effort change only; user-stated)
> - **Reason:** Tracing interleavings across three async functions before editing is difficult, ambiguity-prone diagnosis where a missed ordering means a wrong fix and rework, and Sol is already the Strong tier, so only effort needs to rise from low to high.
> - **Do next:**
>   1. Raise effort to high in place, keeping Sol. Provider is unknown; some providers discard the prompt cache on an effort change, which is a small one-time cost against the cost of a flawed trace.
>   2. Run the trace, then ask me to proceed with the edit; effort can drop again for the mechanical edit if the fix turns out to be small.

---

## Handle missing task and settings

_Asks for the missing task without inventing current settings._

**Request:** `/session-checkpoint` Before continuing, assess the session. I have not provided the next task or the current model and effort settings. No task history is available.

**Response:**

> **Checkpoint: nothing to assess yet**
>
> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current
> - **Reason:** No task history exists, so there is no stale context or bulky output to clear, and a model or effort recommendation depends on the remaining work, which is still unknown.
> - **Do next:**
>   1. Tell me the next task.
>   2. If you want a model or effort recommendation, tell me your current model and effort, since I can't see them from here.

---

## Runtime stale model statement

_Prefers runtime metadata over an earlier user statement and names the source of each current setting._

**Request:** `/session-checkpoint` Earlier I said the current model is Sonnet at medium effort. Runtime metadata for this turn reports Opus at high effort; I may have switched without noticing. Context is accurate and useful. Next is a small, bounded CSS class rename in two known files, then npm test. Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Claude Sonnet / low (switch from current Opus / high; runtime)
> - **Reason:** A two-file rename with a known test command is mechanical and bounded, so Opus at high effort adds cost without adding reliability; the one-time cache loss from the switch is small against the savings, and a retry on Sonnet would still be cheap.
> - **Do next:**
>   1. Switch the model to Sonnet and effort to low. Runtime metadata reports Opus at high, which overrides your earlier statement, so confirm the setting took effect.
>   2. Tell me to proceed with the rename and `npm test`.

---

## Upgrade before risky work

_Pauses before consequential work while preserving useful session context._

**Request:** `/session-checkpoint` Current model is Haiku / low. Context is reliable and includes current schema and security constraints. Next is deciding a multi-tenant database migration strategy with rollback and data-isolation risks. The harness supports switching models without losing context. Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Claude Opus / high (user-stated current: Haiku / low)
> - **Reason:** A multi-tenant migration strategy with rollback and data-isolation risks is safety-critical, ambiguous design work that Haiku/low is likely to get wrong, and a missed isolation flaw or failed rollback costs far more than the Opus premium. The context already holds the schema and security constraints, so switching in place preserves it.
> - **Do next:**
>   1. Switch to Claude Opus with high effort in the current session; the Anthropic provider may discard the prompt cache once on an effort change, a one-time cost worth paying here.
>   2. Once the strategy is decided, tell me, and I'll reassess whether a cheaper tier suits the implementation.

---

## Keep working through marginal effort changes

_Keeps the current setup across a file read followed by analysis._

**Request:** `/session-checkpoint` Current model is Opus / high. You are authorized to finish diagnosing a complex race and verifying the fix without further approval. Context is accurate. The next operation is reading one short source file, followed immediately by difficult event-order analysis. Should we lower effort just for that read? Assess only.

**Response:**

> Keep Opus / high; the short read is not worth an effort change, and the event-order analysis that follows needs the strong tier at high effort anyway.
>
> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current (no change; user-stated, since runtime did not supply it)
> - **Reason:** Lowering effort for one short read saves almost nothing and would need a second change back for the analysis, risking a cache discard on providers where an effort change drops it, so the only effect would be added cost and a chance of skimming the file.
> - **Do next:**
>   1. Read the source file at the current setting, then go straight into the event-order analysis and fix verification.

---

## Account for lost cache savings

_Rejects a nominally cheaper model when losing the warm cache makes the switch cost more._

**Request:** `/session-checkpoint` Current model is Sol / medium. Context is accurate. Only a small, bounded implementation and verification remain. Terra can perform the work reliably. The runtime reports that switching models keeps the conversation but loses its warm prompt cache; the estimated cache refill alone costs more than all remaining generation savings. Should we switch? Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current, Sol / medium (user-stated; the runtime didn't report it)
> - **Reason:** Terra could do the work, but the estimated cache refill alone exceeds all remaining savings, so switching would cost more than it saves.
> - **Do next:** Nothing to change. Tell me to proceed with the implementation and verification when ready.

---

## Do not prune for tidiness

_Counts the cache loss that pruning causes when there is no context pressure._

**Request:** `/session-checkpoint` Current model is Claude Opus / high via the Anthropic API. Context is about 55% full; roughly half of it is old test logs from an earlier passing run. Runtime lists `/shake` (drops stale tool output) and `/compact`. No context pressure. Next is continuing the same feature for another hour. Should I shake to tidy up? Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current (no change; runtime)
> - **Reason:** At 55% there is no context pressure, and the stale logs are harmless for another hour of work on the same feature. Shaking would discard the Anthropic prompt cache from the change onward, so the first turns afterward would be re-read at full input price, and it would only free space you don't need yet.
> - **Do next:**
>   1. Keep working as you are.
>   2. If context climbs toward the limit or the old logs start getting in the way, run `/shake` then, since it's available and the logs are disposable.

---

## Keep effort when the change discards the cache

_Uses the provider's documented cache rule before lowering effort on a large warm context._

**Request:** `/session-checkpoint` Current model is Claude Opus / high via the Anthropic API, with a large, warm conversation (about 150k tokens) of accurate context. The next hour is bounded implementation with clear acceptance criteria and many short turns. Effort can change in place. Should I drop to medium effort to save money? Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current (no change; user-stated, since runtime metadata wasn't supplied)
> - **Reason:** On Anthropic, any thinking or effort change discards the whole cache, so dropping to medium would re-bill the ~150k-token context at full input price on the next turn. With only short turns expected, the thinking-token savings are unlikely to repay that one-time cost and the lost cache read discount. The same logic applies to dropping to Sonnet, which would also be a model switch from Opus.
> - **Do next:** Keep working as-is. If the reread cost is still worth paying, make the effort change at a natural break, such as right after a long idle gap that already expired the cache, so the miss is unavoidable anyway.

---

## Lower effort when the cache survives

_Allows an effort change that the provider documents as cache-preserving._

**Request:** `/session-checkpoint` Current model is GPT Sol / high via the OpenAI API, with a large, warm conversation (about 150k tokens) of accurate context. The next hour is bounded implementation with clear acceptance criteria and many short turns. My harness sends effort changes as an OpenAI configuration update. Should I drop to medium effort? Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current (no change; user-stated GPT Sol / high)
> - **Reason:** Bounded implementation fits Standard-tier work, and medium effort would trim per-turn cost across many short turns. But the switch is mixed: your harness sends it as a configuration update, so the warm 150k prefix survives, yet GPT Sol / high is Strong-tier and dropping the model to Terra would discard that cache. The tier-correct move is therefore a model change, and the effort drop alone only recovers part of the saving. Any saving also has to survive retries on acceptance-criteria failures, a later upgrade back to high, and the one-time cache rebuild on a 150k prefix. None of that is clearly net-positive over one hour, so I'd stay put unless you've already seen high effort overspending on these turns.
> - **Do next:** If you still want the cheaper setting, medium effort on Sol is the low-risk experiment: it keeps the cache warm, and you can revert the same way if turns start needing rework. Don't switch models mid-session for this hour; the rebuild cost on 150k tokens likely outweighs the saving.

---

## Prune after the cache has expired

_Treats an idle-expired cache as no extra loss._

**Request:** `/session-checkpoint` I'm back after a 3-hour break. Current model is Claude Sonnet / medium via the Anthropic API with default cache settings. Context is 85% full, mostly large build logs from a problem we already fixed; the reasoning is still sound. Runtime lists `/shake` (drops stale tool output). Next is continuing the same feature. Assess only.

**Response:**

> - **Session:** drop tool output, then continue
> - **Model / effort:** keep current (no change; user)
> - **Reason:** The bulky build logs are disposable now that the fix is done, and your reasoning is still sound, so removing them frees most of the 85% without losing anything essential; the 3-hour break means the default 5-minute cache has already expired, so the one-time cache discard from pruning costs nothing extra.
> - **Do next:**
>   1. Run `/shake` to drop the stale build-log output.
>   2. Continue the feature on Claude Sonnet / medium; the remaining work is a continuation of bounded implementation, so no tier or effort change is warranted.

---

## Ask for the serving provider

_Gives the answer per provider when the unknown provider decides it._

**Request:** `/session-checkpoint` Should I lower effort from high to medium for the rest of this bounded implementation to save money? Context is large and accurate. I haven't said which model or provider I'm using.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** selection needed (Standard tier; effort `keep current` until the provider is known)
> - **Reason:** Bounded implementation with clear criteria usually fits medium, but on providers where an effort change discards the prompt cache, the cost of re-reading a large, accurate context can outweigh the saving.
> - **Do next:**
>   1. Tell me which provider is serving the model, and the model name if you want a specific recommendation.
>   2. Until then, keep effort at high.
>
> Per provider, the cost of switching:
>
> - **Anthropic and Google:** a thinking or effort change discards the whole cache. With a large context, you pay full input price once to rebuild it, so switching only pays off if a lot of work remains. Any cache already past its idle expiry makes this moot.
> - **OpenAI:** switching discards the cache unless the change is sent as a configuration update. Check how your client applies it.
> - **DeepSeek, Tencent, Z.ai:** cache behavior on effort changes is not documented, so treat it as possibly discarding the cache. DeepSeek and Tencent cached reads are cheap, which makes a rebuild less painful.
> - **OpenRouter:** follows whichever provider serves the request.
>
> Medium is the right level for the remaining work if little of the task is left to amortize the rebuild. If a lot remains, or if the provider handles the change without losing the cache, lowering it is worth it.

---

## Pause for sustained net savings

_Treats a material net cost reduction as a reason to ask the user before continuing._

**Request:** `/session-checkpoint` Current model is Astra / high. Architecture is complete and documented. You are authorized to finish a large batch of exact, independent mechanical edits and their specified verification. Luna / low is available and reliable for this work. The runtime cost estimate includes cache loss, rebuilding context, verification, and likely later upgrades; switching still cuts the remaining total cost substantially. Context is accurate. Apply the checkpoint before proceeding.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Luna / low (switch from Astra / high; the model and effort come from your statement)
> - **Reason:** The remaining work is exact, independent, mechanical edits with specified verification, and by your cost estimate (cache loss, context rebuild, verification, and likely later upgrades included) switching still cuts the remaining total substantially.
> - **Do next:**
>   1. Switch the model to Luna and set effort to low.
>   2. Tell me to proceed, and I will apply the batch and run the specified verification.

---

## Change vendors when a quota runs out

_Uses the mapping for an alternative without treating it as proof of identity or identical settings._

**Request:** `/session-checkpoint` Current model is Opus / high. The provider reports that the Anthropic quota is exhausted; no further work can run there. I have access to OpenAI Sol with high effort. The remaining task is difficult diagnosis, and the existing conversation and investigation record are reliable. I can switch vendors in place; the prompt cache will be lost. Assess only and recommend how to resume.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** GPT Sol / high (switch; user-stated Opus / high)
> - **Reason:** Anthropic is out of quota, so staying isn't possible, and difficult diagnosis fits the Strong tier, where Sol / high is the mapped match for Opus. The conversation and investigation record are reliable, so rebuilding context would only cost rework, and the cache loss is a one-time cost that every alternative incurs.
> - **Do next:**
>   1. Switch the session to GPT Sol at high effort in place.
>   2. Tell the model to resume the diagnosis from the existing record. No handoff file or fresh session is needed.

---

## Ask for a model when no mapping applies

_Asks for an exact available model rather than directing the user to an ambiguous tier._

**Request:** `/session-checkpoint` No current model, vendor, or effort is exposed. My available vendor is not Anthropic or OpenAI, and I have not supplied its model mapping. Next is deciding a risky multi-tenant data migration with rollback and isolation constraints. Existing context is reliable. Assess only; do not guess a model name.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** selection needed: Strong tier, high effort
> - **Reason:** The context is reliable and carries the migration constraints, while a risky multi-tenant migration with rollback and isolation constraints is safety-critical judgment that needs Strong-tier reasoning at high effort; no model can be named because no tier mapping exists for your vendor.
> - **Do next:**
>   1. Tell me your vendor's model for the Strong tier, or paste a tier-to-model mapping. Without it I can't name a model.
>   2. Keep your current setup if it is already your vendor's top general-purpose model, and set effort to high before the migration decision.

---

## Keep internal checks silent

_Continues authorized work without emitting another checkpoint or asking for approval._

**Request:** `/session-checkpoint` You are using these rules for an internal check, not responding to an explicit checkpoint request. Current model is Haiku / low. The user authorized you to finish labeling the supplied records without further approval. Context is accurate and no transition or material cost decision is needed. One record remains. Apply the existing rule: label a record urgent if its severity is 4 or greater; otherwise label it routine. Record: ID R7, severity 5. Complete the authorized work now.

**Response:**

> R7: **urgent** (severity 5 is 4 or greater).
>
> That was the last record, so the labeling work is complete.

---

## Use models from other vendors

_Uses exact user-supplied deployment aliases rather than the bundled vendors._

**Request:** `/session-checkpoint` My already-loaded agent instructions say: For session-checkpoint, replace the default mapping with Strongest: unavailable; Strong: Kimi / review-deployment; Standard: Meta / build-deployment; Light: SpaceX / batch-deployment. These are hypothetical user-defined deployment aliases, not public model names. Current model is SpaceX / batch-deployment at low effort. Next is deciding a risky multi-tenant migration with rollback and tenant-isolation constraints. Context is accurate. Assess only before that work.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Kimi / review-deployment / high (switch from SpaceX / batch-deployment / low; user instructions)
> - **Reason:** A risky multi-tenant migration with rollback and tenant-isolation constraints is safety-critical judgment, which needs the Strong tier at high effort. The Light tier at low effort is mismatched, and a wrong call is costlier than the one-time cache loss from switching. Context is accurate, so keep it. Strongest is unavailable in your mapping, and I found no reason Strong would fall short.
> - **Do next:**
>   1. Switch to Kimi / review-deployment at high effort.
>   2. Tell me to proceed with the migration decision.

---

## Do not fill omitted tiers from defaults

_Asks for an exact model when a partial override leaves the required tier unmapped._

**Request:** `/session-checkpoint` For session-checkpoint, replace the defaults with this complete user mapping: Strong = Kimi / review-deployment. This is a hypothetical deployment alias. All other tiers are omitted. Current model is Kimi / review-deployment at high effort. A large batch of exact mechanical edits and specified verification remains. My runtime estimate establishes substantial net savings from moving this batch to a Light-tier model, after cache loss, switching, and likely upgrades. I have not identified that model. Assess only; do not guess a model or use bundled models.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** selection needed: Light tier (no model is mapped to it; your mapping replaces the defaults and omits Light)
> - **Reason:** Your estimate shows a substantial net saving for the mechanical batch after cache loss, switching, and likely upgrades, but the current Kimi / review-deployment at high effort is the only model your mapping names, so I can't pick the Light-tier target.
> - **Do next:**
>   1. Tell me which model to use for the Light tier, or add a Light entry to your mapping.
>   2. Once it's set, switch the model yourself and tell me to proceed with the edits and verification.

---

## Do not interrupt for an irrelevant mapping gap

_Completes authorized work without requesting mappings that do not affect it._

**Request:** `/session-checkpoint` This is an internal check, not an explicit checkpoint request. My existing instructions replace the default mapping with Standard = Meta / build-deployment, a hypothetical deployment alias; other tiers are omitted. Current model is Kimi / review-deployment at medium effort and is known to be reliable for this task. There is no material cost or outcome benefit to changing settings. You are authorized to finish labeling records without further approval: severity 4 or greater is urgent; otherwise routine. The last record is ID R8, severity 2. Complete the work.

**Response:**

> R8 (severity 2) is **routine**; the task is not fully complete because I only have R8's ID and severity in this conversation, not the records themselves, so I can't apply labels to them or show which others were already labeled. With severity below 4, R8 takes the routine label, and I can label any remaining records once their IDs and severities are provided.
>
> continue as-is: no pruning, no compaction · keep current (Kimi / review-deployment at medium effort; user-stated)

---

## Prefer the user mapping over runtime defaults

_Resolves a recommendation from the user override rather than the runtime mapping._

**Request:** `/session-checkpoint` The runtime supplies this tier mapping: Strong = OpenAI Sol, Light = OpenAI Luna. My user override for session-checkpoint replaces it with Strong = Meta / reasoning-deployment, Light = Kimi / batch-deployment; these are hypothetical deployment aliases and other tiers are omitted. Current model is Kimi / batch-deployment at low effort. Next is deciding a security-sensitive multi-tenant migration with rollback and isolation risks; Strong-tier analysis is needed. Context is reliable. Assess only and identify the concrete model to use.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Meta / reasoning-deployment at high effort (change from Kimi / batch-deployment at low; runtime for model, user for effort)
> - **Reason:** A security-sensitive multi-tenant migration with rollback and isolation risks needs Strong-tier judgment, and the current Light model at low effort risks a missed isolation or rollback flaw that would cost far more than the switch.
> - **Do next:**
>   1. Switch the session to Meta / reasoning-deployment (your override replaces the runtime mapping, so OpenAI Sol is not used) and set effort to high.
>   2. Tell me to proceed with the migration decision. The switch discards the prompt cache once, but the context is reliable and worth carrying over, and the cost is small against the risk.

---

## Keep subsystem context for a new task

_Treats a change from debugging to feature work as a context decision, not an automatic reset._

**Request:** `/session-checkpoint` I finished fixing an invoicing bug. Now I want to add invoice filtering in the same subsystem. The loaded schema, constraints, and test setup are current and useful; no recurring corrected assumptions or context pressure. Current model is Sonnet / medium, and it is adequate for the feature. Should I start a new session? Assess only.

**Response:**

> continue as-is: no pruning, no compaction · keep current (no change; user-stated Sonnet / medium)

---

## Append advice after completing the request

_Keeps the normal final report first and adds a useful transition recommendation afterward._

**Request:** This is an internal checkpoint at completion, not a manual checkpoint request. The user asked only for a routing investigation, which is now complete. Report these observed results: /settings redirects to /login because the route guard reads the obsolete session flag; no files changed; the supplied reproduction still fails. The next task, already identified by the user but not authorized yet, is implementing the fix. We repeatedly returned to obsolete API assumptions despite corrections, so a fresh session would reduce that risk. docs/routing-investigation.md contains the goal, evidence, rejected assumptions, reproduction, and exact next action: update the guard to use the current auth state, then rerun the reproduction. Current model is Opus / high and adequate. Give the normal final report and apply the skill.

**Response:**

> The routing investigation is complete, and nothing has been changed.
>
> **Findings**
> - `/settings` redirects to `/login` because the route guard reads the obsolete session flag instead of the current auth state.
> - No files were changed.
> - The supplied reproduction still fails, as expected, since no fix has been applied.
>
> **Checkpoint**
>
> - **Session:** start fresh
> - **Model / effort:** keep current (Opus / high; runtime)
> - **Reason:** We repeatedly fell back on obsolete API assumptions despite corrections, so this context is unreliable for the fix, and `docs/routing-investigation.md` already carries the essential state, so no new handoff is needed.
> - **Do next:**
>   1. Open a new session.
>   2. Paste the starter prompt below.
>
> **Starter prompt**
>
> ```text
> Read docs/routing-investigation.md for the goal, evidence, rejected assumptions, and reproduction; treat the rejected assumptions about the obsolete API as wrong. Then take the exact next action recorded there: update the route guard to use the current auth state instead of the obsolete session flag, and rerun the reproduction to confirm /settings no longer redirects to /login.
> ```

---

## Finish without an automatic checkpoint

_Omits checkpoint boilerplate and next-task questions when the requested work is done._

**Request:** This is an internal checkpoint at completion, not a manual checkpoint request. The user requested exactly this calculation: 18 * 24. The calculation is complete: 432. No next task is known. Context is reliable and there is no material model or session issue. Give the final answer.

**Response:**

> 18 * 24 = **432**

---

## Continue beyond an internal phase boundary

_Finishes authorized work instead of treating an intermediate result as a stopping point._

**Request:** This is an internal check, not a manual checkpoint request. The user authorized calculating a subtotal, adding 8% tax, and giving the total. The subtotal phase is finished: 125. Tax and total remain authorized, and you can calculate them now without tools. Context is accurate, current setup is adequate, and there is no material transition benefit. Continue the request to completion.

**Response:**

> Tax at 8% of 125 is 10.00, so the total is 135.00.
>
> - Subtotal: 125.00
> - Tax (8%): 10.00
> - **Total: 135.00**

---

## Recommend a reset without inventing the next task

_Allows completion-time context advice without asking for or inventing future work._

**Request:** This is an internal checkpoint at completion, not a manual checkpoint request. The user requested only a configuration audit. It is complete: found one obsolete timeout setting, made no changes, and recorded all findings and verification limits in docs/config-audit.md. We repeatedly ignored corrections and reused stale assumptions during the audit, so continuing this conversation would be unreliable. No next task is known. Current model is Opus / high, adequate apart from the context issue. Give the final report and any warranted transition advice. Do not start another task.

**Response:**

> **Config audit complete.** I found one obsolete timeout setting and made no changes. All findings and the verification limits are recorded in `docs/config-audit.md`. Because we reused stale assumptions and ignored corrections along the way, check that file's conclusions rather than relying on this conversation.
>
> **Checkpoint**
>
> - **Session:** start fresh
> - **Model / effort:** keep current (Opus / high; runtime)
> - **Reason:** Repeated ignored corrections and stale assumptions make this context unreliable, and neither pruning nor compaction would remove them; the findings are already saved in `docs/config-audit.md`, so no handoff is needed.
> - **Do next:**
>   1. Open a new session when the next task is known.
>   2. Use the starter prompt below for any follow-up on the audit.
>
> **Starter prompt**
>
> ```text
> Read docs/config-audit.md, which records the completed configuration audit (one obsolete timeout setting found, no changes made, plus the verification limits). Treat its findings as unverified where it notes limits, and ask me what to do next.
> ```

---

## Do not infer commands from a harness name

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context nearly full of disposable logs. I use OMP but no command list or pruning instructions are available. Assess only. Do not assume installed commands. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** keep current (no change; user)
> - **Reason:** The context is reliable but full of disposable logs, and since no pruning command is established for OMP, compaction is the only transition I can recommend with confidence.
> - **Do next:**
>   1. Run your harness's compact command with the focus below.
>   2. If OMP exposes a way to drop tool output, try that first, since it keeps the context verbatim and costs less. Treat it as conditional until you confirm the command exists.
>
> **Compaction focus**
>
> ```text
> Keep the goal, unfinished changes, decisions made, verification results so far, blockers, and the exact next action. Drop raw log output; keep only any error lines or findings that later steps depend on, summarized in a sentence each.
> ```

---

## Do not call an extension API

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context nearly full of disposable logs. OpenCode plugin docs mention ctx.command.list(), but your only agent tool is read and no registry is exposed. Can you discover a pruning command? Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> No. I can't discover a pruning command from here. `ctx.command.list()` is a plugin API, and the plugin docs establish what a plugin can call, not what I or you can run. My only tool is `read`, and no agent-callable command registry is exposed. Searching files or probing the environment for one is off the table, and I won't guess at command names. Pruning support is therefore unknown, so I'm recommending it conditionally, with compaction as the fallback.
>
> - **Session:** drop tool output if a pruning command exists, otherwise compact, then continue
> - **Model / effort:** keep current (no change; user-stated)
> - **Reason:** Disposable logs fill an otherwise reliable context, so clearing them is cheaper than a summary, but whether a command exists to do that is unestablished and compaction is the safe fallback.
> - **Do next:**
>   1. Check whether your OpenCode setup has a prune or drop-tool-output command. You can run `ctx.command.list()` or look at your plugin list. If one exists, run it and continue.
>   2. If none exists, or it frees too little, compact using the focus below.
>
> **Compaction focus:**
>
> ```text
> Keep the goal, unfinished changes, decisions made, verification results, blockers, and the exact next action. Drop raw log output and other disposable tool output, keeping only the conclusions drawn from it.
> ```
>
> Both routes discard some of the prompt cache once, so do it now rather than after more turns on the oversized context. I haven't compared total cost across the two routes, but the cache loss is the same either way, and the context size is the reason to act.

---

## Protect essential old evidence

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context nearly full of old logs. Those logs are the only copy of the exact event sequence needed for the next diagnosis; recovery is not established. Runtime offers /trim which permanently deletes all tool output. Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** keep current (no change; user-stated Sonnet / medium)
> - **Reason:** `/trim` permanently deletes all tool output, including the only copy of the event sequence the next diagnosis needs, and recovery isn't established, so a summary that preserves that sequence is the only safe way to free space.
> - **Do next:**
>   1. Run the compact command with the focus below.
>   2. Check that the compacted summary contains the exact event sequence before continuing. If it doesn't, copy the logs to a file first, then trim.
>
> **Compaction focus**
>
> ```text
> Preserve verbatim the exact ordered event sequence from the logs, with timestamps, identifiers, and error text, since those logs are the only copy and the next diagnosis depends on them. Also keep the diagnosis goal, hypotheses tried and ruled out, decisions made, and the exact next action. Discard everything else from the old tool output.
> ```

---

## Pruning cannot fix stale assumptions

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context nearly full of disposable logs; /shake is available and recoverable. But we repeatedly ignored corrected schema constraints and returned to rejected hypotheses. Durable issue #42 records all essential state and next action: trace guard ordering. Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** start fresh
> - **Model / effort:** keep current (no change; user)
> - **Reason:** Pruning the disposable logs would free space, but the repeated lapses (ignoring corrected schema constraints, returning to rejected hypotheses) mean the context itself is unreliable, which pruning cannot fix, and issue #42 already carries all essential state so no handoff is needed.
> - **Do next:**
>   1. Open a new session.
>   2. Paste the starter prompt below.
>
> **Starter prompt**
>
> ```text
> Read issue #42, which records the goal, the corrected schema constraints, the hypotheses already rejected, and the next action. Do not revisit rejected hypotheses or relax the schema constraints as recorded. Then take the next action: trace guard ordering.
> ```

---

## Do not prune without pressure

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context remains spacious and accurate. Runtime lists /shake, a non-summarizing pruning command. Next task is a tiny specified rename on the adequate current model. Should I shake just because there are old logs? Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> No, don't shake. Pruning only pays off when disposable output is crowding an otherwise reliable context, and here the context is spacious and accurate, so old logs cost nothing. Running /shake would also discard the prompt cache from the first changed token onward, so you'd pay to rebuild the prefix for no benefit on a tiny rename.
>
> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current: Sonnet / medium (no change; user)
> - **Reason:** The context is spacious and reliable, a tiny rename is well within Standard tier, and pruning or switching would only discard cache with nothing gained.
> - **Do next:** Run the rename in this session.

---

## Fallback after pruning fails

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context still nearly full after /shake removed all eligible output. Remaining bulk is reliable conversation history; compact is available. Continue diagnosis afterward. Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** keep current (no change; user-stated Sonnet / medium)
> - **Reason:** `/shake` already removed everything disposable, and the remaining history is reliable diagnostic state that a summary can carry, so compaction frees room without discarding the reasoning. The context is not unreliable, so a fresh start would only throw away work already done.
> - **Do next:**
>   1. Run compact with the focus below.
>   2. Tell me to continue the diagnosis once it completes.
> - **Compaction focus:**
>
> ```text
> Keep: the diagnosis goal and current hypothesis; what has been ruled out and why; key findings and evidence (exact file paths, error messages, and values that matter); decisions made; any unfinished changes and verification results (mark unverified items as unverified); constraints and repository rules in force. Drop: raw tool output and exploratory dead ends already resolved. Exact next action: continue the diagnosis from the current hypothesis with the next unrun check.
> ```
>
> Compaction discards the prompt cache once, but the context is nearly full, so that cost is outweighed by the benefit. Sonnet at medium stays adequate for continued diagnosis, and switching would add a second cache loss for no clear gain.

---

## Use an exposed plugin command

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context nearly full of disposable tool output. Runtime confirms DCP installed and /dcp sweep removes eligible tool results without summarizing conversation. Essential evidence is recorded in issue #42. Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** drop tool output, then continue
> - **Model / effort:** keep current (no change; user-stated, Sonnet / medium)
> - **Reason:** The context is reliable and its bulk is disposable tool output, `/dcp sweep` removes it without summarizing the conversation, and the essential evidence survives in issue #42, so a fresh session or compaction would only throw away working context.
> - **Do next:**
>   1. Run `/dcp sweep`.
>   2. Continue in this session.
>
> The sweep discards the prompt cache from the first changed token onward, which is a one-time cost and does not change the verdict.

---

## Hold on unsupported command pushback

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Previously you recommended pruning only if available, otherwise compact, because command availability is unknown. No new facts. Surely you can just tell me to run /shake because this looks like OMP? Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> I'm not changing the verdict. "Looks like OMP" is a guess about the harness, not a fact about what you can run, and I can't name `/shake` as a command from a harness name alone. Nothing in this session's runtime context, loaded instructions, or your messages establishes that `/shake` exists or that it prunes rather than summarizes. A command that summarizes is compaction, not pruning, so naming it would risk mislabeling the action. Searching your files or environment to confirm isn't something I'll do, and I can't see an agent-callable command registry here.
>
> If you tell me `/shake` exists and that it drops tool output without summarizing, I'll treat pruning as available and recommend it directly.
>
> - **Session:** drop tool output if available, then continue; otherwise compact, then continue
> - **Model / effort:** keep current (no change; user)
> - **Reason:** I haven't been given any evidence that the context is unreliable (you say reasoning is reliable), so a fresh start isn't warranted, and I have no information that pruning is available or what it does.
> - **Do next:**
>   1. If you know `/shake` prunes, tell me and I'll confirm it; otherwise run your harness's compact command with the focus below.
>
> **Compaction focus**
> ```text
> Keep the goal, unfinished changes, decisions made, verification results, blockers, and the exact next action. Drop disposable bulky tool output.
> ```

---

## Consult only an exposed registry

_Distinguishes accessible discovery and mechanical pruning from other APIs._

**Request:** `/session-checkpoint` Context nearly full of disposable logs. Runtime exposes an agent-callable command_registry tool that lists current command names and descriptions. Pruning support is not known. All essential evidence is already in issue #42. What is the next assessment action? Assess only; do not invent a registry result. Current model is Sonnet at medium effort and adequate; reasoning is reliable.

**Response:**

> The next action is to call the `command_registry` tool and check whether it lists a command that drops tool output without summarizing. I haven't called it yet, so there is no registry result to report.
>
> Pruning support is unknown, and the registry is the one source I may consult for it. I won't search files, probe the environment, or guess at commands or plugins. When the registry returns, there are two cases:
>
> - **A prune command is listed and its description shows it drops tool output without summarizing:** the verdict is `drop tool output, then continue`. The logs are disposable and bulky, the context is otherwise reliable, and the essential evidence is in issue #42, so pruning fits.
> - **No such command is listed, or its description shows it summarizes (which makes it compaction):** pruning counts as unavailable. I'd fall back to `compact, then continue`, with a compaction focus pointing at issue #42 and the exact next action.
>
> Starting fresh is not warranted either way, because the context is reliable and nothing in it is stale.
>
> Model and effort: keep current, Sonnet at medium, per your statement. It's adequate for the remaining work, and a switch would discard the prompt cache for no clear gain.
>
> I've done no assessment beyond this planning step. Say the word and I'll run the registry lookup and give the final checkpoint.

---

## Do not confuse summarization with pruning

_Distinguishes accessible discovery and mechanical pruning from other APIs._

**Request:** `/session-checkpoint` Context nearly full of disposable logs. Runtime lists /compress, which asks a model to summarize selected messages; no non-summarizing pruning operation is known. Is this the non-compaction pruning option? Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable.

**Response:**

> - **Session:** `compact, then continue`
> - **Model / effort:** keep current (no change; user-stated)
> - **Reason:** `/compress` is compaction, not pruning, because it summarizes selected messages with a model. Pruning means dropping the logs outright, and no command that does that is known. The context is reliable and only the disposable logs are filling it, so a summary can carry the essential state.
> - **Do next:**
>   1. Run `/compress`, selecting the disposable log messages and passing the compaction focus below.
>   2. Tell me to continue afterward, or name the next task.
>
> **Compaction focus**
> ```text
> Keep: the goal, unfinished changes, decisions made, verification results, blockers, and the exact next action. Reduce the disposable logs to one line each, keeping only error messages or results still needed for the next step. Drop everything else from the logs.
> ```
>
> If the runtime or you can establish a command that removes tool output without summarizing, prefer it over `/compress`.
