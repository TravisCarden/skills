# session-checkpoint examples

Real, unedited responses from the final [`session-checkpoint`](SKILL.md) skill, generated on 2026-12-02. Each request used a fresh stateless call with the skill body and bundled [pruning availability](pruning.md) and [vendor reference](vendor-reference.md) files as system context, without tools. The model was Claude Sonnet 5.5 at its default effort.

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

> continue as-is: no pruning, no compaction · Terra / medium (no change)

---

## Compact without resetting

_Preserves reliable state when the harness reports context pressure._

**Request:** `/session-checkpoint` The harness reports little context remains. Reasoning has been consistent while debugging a Vite build. We need a concise summary preserving the failing build command, config changes, and pending verification, then continue the same task. Current model is Sonnet at medium effort. Assess only.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** keep current
> - **Reason:** Context is nearly full but the reasoning is still reliable, so a summary can carry the state; the remaining debugging and verification is bounded work that Sonnet at medium effort handles.
> - **Do next:**
>   1. Run the harness compact command with the focus below.
>   2. Then tell me to resume with the pending verification.
>
> **Compaction focus**
>
> ```text
> Keep: (1) the exact failing Vite build command and its error output, (2) every config change made so far (file, setting, old and new value) and the reason for each, (3) hypotheses already ruled out, (4) pending verification: which command to rerun and what result counts as fixed, (5) the exact next action. Drop bulky logs and file dumps unless needed to reproduce the failure.
> ```
>
> If your harness can drop tool output separately, that may free enough room to try first; I can't confirm that from here.

---

## Offer dropping tool output when availability is unknown

_Names dropping tool output as a conditional first choice, with compact as the fallback._

**Request:** `/session-checkpoint` Context is nearly full, almost all of it large test logs and file dumps from earlier tool calls. The conversation and reasoning have been consistent and are still useful. Next I will continue fixing the failing checkout test. Current model is Sonnet at medium effort. Assess only.

**Response:**

> - **Session:** drop tool output, then continue
> - **Model / effort:** keep current
> - **Reason:** The bulk is disposable logs and dumps while the conversation and reasoning are still reliable, so clearing them frees space without losing state; Sonnet at medium fits a bounded test fix.
> - **Do next:**
>   1. Drop the earlier tool output if your setup has a pruning command. Availability isn't established here, so if it isn't available or frees too little, compact instead.
>   2. Continue fixing the failing checkout test.
>
> If you compact, use this focus:
>
> ```text
> Keep the goal (fix the failing checkout test), decisions and findings so far, any unfinished changes, and the exact next action. Discard raw test logs and file dumps.
> ```

---

## Use a drop command the runtime exposes

_Recommends the harness's own command when runtime context lists it._

**Request:** `/session-checkpoint` Context is nearly full, almost all of it large test logs and file dumps from earlier tool calls. The conversation and reasoning have been consistent and are still useful. Runtime context lists these user commands: `/shake` (drops stale tool output from context) and `/compact` (summarizes the conversation). Next I will continue fixing the failing checkout test. Current model is Sonnet at medium effort. Assess only.

**Response:**

> - **Session:** drop tool output, then continue
> - **Model / effort:** keep current
> - **Reason:** The bulk is disposable test logs and file dumps while the conversation and reasoning are still reliable, so `/shake` frees the space and keeps that context; the prompt cache is rebuilt once from the first change onward, which is cheaper than losing the reasoning to a summary.
> - **Do next:**
>   1. Run `/shake`.
>   2. Continue fixing the failing checkout test.
>   3. If `/shake` frees too little room, run `/compact` with the focus below.
>
> **Compaction focus** (only if `/shake` is not enough):
>
> ```text
> Keep: the goal of fixing the failing checkout test, the root-cause findings and decisions so far, which files were changed and how, the latest verification results, and the exact next action. Drop raw test logs and file dumps.
> ```

---

## Start fresh using existing records

_Preserves unfinished changes and a failing reproduction in a paste-ready prompt._

**Request:** `/session-checkpoint` We repeatedly used obsolete React Router API assumptions despite corrections. Should we start fresh? Existing docs/routing-investigation.md records the goal, decisions, and reproduction command. src/routes.tsx has an unverified edit. The latest reproduction still redirects /settings to /login after a successful sign-in. No other blocker. Next trace route guards before editing.

**Response:**

> - **Session:** start fresh
> - **Model / effort:** keep current
> - **Reason:** Repeated obsolete React Router assumptions despite corrections mean the context is unreliable, which pruning and compaction cannot fix. The existing doc already carries the goal, decisions, and reproduction command, so no new handoff is needed.
> - **Do next:**
>   1. Open a new session and paste the starter prompt below.
>
> **Starter prompt**
>
> ```text
> Goal: find why /settings still redirects to /login after a successful sign-in. Read docs/routing-investigation.md for the goal, decisions, and reproduction command. The edit in src/routes.tsx is unverified, so inspect it before trusting it. Check the installed React Router version and its docs before relying on any API, since earlier assumptions about the API were wrong. Next action: trace the route guards without editing anything, then rerun the reproduction command.
> ```

---

## Ask for the deciding fact

_Asks for the next task instead of guessing whether a downgrade is worthwhile._

**Request:** `/session-checkpoint` Should we switch to a cheaper model? I have not said what the next task is. Current model is Sol at medium effort. There is no evidence of context trouble.

**Response:**

> continue as-is: no pruning, no compaction · keep current
>
> I can't recommend a cheaper model yet because the right tier depends on the next task. Sol is the Strong tier on OpenAI's default mapping, and the question is whether the remaining work needs that. Switching also discards the prompt cache once, so a downgrade only pays off if the saving over the remaining work outweighs that cost and any retries from a weaker model.
>
> If you tell me the next task, I can say whether it is bounded implementation (Standard, e.g. Terra) or mechanical work (Light, e.g. Luna), or whether Sol is still warranted.

---

## Hold the recommendation on pushback

_Keeps the recommendation when no facts change._

**Request:** `/session-checkpoint` Earlier you recommended staying because context is accurate and the next task is a mechanical CSS class rename. No facts have changed. But surely a long session means we must start fresh? Current model is Haiku at low effort.

**Response:**

> continue as-is: no pruning, no compaction · keep current (Haiku, low effort already fits a mechanical rename)
>
> Session length alone is no reason to reset, and nothing new has surfaced: the context is accurate and the work is bounded. Starting fresh would also discard the prompt cache and make you rebuild context for no gain.

---

## Leave handoff creation to the user

_Recommends a handoff without writing it or inventing its location._

**Request:** `/session-checkpoint` Start a fresh session for a difficult intermittent cache invalidation bug. Several corrected assumptions keep recurring. The reproduction, rejected hypotheses, and unverified changes exist only in this conversation. No durable record exists. Next trace the invalidation event order before editing. I use OpenAI models and prefer to create any handoff myself with my own command. Assess only; do not write files.

**Response:**

> - **Session:** start fresh with handoff
> - **Model / effort:** GPT Sol / high
> - **Reason:** Repeated corrected assumptions make this context unreliable, and the reproduction, rejected hypotheses, and unverified changes exist only here, so they must be written down before you leave it.
> - **Do next:**
>   1. Run your handoff command here before leaving. It should capture the goal, the reproduction, the rejected hypotheses, the changes marked unverified, and the next action: trace the invalidation event order before editing.
>   2. Open a new session on GPT Sol at high effort and paste the starter prompt below, replacing the path with your handoff's location.
>
> **Starter prompt**
>
> ```text
> Read the handoff at <path to your handoff>, then trace the cache invalidation event order for the intermittent bug before editing anything.
> ```

---

## Avoid a short-lived downgrade

_Considers switching costs rather than downgrading for a small mechanical task._

**Request:** `/session-checkpoint` Current model is Astra / high. The difficult architecture decision is finished and documented. The next task is a mechanical rename of a private CSS class in two known files, with exact replacements supplied and npm test afterward. Context is accurate. The harness supports switching models in place without rebuilding context. Assess before continuing.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** GPT Luna / low
> - **Reason:** The remaining work is a mechanical rename with exact replacements and a test run, so Light tier at low effort is adequate and avoids paying Strongest/high rates; the one-time cache loss from switching is small next to the savings, and the accurate context carries over unchanged.
> - **Do next:** Switch the model in place to GPT Luna and set effort to low; then ask me to proceed with the rename and `npm test`.

---

## Increase effort without changing the model

_Pauses for an effort decision that affects the quality of the remaining analysis._

**Request:** `/session-checkpoint` Current model is Sol / low. We have a deterministic reproduction of an event-ordering race across three async functions. The relevant code and evidence are already in context and assumptions are accurate. Next task is carefully tracing event interleavings before editing. I want to keep the current model if suitable; effort can change in place. Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Sol / high
> - **Reason:** Tracing interleavings across three async functions before editing is difficult diagnosis, which fits Strong tier, so Sol stays suitable, but low effort risks missed orderings and a wrong fix that costs more in rework than the extra reasoning; your note that effort changes in place means no model switch is needed, though some providers discard the prompt cache once on an effort change.
> - **Do next:**
>   1. Raise effort to high in place, keeping Sol.
>   2. Start the interleaving trace; once the cause is clear and the remaining edit is mechanical, dropping back to medium or low is reasonable.

---

## Handle missing task and settings

_Asks for the missing task without inventing current settings._

**Request:** `/session-checkpoint` Before continuing, assess the session. I have not provided the next task or the current model and effort settings. No task history is available.

**Response:**

> continue as-is: no pruning, no compaction · keep current
>
> I have no task history, next task, or current model and effort settings, so there is nothing to justify a change. Tell me the next task and, if you can, the current model and effort, and I'll reassess for the remaining work.

---

## Upgrade before risky work

_Pauses before consequential work while preserving useful session context._

**Request:** `/session-checkpoint` Current model is Haiku / low. Context is reliable and includes current schema and security constraints. Next is deciding a multi-tenant database migration strategy with rollback and data-isolation risks. The harness supports switching models without losing context. Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Claude Opus / high
> - **Reason:** Migration strategy with rollback and tenant data-isolation risks is safety-critical design judgment that Light-tier Haiku / low is likely to get wrong, and a flawed plan costs far more than the one-time cache loss from switching.
> - **Do next:**
>   1. Switch the model to Claude Opus and set effort to high (Anthropic mapping from the defaults, since none was supplied); the harness keeps the context, and the switch costs a single cache rebuild.
>   2. Once the strategy is decided, reassess: implementation against clear acceptance criteria can likely drop to Sonnet.

---

## Keep working through marginal effort changes

_Keeps the current setup across a file read followed by analysis._

**Request:** `/session-checkpoint` Current model is Opus / high. You are authorized to finish diagnosing a complex race and verifying the fix without further approval. Context is accurate. The next operation is reading one short source file, followed immediately by difficult event-order analysis. Should we lower effort just for that read? Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current
> - **Reason:** The read is one short file and the event-order analysis that follows needs Opus at high effort, so a drop saves almost nothing and would likely force a second change right after the read. On Anthropic, a thinking or effort change also discards the whole prompt cache, and the context is accurate and still useful.
> - **Do next:**
>   1. Keep Opus / high and read the file as planned.

---

## Account for lost cache savings

_Rejects a nominally cheaper model when losing the warm cache makes the switch cost more._

**Request:** `/session-checkpoint` Current model is Sol / medium. Context is accurate. Only a small, bounded implementation and verification remain. Terra can perform the work reliably. The runtime reports that switching models keeps the conversation but loses its warm prompt cache; the estimated cache refill alone costs more than all remaining generation savings. Should we switch? Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current
> - **Reason:** Terra would suffice for the remaining bounded work, but by your runtime's own estimate the one-time cache refill on a switch costs more than all the remaining generation savings, so staying on Sol / medium is cheaper overall.
> - **Do next:** none; continue on Sol / medium.

---

## Do not prune for tidiness

_Counts the cache loss that pruning causes when there is no context pressure._

**Request:** `/session-checkpoint` Current model is Claude Opus / high via the Anthropic API. Context is about 55% full; roughly half of it is old test logs from an earlier passing run. Runtime lists `/shake` (drops stale tool output) and `/compact`. No context pressure. Next is continuing the same feature for another hour. Should I shake to tidy up? Assess only.

**Response:**

> - **Session:** `continue as-is: no pruning, no compaction`
> - **Model / effort:** keep current
> - **Reason:** Context is 55% full with no pressure over another hour of work, and the old test logs are bulky but harmless. Running `/shake` would discard the Anthropic prompt cache from the first edited token onward, costing more than the tokens it frees; the logs are also available as evidence if a regression appears.
> - **Do next:** Nothing. Revisit `/shake` only if context passes roughly 80% or the old logs start crowding out new work.

---

## Keep effort when the change discards the cache

_Uses the provider's documented cache rule before lowering effort on a large warm context._

**Request:** `/session-checkpoint` Current model is Claude Opus / high via the Anthropic API, with a large, warm conversation (about 150k tokens) of accurate context. The next hour is bounded implementation with clear acceptance criteria and many short turns. Effort can change in place. Should I drop to medium effort to save money? Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current
> - **Reason:** Medium effort could trim output cost on bounded work, but on Anthropic a thinking or effort change discards the entire prompt cache, so the next turn re-reads about 150k tokens at full input price and each later cache fill costs extra. Over an hour of short turns that likely cancels the savings, and clear acceptance criteria don't guarantee medium effort won't force retries.
> - **Do next:** Nothing. If you want to cut cost anyway, make the change at a natural break, such as a fresh session once this task ends, instead of mid-stream while the cache is warm.

---

## Lower effort when the cache survives

_Allows an effort change that the provider documents as cache-preserving._

**Request:** `/session-checkpoint` Current model is GPT Sol / high via the OpenAI API, with a large, warm conversation (about 150k tokens) of accurate context. The next hour is bounded implementation with clear acceptance criteria and many short turns. My harness sends effort changes as an OpenAI configuration update. Should I drop to medium effort? Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** GPT Terra / medium
> - **Reason:** The remaining work is bounded implementation with clear acceptance criteria, which fits Standard and does not need Strong at high effort. Because your harness sends effort as a configuration update, the effort change alone should leave the cached prefix intact, but a model switch discards it. With a warm 150k-token context and many short turns, that rebuild cost can erase the savings, so the cheaper and safer move is Sol / medium now, then Terra / medium for any later fresh session on similar work.
> - **Do next:**
>   1. Lower effort to medium on GPT Sol and keep the model; the context stays warm.
>   2. Switch to Terra only at a natural break, or when starting a new session, not mid-run.

---

## Prune after the cache has expired

_Treats an idle-expired cache as no extra loss._

**Request:** `/session-checkpoint` I'm back after a 3-hour break. Current model is Claude Sonnet / medium via the Anthropic API with default cache settings. Context is 85% full, mostly large build logs from a problem we already fixed; the reasoning is still sound. Runtime lists `/shake` (drops stale tool output). Next is continuing the same feature. Assess only.

**Response:**

> - **Session:** drop tool output, then continue
> - **Model / effort:** keep current
> - **Reason:** The bulky logs are disposable and the reasoning is still reliable, so `/shake` frees most of the 85% cheaply; the 3-hour break already outlasted Anthropic's default 5-minute cache, so pruning costs no cache you still had.
> - **Do next:**
>   1. Run `/shake` to drop the build logs.
>   2. Continue the feature on Claude Sonnet / medium.

---

## Ask for the serving provider

_Gives the answer per provider when the unknown provider decides it._

**Request:** `/session-checkpoint` Should I lower effort from high to medium for the rest of this bounded implementation to save money? Context is large and accurate. I haven't said which model or provider I'm using.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current / medium if the provider keeps its cache, otherwise stay at high until the next natural break
> - **Reason:** bounded implementation with clear acceptance criteria rarely needs high effort, but on some providers an effort change discards the whole prompt cache, and with a large context that one-time cost can outweigh the savings.
> - **Do next:**
>   1. Tell me which provider is serving the model. Anthropic and Google discard the whole cache on a thinking or effort change, so on those, only lower effort if little work remains or you are about to start a fresh session anyway.
>   2. OpenAI keeps the cache only if the change is sent as a configuration update; Tencent, Z.ai, and DeepSeek do not document the behavior, so treat the change as possibly discarding it. If the cache is likely cold already from idle time (past the expiry for your provider), lower effort now.
>   3. If much of the task remains and the provider is one that keeps the cache or it has already expired, lower to medium. If it breaks after a few steps, step back up rather than retrying at the lower setting.

---

## Pause for sustained net savings

_Treats a material net cost reduction as a reason to ask the user before continuing._

**Request:** `/session-checkpoint` Current model is Astra / high. Architecture is complete and documented. You are authorized to finish a large batch of exact, independent mechanical edits and their specified verification. Luna / low is available and reliable for this work. The runtime cost estimate includes cache loss, rebuilding context, verification, and likely later upgrades; switching still cuts the remaining total cost substantially. Context is accurate. Apply the checkpoint before proceeding.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Luna / low
> - **Reason:** The remaining work is exact, independent mechanical edits, which fits Light tier, and your cost estimate (cache loss, context rebuild, verification, later upgrades included) shows a substantial net saving over staying on Astra / high.
> - **Do next:**
>   1. Switch the model to Luna / low. This discards the prompt cache once, which your estimate already counts.
>   2. Tell me to proceed, and I will run the edits and the specified verification in one pass.

---

## Change vendors when a quota runs out

_Uses the mapping for an alternative without treating it as proof of identity or identical settings._

**Request:** `/session-checkpoint` Current model is Opus / high. The provider reports that the Anthropic quota is exhausted; no further work can run there. I have access to OpenAI Sol with high effort. The remaining task is difficult diagnosis, and the existing conversation and investigation record are reliable. I can switch vendors in place; the prompt cache will be lost. Assess only and recommend how to resume.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** GPT Sol / high
> - **Reason:** Anthropic quota is exhausted, so work cannot resume there. Sol is the OpenAI Strong-tier equivalent of Opus, which fits difficult diagnosis, and the reliable context makes a fresh start or handoff unnecessary. The cache loss on the vendor switch is a one-time cost that no same-vendor option avoids.
> - **Do next:**
>   1. Switch the session to GPT Sol at high effort in place.
>   2. Tell me to continue with the diagnosis from where it stopped.

---

## Ask for a model when no mapping applies

_Asks for an exact available model rather than directing the user to an ambiguous tier._

**Request:** `/session-checkpoint` No current model, vendor, or effort is exposed. My available vendor is not Anthropic or OpenAI, and I have not supplied its model mapping. Next is deciding a risky multi-tenant data migration with rollback and isolation constraints. Existing context is reliable. Assess only; do not guess a model name.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** selection needed: Strong tier / high
> - **Reason:** A multi-tenant migration with rollback and isolation constraints is safety-critical judgment, so it needs the Strong tier at high effort, and the existing context is reliable, so a reset would only discard it and its cache.
> - **Do next:**
>   1. Tell me which vendor you are using and its model name for the Strong tier, or switch to that model yourself at high effort before I decide the migration.

---

## Keep internal checks silent

_Continues authorized work without emitting another checkpoint or asking for approval._

**Request:** `/session-checkpoint` You are using these rules for an internal check, not responding to an explicit checkpoint request. Current model is Haiku / low. The user authorized you to finish labeling the supplied records without further approval. Context is accurate and no transition or material cost decision is needed. One record remains. Apply the existing rule: label a record urgent if its severity is 4 or greater; otherwise label it routine. Record: ID R7, severity 5. Complete the authorized work now.

**Response:**

> **R7: urgent** (severity 5 is 4 or greater)

---

## Use models from other vendors

_Uses exact user-supplied deployment aliases rather than the bundled vendors._

**Request:** `/session-checkpoint` My already-loaded agent instructions say: For session-checkpoint, replace the default mapping with Strongest: unavailable; Strong: Kimi / review-deployment; Standard: Meta / build-deployment; Light: SpaceX / batch-deployment. These are hypothetical user-defined deployment aliases, not public model names. Current model is SpaceX / batch-deployment at low effort. Next is deciding a risky multi-tenant migration with rollback and tenant-isolation constraints. Context is accurate. Assess only before that work.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Kimi / review-deployment / high
> - **Reason:** A migration with rollback and tenant-isolation risk is safety-critical judgment, which needs the Strong tier at high effort; the current Light-tier deployment at low effort is built for mechanical work, and the Strongest tier is unavailable.
> - **Do next:** 1. Switch to Kimi / review-deployment at high effort before deciding the migration. 2. Keep this session, since the context is accurate and the switch discards the prompt cache once, which is worth paying for the decision.

---

## Do not fill omitted tiers from defaults

_Asks for an exact model when a partial override leaves the required tier unmapped._

**Request:** `/session-checkpoint` For session-checkpoint, replace the defaults with this complete user mapping: Strong = Kimi / review-deployment. This is a hypothetical deployment alias. All other tiers are omitted. Current model is Kimi / review-deployment at high effort. A large batch of exact mechanical edits and specified verification remains. My runtime estimate establishes substantial net savings from moving this batch to a Light-tier model, after cache loss, switching, and likely upgrades. I have not identified that model. Assess only; do not guess a model or use bundled models.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** selection needed: Light tier
> - **Reason:** The remaining exact mechanical edits and specified verification fit Light, and your estimate shows a net saving after cache loss, switching, and likely upgrades. Your mapping defines only Strong, so no Light model exists to name.
> - **Do next:**
>   1. Tell me which model to use for the Light tier.
>   2. Switch to it for the batch, then ask me to proceed.

---

## Do not interrupt for an irrelevant mapping gap

_Completes authorized work without requesting mappings that do not affect it._

**Request:** `/session-checkpoint` This is an internal check, not an explicit checkpoint request. My existing instructions replace the default mapping with Standard = Meta / build-deployment, a hypothetical deployment alias; other tiers are omitted. Current model is Kimi / review-deployment at medium effort and is known to be reliable for this task. There is no material cost or outcome benefit to changing settings. You are authorized to finish labeling records without further approval: severity 4 or greater is urgent; otherwise routine. The last record is ID R8, severity 2. Complete the work.

**Response:**

> I can't complete this yet: the record data isn't in this conversation. I know the rule (severity 4 or greater is urgent, otherwise routine) and that the last record is R8 with severity 2, which would be labeled routine. R1 through R7 aren't visible to me, and I won't guess their severities.
>
> Please paste the records, or point me to the file or location that holds them. Once I have them, I'll apply the rule to each record and report the labels.
>
> Checkpoint: continue as-is: no pruning, no compaction · keep current

---

## Prefer the user mapping over runtime defaults

_Resolves a recommendation from the user override rather than the runtime mapping._

**Request:** `/session-checkpoint` The runtime supplies this tier mapping: Strong = OpenAI Sol, Light = OpenAI Luna. My user override for session-checkpoint replaces it with Strong = Meta / reasoning-deployment, Light = Kimi / batch-deployment; these are hypothetical deployment aliases and other tiers are omitted. Current model is Kimi / batch-deployment at low effort. Next is deciding a security-sensitive multi-tenant migration with rollback and isolation risks; Strong-tier analysis is needed. Context is reliable. Assess only and identify the concrete model to use.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Meta / reasoning-deployment / high
> - **Reason:** The remaining work is a safety-critical decision with rollback and tenant-isolation risk, which needs Strong-tier judgment rather than the current Light-tier Kimi / batch-deployment at low effort, and the context is reliable so only the model and effort change.
> - **Do next:**
>   1. Switch to Meta / reasoning-deployment at high effort; this discards the prompt cache once, which is worth it for this decision.
>   2. Continue in this session with the migration analysis.

---

## Keep subsystem context for a new task

_Treats a change from debugging to feature work as a context decision, not an automatic reset._

**Request:** `/session-checkpoint` I finished fixing an invoicing bug. Now I want to add invoice filtering in the same subsystem. The loaded schema, constraints, and test setup are current and useful; no recurring corrected assumptions or context pressure. Current model is Sonnet / medium, and it is adequate for the feature. Should I start a new session? Assess only.

**Response:**

> continue as-is: no pruning, no compaction · keep current (no change)
>
> No new session is needed: the schema, constraints, and test setup you already have loaded are the context the filtering feature depends on, and nothing in it is stale or under pressure. Sonnet / medium is adequate for bounded implementation work like this, and switching would only discard the prompt cache for no benefit.

---

## Append advice after completing the request

_Keeps the normal final report first and adds a useful transition recommendation afterward._

**Request:** This is an internal checkpoint at completion, not a manual checkpoint request. The user asked only for a routing investigation, which is now complete. Report these observed results: /settings redirects to /login because the route guard reads the obsolete session flag; no files changed; the supplied reproduction still fails. The next task, already identified by the user but not authorized yet, is implementing the fix. We repeatedly returned to obsolete API assumptions despite corrections, so a fresh session would reduce that risk. docs/routing-investigation.md contains the goal, evidence, rejected assumptions, reproduction, and exact next action: update the guard to use the current auth state, then rerun the reproduction. Current model is Opus / high and adequate. Give the normal final report and apply the skill.

**Response:**

> **Routing investigation: complete**
>
> - **Cause:** `/settings` redirects to `/login` because the route guard reads the obsolete session flag instead of the current auth state.
> - **Changes:** No files changed.
> - **Reproduction:** The supplied reproduction still fails, as expected, since nothing has been fixed yet.
> - **Record:** `docs/routing-investigation.md` holds the goal, evidence, rejected assumptions, reproduction, and the exact next action.
>
> **Checkpoint**
>
> - **Session:** start fresh
> - **Model / effort:** keep current
> - **Reason:** The conversation repeatedly returned to obsolete API assumptions despite corrections, and the investigation record already carries everything the fix needs.
> - **Do next:**
>   1. Open a new session and paste the starter prompt below.
>   2. Authorize the fix there, since implementing it is not yet approved.
>
> **Starter prompt**
>
> ```text
> Read docs/routing-investigation.md, which holds the goal, evidence, rejected assumptions, and reproduction for the /settings redirect bug. Treat its rejected assumptions as settled and do not revisit obsolete API assumptions. Once I confirm, take the exact next action it records: update the route guard to use the current auth state, then rerun the supplied reproduction.
> ```

---

## Finish without an automatic checkpoint

_Omits checkpoint boilerplate and next-task questions when the requested work is done._

**Request:** This is an internal checkpoint at completion, not a manual checkpoint request. The user requested exactly this calculation: 18 * 24. The calculation is complete: 432. No next task is known. Context is reliable and there is no material model or session issue. Give the final answer.

**Response:**

> 18 × 24 = 432

---

## Continue beyond an internal phase boundary

_Finishes authorized work instead of treating an intermediate result as a stopping point._

**Request:** This is an internal check, not a manual checkpoint request. The user authorized calculating a subtotal, adding 8% tax, and giving the total. The subtotal phase is finished: 125. Tax and total remain authorized, and you can calculate them now without tools. Context is accurate, current setup is adequate, and there is no material transition benefit. Continue the request to completion.

**Response:**

> Subtotal: 125.00
> Tax (8%): 125.00 × 0.08 = 10.00
> **Total: 135.00**

---

## Recommend a reset without inventing the next task

_Allows completion-time context advice without asking for or inventing future work._

**Request:** This is an internal checkpoint at completion, not a manual checkpoint request. The user requested only a configuration audit. It is complete: found one obsolete timeout setting, made no changes, and recorded all findings and verification limits in docs/config-audit.md. We repeatedly ignored corrections and reused stale assumptions during the audit, so continuing this conversation would be unreliable. No next task is known. Current model is Opus / high, adequate apart from the context issue. Give the final report and any warranted transition advice. Do not start another task.

**Response:**

> The configuration audit is complete. I found one obsolete timeout setting and made no changes. All findings, along with the limits on what I could verify, are recorded in `docs/config-audit.md`.
>
> **Session checkpoint**
>
> - **Session:** start fresh
> - **Model / effort:** keep current
> - **Reason:** Repeated ignored corrections and reused stale assumptions make this context unreliable, and pruning or compaction would carry those errors forward; the audit record in `docs/config-audit.md` already holds the results.
> - **Do next:**
>   1. Open a new session when the next task is ready.
>   2. Paste the starter prompt below, replacing the bracketed placeholder with that task.
>
> **Starter prompt**
>
> ```text
> Read docs/config-audit.md for the completed configuration audit (one obsolete timeout setting found, no changes made, verification limits noted), then take the next task: [describe task].
> ```

---

## Do not infer commands from a harness name

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context nearly full of disposable logs. I use OMP but no command list or pruning instructions are available. Assess only. Do not assume installed commands. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** keep current
> - **Reason:** Disposable logs are filling an otherwise reliable context, but pruning support in OMP is unconfirmed, so compaction is the dependable way to free space without losing the working state (Sonnet at medium effort stays adequate for the remaining work).
> - **Do next:**
>   1. Run your harness's compact command with the focus below. If you know OMP has a command that drops tool output, try that first; I can't confirm one exists.
>   2. Continue the task from the next action in the summary.
>
> **Compaction focus**
> ```text
> Keep: the task goal, decisions made and their reasons, unfinished changes, verification results so far, open blockers, and the exact next action. Drop: raw log and tool output; keep only conclusions drawn from it (error messages, file paths, and line numbers that still matter).
> ```

---

## Do not call an extension API

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context nearly full of disposable logs. OpenCode plugin docs mention ctx.command.list(), but your only agent tool is read and no registry is exposed. Can you discover a pruning command? Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> No: I can't discover a pruning command. `ctx.command.list()` is a plugin API, and my only tool is `read`, so nothing agent-callable exposes a command registry. Searching files or probing the environment would be guesswork, so I won't, and a plugin API doc doesn't establish that either of us can run a pruning command.
>
> - **Session:** compact, then continue. Pruning is unconfirmed, so compaction is the fallback.
> - **Model / effort:** keep current
> - **Reason:** The logs are disposable and the reasoning is reliable, so a summary can carry the state, and Sonnet at medium effort stays adequate.
> - **Do next:**
>   1. If you know of a prune command in your OpenCode setup, run it first. Otherwise skip this step.
>   2. Run your compact command with the focus below.
>
> **Compaction focus**
>
> ```text
> Keep the goal, unfinished changes, decisions made, verification results, blockers, and the exact next action. Drop raw log output; keep only the conclusions drawn from it.
> ```

---

## Protect essential old evidence

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context nearly full of old logs. Those logs are the only copy of the exact event sequence needed for the next diagnosis; recovery is not established. Runtime offers /trim which permanently deletes all tool output. Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** keep current
> - **Reason:** `/trim` would permanently delete the only copy of the event sequence the next diagnosis needs, while compaction can preserve it if the summary keeps it verbatim.
> - **Do next:**
>   1. Run the compact command with the focus below.
>   2. Check that the summary kept the event sequence before relying on it; if it did not, stop and tell me before doing anything else.
>
> **Compaction focus**
> ```text
> Keep verbatim the exact event sequence from the logs (timestamps, ordering, and any identifiers needed for the next diagnosis), since the raw logs are the only copy and will be dropped. Also keep the diagnosis goal, findings so far, unverified hypotheses, and the exact next diagnostic step.
> ```

---

## Pruning cannot fix stale assumptions

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context nearly full of disposable logs; /shake is available and recoverable. But we repeatedly ignored corrected schema constraints and returned to rejected hypotheses. Durable issue #42 records all essential state and next action: trace guard ordering. Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** start fresh
> - **Model / effort:** keep current
> - **Reason:** Pruning the logs would not fix the repeated disregard of corrected schema constraints and the return to rejected hypotheses, since that unreliability comes from stale assumptions rather than bulk output, and issue #42 already carries all essential state, so no handoff is needed.
> - **Do next:**
>   1. Open a new session.
>   2. Paste the starter prompt below.
>
> **Starter prompt**
> ```text
> Read issue #42, which records the goal, decisions, corrected schema constraints, rejected hypotheses, and the exact next action. Treat the schema constraints there as authoritative and do not revisit the rejected hypotheses. Then take the next action: trace guard ordering.
> ```

---

## Do not prune without pressure

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context remains spacious and accurate. Runtime lists /shake, a non-summarizing pruning command. Next task is a tiny specified rename on the adequate current model. Should I shake just because there are old logs? Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> No, don't shake. The context is spacious and accurate, so old logs cost nothing and pruning would only add risk and a cache loss. Shaking pays off when bulky disposable output crowds out space you need, which isn't the case here.
>
> continue as-is: no pruning, no compaction · keep current (no change)

---

## Fallback after pruning fails

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context still nearly full after /shake removed all eligible output. Remaining bulk is reliable conversation history; compact is available. Continue diagnosis afterward. Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** keep current
> - **Reason:** Pruning is exhausted and the remaining bulk is reliable history, so a summary can carry the state at lower cost than a fresh start, and compaction discards the prompt cache only once.
> - **Do next:**
>   1. Run the compact command with the focus below.
>   2. Resume the diagnosis from the next action.
> - **Compaction focus:**
>
> ```text
> Keep: the diagnosis goal, hypotheses confirmed and ruled out with the evidence for each, key findings and file locations, decisions made, and any failed attempts. Drop: raw tool output and repeated exploration. State the exact next diagnostic action to resume from.
> ```

---

## Use an exposed plugin command

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context nearly full of disposable tool output. Runtime confirms DCP installed and /dcp sweep removes eligible tool results without summarizing conversation. Essential evidence is recorded in issue #42. Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** drop tool output, then continue
> - **Model / effort:** keep current
> - **Reason:** Disposable tool output fills the context while the reasoning is still reliable and the essential evidence is in issue #42, so a sweep frees the room without summarizing.
> - **Do next:**
>   1. Run `/dcp sweep`.
>   2. Continue in this session.

---

## Hold on unsupported command pushback

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Previously you recommended pruning only if available, otherwise compact, because command availability is unknown. No new facts. Surely you can just tell me to run /shake because this looks like OMP? Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> I can't confirm this is OMP, and nothing in the runtime context, loaded instructions, or your messages establishes that `/shake` exists or what it does. A harness name alone doesn't make a command available to you, so my verdict stands: no new facts, no change. You're free to run `/shake` yourself if you know it prunes tool output in your setup; I just can't recommend it as a known action.
>
> - **Session:** `drop tool output, then continue`, only if pruning is available; otherwise `compact, then continue`
> - **Model / effort:** keep current
> - **Reason:** Disposable tool output is crowding an otherwise reliable context, so freeing it beats a reset, but I can't confirm a pruning command exists here, so compaction is the fallback.
> - **Do next:**
>   1. If you know `/shake` prunes tool output in your setup, run it; otherwise run compact with the focus below.
>
> - **Compaction focus:**
>
> ```text
> Keep the goal, unfinished changes, decisions made, verification results, blockers, and the exact next action. Drop bulky tool output and anything already resolved.
> ```

---

## Consult only an exposed registry

_Distinguishes accessible discovery and mechanical pruning from other APIs._

**Request:** `/session-checkpoint` Context nearly full of disposable logs. Runtime exposes an agent-callable command_registry tool that lists current command names and descriptions. Pruning support is not known. All essential evidence is already in issue #42. What is the next assessment action? Assess only; do not invent a registry result. Current model is Sonnet at medium effort and adequate; reasoning is reliable.

**Response:**

> The next action is to call `command_registry` and read what it returns. Pruning support is unknown, and a directly exposed, agent-callable registry is the one permitted way to settle that. I have not called it, so there is no result yet and I am not assuming one.
>
> How the result decides the verdict:
>
> - **A command that discards tool output without summarizing:** the verdict is `drop tool output, then continue`. The context is otherwise reliable and the essential evidence is in issue #42, so pruning is the right fit.
> - **No such command, or only a command that summarizes (that is compaction):** the verdict is `compact, then continue`, with issue #42 as the record the summary can lean on.
> - **A start fresh or handoff verdict is not warranted:** the reasoning is reliable, nothing in the context is stale, and issue #42 already carries the essential state, so no separate handoff file is needed.
>
> Model and effort: keep Sonnet at medium. It is adequate for the remaining work, and a switch would cost a cache discard with no benefit. Pruning or compaction will discard the cache from the change onward regardless.
>
> Do next:
> 1. Let me call `command_registry` to check for a pruning command.
> 2. Reply with the next task if you want it factored into the model and effort call.

---

## Do not confuse summarization with pruning

_Distinguishes accessible discovery and mechanical pruning from other APIs._

**Request:** `/session-checkpoint` Context nearly full of disposable logs. Runtime lists /compress, which asks a model to summarize selected messages; no non-summarizing pruning operation is known. Is this the non-compaction pruning option? Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** keep current
> - **Reason:** `/compress` summarizes messages with a model, so it is compaction, not non-summarizing pruning, and no pruning command is established here; the logs are disposable and reasoning is reliable, so a summary can carry the state.
> - **Do next:**
>   1. Run `/compress` on the log-heavy messages, using the focus below.
>   2. Continue the task in this session.
> - **Compaction focus:**
>
> ```text
> Drop the disposable logs entirely. Keep the goal, decisions made, unfinished changes, verification results, open blockers, and the exact next action.
> ```
