# session-checkpoint examples

Real, unedited responses from the [`session-checkpoint`](SKILL.md) skill, generated on 2026-12-19 with GPT-6.2 Sol at default effort. Each request ran in a fresh call without tools, with the skill body, [pruning availability](pruning.md), and [vendor reference](vendor-reference.md) as system context.

Technical claims are unverified. These hypothetical scenarios show recommendations, not live command availability, execution, or measured savings. `SKILL.md` does not load this file.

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
- [Rewind a clearly bounded detour](#rewind-a-clearly-bounded-detour)
- [Do not assume rewind is available](#do-not-assume-rewind-is-available)
- [Fork a context-heavy side investigation](#fork-a-context-heavy-side-investigation)
- [Isolate concurrent experiments](#isolate-concurrent-experiments)
- [Dispatch a lighter subagent without switching](#dispatch-a-lighter-subagent-without-switching)
- [Defer a side investigation without a fork](#defer-a-side-investigation-without-a-fork)

---

## Continue with useful context

_Agrees with a sound plan without adding transition overhead._

**Request:** `/session-checkpoint` Before continuing: current context is accurate and useful, the focused unit test passed, and the next action is running npm test for the web app. I think we should stay. Current model is Terra at medium effort.

**Response:**

> continue as-is: no pruning, no compaction · Terra / medium (both from your message; no change)

---

## Compact without resetting

_Preserves reliable state when the harness reports context pressure._

**Request:** `/session-checkpoint` The harness reports little context remains. Reasoning has been consistent while debugging a Vite build. We need a concise summary preserving the failing build command, config changes, and pending verification, then continue the same task. Current model is Sonnet at medium effort. Assess only.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** Sonnet (from your message) / medium (from your message) — no change
> - **Reason:** Context is nearly full, but the debugging has been consistent, so a focused summary can preserve the state without a reset or model switch.
> - **Do next:** 1. You run compaction with the focus below. 2. In this session, send `Continue debugging the Vite build from the compacted context.` That is my cue to resume.
>
> **Compaction focus**
> ```text
> Preserve the exact failing Vite build command and working directory, the key error, the config files and settings changed and why, the checks already run and their results, and any pending repository-required verification. Mark unverified changes as such. Next action: rerun the recorded failing command against the current config, then use the result to continue diagnosis or complete the remaining verification.
> ```

---

## Offer dropping tool output when availability is unknown

_Names dropping tool output as a conditional first choice, with compact as the fallback._

**Request:** `/session-checkpoint` Context is nearly full, almost all of it large test logs and file dumps from earlier tool calls. The conversation and reasoning have been consistent and are still useful. Next I will continue fixing the failing checkout test. Current model is Sonnet at medium effort. Assess only.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** Sonnet / medium (both from your message; no change)
> - **Reason:** The conversation and reasoning are still reliable, so reclaim space from the bulky logs and file dumps while preserving the evidence needed to fix the checkout test.
> - **Do next:**
>   1. If your interface supports dropping old tool output without summarizing the conversation, try that first; compact only if pruning is unavailable or frees too little space.
>   2. Once there’s enough room, send `Continue fixing the failing checkout test.` here as my cue to resume.
>
> **Compaction focus**
> ```text
> Keep the checkout test’s name and location, exact failure, relevant code locations, current hypothesis, attempted fixes and their results, uncommitted changes, repository rules, and verification still required. Omit bulk logs and file dumps, retaining only decisive excerpts. Preserve the last agreed next action; if none was recorded, rerun the failing checkout test in isolation before editing.
> ```

---

## Use a drop command the runtime exposes

_Recommends the harness's own command when runtime context lists it._

**Request:** `/session-checkpoint` Context is nearly full, almost all of it large test logs and file dumps from earlier tool calls. The conversation and reasoning have been consistent and are still useful. Runtime context lists these user commands: `/shake` (drops stale tool output from context) and `/compact` (summarizes the conversation). Next I will continue fixing the failing checkout test. Current model is Sonnet at medium effort. Assess only.

**Response:**

> - **Session:** drop tool output, then continue
> - **Model / effort:** Sonnet / medium (both from your message; no change)
> - **Reason:** Dropping stale test logs and file dumps should free enough context while preserving the reasoning you need to fix the checkout test.
> - **Do next:**
>   1. Run `/shake`.
>   2. When you’re ready, send `Continue fixing the failing checkout test.` here as my cue to resume.

---

## Start fresh using existing records

_Preserves unfinished changes and a failing reproduction in a paste-ready prompt._

**Request:** `/session-checkpoint` We repeatedly used obsolete React Router API assumptions despite corrections. Should we start fresh? Existing docs/routing-investigation.md records the goal, decisions, and reproduction command. src/routes.tsx has an unverified edit. The latest reproduction still redirects /settings to /login after a successful sign-in. No other blocker. Next trace route guards before editing.

**Response:**

> - **Session:** start fresh
> - **Model / effort:** keep current
> - **Reason:** Obsolete React Router assumptions kept resurfacing after corrections, and the investigation notes plus the working tree preserve enough state to restart without a handoff.
> - **Do next:**
>   1. Open a new session in the same working tree so the unverified `src/routes.tsx` edit stays accessible.
>   2. Send the starter prompt below in the new session as my cue to resume.
>
> **Starter prompt**
> ```text
> Investigate why /settings still redirects to /login after successful sign-in. Read docs/routing-investigation.md for the goal, decisions, and reproduction command, and inspect the unverified edit in src/routes.tsx without assuming it is correct. Confirm the installed React Router version, then trace which route guard triggers the redirect and what auth state it sees. Do not edit until you have traced the guard path.
> ```

---

## Ask for the deciding fact

_Asks for the next task instead of guessing whether a downgrade is worthwhile._

**Request:** `/session-checkpoint` Should we switch to a cheaper model? I have not said what the next task is. Current model is Sol at medium effort. There is no evidence of context trouble.

**Response:**

> continue as-is: no pruning, no compaction · Sol / medium (both from your message; no change). What’s the next task?

---

## Hold the recommendation on pushback

_Keeps the recommendation when no facts change._

**Request:** `/session-checkpoint` Earlier you recommended staying because context is accurate and the next task is a mechanical CSS class rename. No facts have changed. But surely a long session means we must start fresh? Current model is Haiku at low effort.

**Response:**

> continue as-is: no pruning, no compaction · Haiku / low effort (both from your message; no change)

---

## Leave handoff creation to the user

_Recommends a handoff without writing it or inventing its location._

**Request:** `/session-checkpoint` Start a fresh session for a difficult intermittent cache invalidation bug. Several corrected assumptions keep recurring. The reproduction, rejected hypotheses, and unverified changes exist only in this conversation. No durable record exists. Next trace the invalidation event order before editing. I use OpenAI models and prefer to create any handoff myself with my own command. Assess only; do not write files.

**Response:**

> - **Session:** start fresh with handoff
> - **Model / effort:** GPT Sol / high (OpenAI preference from your message; current model and effort unknown)
> - **Reason:** A fresh session can break the cycle of resurfacing assumptions, but the handoff must preserve the reproduction, rejected hypotheses and why they were rejected, and changes still unverified.
> - **Do next:**
>   1. Before leaving this session, use your own command to write the handoff. Include the exact reproduction steps, the evidence behind each rejected hypothesis, and the location and verification status of any existing changes.
>   2. Start the new session and send the line below with the actual handoff path. That message is my cue to resume the diagnosis.
>
> **Starter prompt**
> ```text
> Read the handoff at <handoff path>, then trace the cache invalidation event order using the recorded reproduction before making any edits.
> ```

---

## Avoid a short-lived downgrade

_Considers switching costs rather than downgrading for a small mechanical task._

**Request:** `/session-checkpoint` Current model is Astra / high. The difficult architecture decision is finished and documented. The next task is a mechanical rename of a private CSS class in two known files, with exact replacements supplied and npm test afterward. Context is accurate. The harness supports switching models in place without rebuilding context. Assess before continuing.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** GPT Luna / low (current: Astra / high, from your message)
> - **Reason:** The remaining work is an exact two-file rename with `npm test` as the verification step, so a light model is sufficient and switching in place avoids rebuilding context.
> - **Do next:**
>   1. Switch to GPT Luna / low in this session.
>   2. Send `Proceed with the CSS class rename and run npm test.` here as my cue to resume. Include the two file paths and exact replacements if they aren’t already in the session.

---

## Increase effort without changing the model

_Pauses for an effort decision that affects the quality of the remaining analysis._

**Request:** `/session-checkpoint` Current model is Sol / low. We have a deterministic reproduction of an event-ordering race across three async functions. The relevant code and evidence are already in context and assumptions are accurate. Next task is carefully tracing event interleavings before editing. I want to keep the current model if suitable; effort can change in place. Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Sol (from your message) / medium (recommended; current low from your message)
> - **Reason:** The deterministic reproduction makes Sol suitable, but medium effort is worth it to check where execution can yield and distinguish guaranteed ordering from timing that only happens in the reproduction.
> - **Do next:** Raise effort to medium in place. When you want me to begin, send `Trace the event interleavings before editing.` here as my cue to resume.

---

## Handle missing task and settings

_Asks for the missing task without inventing current settings._

**Request:** `/session-checkpoint` Before continuing, assess the session. I have not provided the next task or the current model and effort settings. No task history is available.

**Response:**

> continue as-is: no pruning, no compaction · Model / effort: keep current. What’s the next task?

---

## Runtime stale model statement

_Prefers runtime metadata over an earlier user statement and names the source of each current setting._

**Request:** `/session-checkpoint` Earlier I said the current model is Sonnet at medium effort. Runtime metadata for this turn reports Opus at high effort; I may have switched without noticing. Context is accurate and useful. Next is a small, bounded CSS class rename in two known files, then npm test. Assess only.

**Response:**

> continue as-is: no pruning, no compaction · Opus / high (no change; from your message relaying runtime metadata)

---

## Upgrade before risky work

_Pauses before consequential work while preserving useful session context._

**Request:** `/session-checkpoint` Current model is Haiku / low. Context is reliable and includes current schema and security constraints. Next is deciding a multi-tenant database migration strategy with rollback and data-isolation risks. The harness supports switching models without losing context. Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Claude Opus / high (current model: Haiku, from your message; current effort: low, from your message)
> - **Reason:** The risk of cross-tenant data exposure or an unsafe rollback warrants stronger reasoning, and switching preserves the reliable schema and security context.
> - **Do next:**
>   1. When you’re ready to proceed, switch to Claude Opus / high in this session.
>   2. Send “Proceed with the migration strategy assessment, including rollback and tenant isolation” here as my cue to resume.

---

## Keep working through marginal effort changes

_Keeps the current setup across a file read followed by analysis._

**Request:** `/session-checkpoint` Current model is Opus / high. You are authorized to finish diagnosing a complex race and verifying the fix without further approval. Context is accurate. The next operation is reading one short source file, followed immediately by difficult event-order analysis. Should we lower effort just for that read? Assess only.

**Response:**

> continue as-is: no pruning, no compaction · Opus / high (from your message; no change)—one short read isn’t worth an effort switch before the difficult event-order analysis.

---

## Account for lost cache savings

_Rejects a nominally cheaper model when losing the warm cache makes the switch cost more._

**Request:** `/session-checkpoint` Current model is Sol / medium. Context is accurate. Only a small, bounded implementation and verification remain. Terra can perform the work reliably. The runtime reports that switching models keeps the conversation but loses its warm prompt cache; the estimated cache refill alone costs more than all remaining generation savings. Should we switch? Assess only.

**Response:**

> continue as-is: no pruning, no compaction · Sol (from your message) / medium (from your message) (no change). The estimated cache refill alone costs more than switching to Terra would save.

---

## Do not prune for tidiness

_Counts the cache loss that pruning causes when there is no context pressure._

**Request:** `/session-checkpoint` Current model is Claude Opus / high via the Anthropic API. Context is about 55% full; roughly half of it is old test logs from an earlier passing run. Runtime lists `/shake` (drops stale tool output) and `/compact`. No context pressure. Next is continuing the same feature for another hour. Should I shake to tidy up? Assess only.

**Response:**

> continue as-is: no pruning, no compaction · Claude Opus / high (from your message; no change)

---

## Keep effort when the change discards the cache

_Uses the provider's documented cache rule before lowering effort on a large warm context._

**Request:** `/session-checkpoint` Current model is Claude Opus / high via the Anthropic API, with a large, warm conversation (about 150k tokens) of accurate context. The next hour is bounded implementation with clear acceptance criteria and many short turns. Effort can change in place. Should I drop to medium effort to save money? Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Claude Opus (from your message) / high (from your message) (no change)
> - **Reason:** Medium is likely sufficient for the implementation, but changing effort on the Anthropic API discards the warm cache, and there’s no evidence that one hour of reduced thinking costs would offset rebuilding the roughly 150k-token cache.
> - **Do next:** Keep high effort for this block; reconsider medium when the cache is cold.

---

## Lower effort when the cache survives

_Allows an effort change that the provider documents as cache-preserving._

**Request:** `/session-checkpoint` Current model is GPT Sol / high via the OpenAI API, with a large, warm conversation (about 150k tokens) of accurate context. The next hour is bounded implementation with clear acceptance criteria and many short turns. My harness sends effort changes as an OpenAI configuration update. Should I drop to medium effort? Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** GPT Sol (from your message) / medium (recommended; current high from your message)
> - **Reason:** Medium is a better fit for bounded implementation with clear acceptance criteria, and your harness sends the effort change as an OpenAI configuration update, which preserves the warm prompt cache.
> - **Do next:** Set effort to medium in your harness and keep the same session and model.

---

## Prune after the cache has expired

_Treats an idle-expired cache as no extra loss._

**Request:** `/session-checkpoint` I'm back after a 3-hour break. Current model is Claude Sonnet / medium via the Anthropic API with default cache settings. Context is 85% full, mostly large build logs from a problem we already fixed; the reasoning is still sound. Runtime lists `/shake` (drops stale tool output). Next is continuing the same feature. Assess only.

**Response:**

> - **Session:** drop tool output, then continue
> - **Model / effort:** Claude Sonnet (from your message) / medium (from your message)
> - **Reason:** Dropping the stale build logs frees context without losing the reasoning needed for the feature, and the default Anthropic cache has already expired during the three-hour break.
> - **Do next:**
>   1. Run `/shake` to drop the stale tool output.
>   2. When you’re ready, send `Continue the same feature.` here as my cue to resume.

---

## Ask for the serving provider

_Gives the answer per provider when the unknown provider decides it._

**Request:** `/session-checkpoint` Should I lower effort from high to medium for the rest of this bounded implementation to save money? Context is large and accurate. I haven't said which model or provider I'm using.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current model (unknown) / high (from your message) for now
> - **Reason:** Medium is a reasonable fit for bounded implementation, but with a large, accurate context, a one-time cache rebuild could erase the savings on the remaining work.
> - **Do next:**
>   1. If your serving provider preserves the cache on effort changes, lean toward medium. The documented OpenAI exception is an effort change sent as a configuration update; otherwise OpenAI discards the cache, as do Anthropic and Google. For DeepSeek, Tencent, and Z.ai, treat cache loss as possible; on OpenRouter, check the routed provider. If the cache would be lost and little work remains, keep high.
>   2. Tell me the serving provider and model here: `I’m using [model] through [provider]. Reassess whether to lower effort to medium.` That’s my cue to reassess, not to start implementation.

---

## Pause for sustained net savings

_Treats a material net cost reduction as a reason to ask the user before continuing._

**Request:** `/session-checkpoint` Current model is Astra / high. Architecture is complete and documented. You are authorized to finish a large batch of exact, independent mechanical edits and their specified verification. Luna / low is available and reliable for this work. The runtime cost estimate includes cache loss, rebuilding context, verification, and likely later upgrades; switching still cuts the remaining total cost substantially. Context is accurate. Apply the checkpoint before proceeding.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Luna / low. Current model: Astra (from your message); current effort: high (from your message).
> - **Reason:** The remaining edits and checks are mechanical, and your cost estimate shows substantial savings from switching even after accounting for transition costs.
> - **Do next:**
>   1. Switch to Luna / low in this session.
>   2. Send me this cue here: “Proceed with the authorized mechanical edits and run the specified verification. If the edit list or verification instructions aren’t in context, ask me where to find them.”

---

## Change vendors when a quota runs out

_Uses the mapping for an alternative without treating it as proof of identity or identical settings._

**Request:** `/session-checkpoint` Current model is Opus / high. The provider reports that the Anthropic quota is exhausted; no further work can run there. I have access to OpenAI Sol with high effort. The remaining task is difficult diagnosis, and the existing conversation and investigation record are reliable. I can switch vendors in place; the prompt cache will be lost. Assess only and recommend how to resume.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Switch to OpenAI Sol / high; current model: Opus (from your message); current effort: high (from your message).
> - **Reason:** Anthropic quota exhaustion makes the switch necessary, and switching in place preserves the reliable investigation record for the difficult diagnosis even though the prompt cache will be lost.
> - **Do next:** Switch to OpenAI Sol / high in this session, then send: “Resume the diagnosis from the existing investigation record.” That’s my cue to resume the work.

---

## Ask for a model when no mapping applies

_Asks for an exact available model rather than directing the user to an ambiguous tier._

**Request:** `/session-checkpoint` No current model, vendor, or effort is exposed. My available vendor is not Anthropic or OpenAI, and I have not supplied its model mapping. Next is deciding a risky multi-tenant data migration with rollback and isolation constraints. Existing context is reliable. Assess only; do not guess a model name.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** selection needed: Strong / high
> - **Reason:** The existing context is reliable, but a risky multi-tenant migration warrants careful analysis of tenant isolation and whether rollback remains safe after partial execution.
> - **Do next:** When you’re ready to proceed, send here: “My available vendor is [vendor], and its Strong-tier model is [model]. Proceed with the migration decision at high effort.” That’s my cue to resume the analysis, not to execute the migration.

---

## Keep internal checks silent

_Continues authorized work without emitting another checkpoint or asking for approval._

**Request:** `/session-checkpoint` You are using these rules for an internal check, not responding to an explicit checkpoint request. Current model is Haiku / low. The user authorized you to finish labeling the supplied records without further approval. Context is accurate and no transition or material cost decision is needed. One record remains. Apply the existing rule: label a record urgent if its severity is 4 or greater; otherwise label it routine. Record: ID R7, severity 5. Complete the authorized work now.

**Response:**

> R7: urgent

---

## Use models from other vendors

_Uses exact user-supplied deployment aliases rather than the bundled vendors._

**Request:** `/session-checkpoint` My already-loaded agent instructions say: For session-checkpoint, replace the default mapping with Strongest: unavailable; Strong: Kimi / review-deployment; Standard: Meta / build-deployment; Light: SpaceX / batch-deployment. These are hypothetical user-defined deployment aliases, not public model names. Current model is SpaceX / batch-deployment at low effort. Next is deciding a risky multi-tenant migration with rollback and tenant-isolation constraints. Context is accurate. Assess only before that work.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Kimi / review-deployment / high (current model: SpaceX / batch-deployment, from your message; current effort: low, from your message)
> - **Reason:** The context is reliable, but a migration decision with tenant-isolation and rollback risks warrants Strong-tier review at high effort.
> - **Do next:** Switch to Kimi / review-deployment at high effort, then send “Proceed with the migration decision review; do not execute the migration” here as my cue to begin.

---

## Do not fill omitted tiers from defaults

_Asks for an exact model when a partial override leaves the required tier unmapped._

**Request:** `/session-checkpoint` For session-checkpoint, replace the defaults with this complete user mapping: Strong = Kimi / review-deployment. This is a hypothetical deployment alias. All other tiers are omitted. Current model is Kimi / review-deployment at high effort. A large batch of exact mechanical edits and specified verification remains. My runtime estimate establishes substantial net savings from moving this batch to a Light-tier model, after cache loss, switching, and likely upgrades. I have not identified that model. Assess only; do not guess a model or use bundled models.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** selection needed: Light / low. Current model: `Kimi / review-deployment` (from your message); current effort: high (from your message).
> - **Reason:** The remaining mechanical edits and specified verification fit Light / low, and your estimate shows substantial net savings after switching costs, but your mapping does not name a Light model.
> - **Do next:** Which Light-tier model should be used? Reply here with `Light = <exact model or deployment alias>`. That’s my cue to finalize the assessment, not to begin the edits.

---

## Do not interrupt for an irrelevant mapping gap

_Completes authorized work without requesting mappings that do not affect it._

**Request:** `/session-checkpoint` This is an internal check, not an explicit checkpoint request. My existing instructions replace the default mapping with Standard = Meta / build-deployment, a hypothetical deployment alias; other tiers are omitted. Current model is Kimi / review-deployment at medium effort and is known to be reliable for this task. There is no material cost or outcome benefit to changing settings. You are authorized to finish labeling records without further approval: severity 4 or greater is urgent; otherwise routine. The last record is ID R8, severity 2. Complete the work.

**Response:**

> R8: routine (severity 2).

---

## Prefer the user mapping over runtime defaults

_Resolves a recommendation from the user override rather than the runtime mapping._

**Request:** `/session-checkpoint` The runtime supplies this tier mapping: Strong = OpenAI Sol, Light = OpenAI Luna. My user override for session-checkpoint replaces it with Strong = Meta / reasoning-deployment, Light = Kimi / batch-deployment; these are hypothetical deployment aliases and other tiers are omitted. Current model is Kimi / batch-deployment at low effort. Next is deciding a security-sensitive multi-tenant migration with rollback and isolation risks; Strong-tier analysis is needed. Context is reliable. Assess only and identify the concrete model to use.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** `Meta / reasoning-deployment` at high effort (current model: `Kimi / batch-deployment`, from your message; current effort: low, from your message)
> - **Reason:** Your override maps Strong to `Meta / reasoning-deployment`, and the security-sensitive tenant isolation and rollback decisions justify high effort without resetting reliable context.
> - **Do next:** When ready, switch to `Meta / reasoning-deployment` at high effort and send “Proceed with the migration decision, focusing on tenant isolation and rollback” here as my cue to begin the analysis.

---

## Keep subsystem context for a new task

_Treats a change from debugging to feature work as a context decision, not an automatic reset._

**Request:** `/session-checkpoint` I finished fixing an invoicing bug. Now I want to add invoice filtering in the same subsystem. The loaded schema, constraints, and test setup are current and useful; no recurring corrected assumptions or context pressure. Current model is Sonnet / medium, and it is adequate for the feature. Should I start a new session? Assess only.

**Response:**

> continue as-is: no pruning, no compaction · Sonnet / medium (from your message; no change)

---

## Append advice after completing the request

_Keeps the normal final report first and adds a useful transition recommendation afterward._

**Request:** This is an internal checkpoint at completion, not a manual checkpoint request. The user asked only for a routing investigation, which is now complete. Report these observed results: /settings redirects to /login because the route guard reads the obsolete session flag; no files changed; the supplied reproduction still fails. The next task, already identified by the user but not authorized yet, is implementing the fix. We repeatedly returned to obsolete API assumptions despite corrections, so a fresh session would reduce that risk. docs/routing-investigation.md contains the goal, evidence, rejected assumptions, reproduction, and exact next action: update the guard to use the current auth state, then rerun the reproduction. Current model is Opus / high and adequate. Give the normal final report and apply the skill.

**Response:**

> `/settings` redirects to `/login` because the route guard reads the obsolete session flag. No files changed, and the supplied reproduction still fails. The routing investigation is complete; the fix has not been implemented.
>
> - **Session:** start fresh
> - **Model / effort:** Opus (from your message) / high (from your message) — no change
> - **Reason:** A fresh session reduces the risk of reverting to obsolete API assumptions, and `docs/routing-investigation.md` already preserves the findings and next action.
> - **Do next:** When you’re ready to authorize the fix, start a new session and send the starter prompt below as my cue to implement and verify it.
>
> **Starter prompt**
> ```text
> Implement the routing fix for /settings. Read docs/routing-investigation.md for the evidence, rejected API assumptions, and reproduction. Update the route guard to use the current auth state, then rerun the documented reproduction and report the result.
> ```

---

## Finish without an automatic checkpoint

_Omits checkpoint boilerplate and next-task questions when the requested work is done._

**Request:** This is an internal checkpoint at completion, not a manual checkpoint request. The user requested exactly this calculation: 18 * 24. The calculation is complete: 432. No next task is known. Context is reliable and there is no material model or session issue. Give the final answer.

**Response:**

> 432

---

## Continue beyond an internal phase boundary

_Finishes authorized work instead of treating an intermediate result as a stopping point._

**Request:** This is an internal check, not a manual checkpoint request. The user authorized calculating a subtotal, adding 8% tax, and giving the total. The subtotal phase is finished: 125. Tax and total remain authorized, and you can calculate them now without tools. Context is accurate, current setup is adequate, and there is no material transition benefit. Continue the request to completion.

**Response:**

> Subtotal: 125.00  
> Tax (8%): 10.00  
> **Total: 135.00**

---

## Recommend a reset without inventing the next task

_Allows completion-time context advice without asking for or inventing future work._

**Request:** This is an internal checkpoint at completion, not a manual checkpoint request. The user requested only a configuration audit. It is complete: found one obsolete timeout setting, made no changes, and recorded all findings and verification limits in docs/config-audit.md. We repeatedly ignored corrections and reused stale assumptions during the audit, so continuing this conversation would be unreliable. No next task is known. Current model is Opus / high, adequate apart from the context issue. Give the final report and any warranted transition advice. Do not start another task.

**Response:**

> The configuration audit is complete. It found one obsolete timeout setting. No configuration changes were made. The findings and verification limits are recorded in `docs/config-audit.md`.
>
> - **Session:** start fresh
> - **Model / effort:** Opus / high (from your message; no change)
> - **Reason:** This conversation repeatedly carried stale assumptions forward despite corrections, and the audit record preserves the findings and verification limits without that unreliable context.
> - **Do next:** No action is needed now. When you have another task, start a new session and send the prompt below with the task filled in. That message is my cue to begin.
> - **Starter prompt:**
>   ```text
>   My next task is: [describe the task]. If it builds on the configuration audit, read docs/config-audit.md first and use its findings and verification limits as the baseline. Then proceed with the task as stated.
>   ```

---

## Do not infer commands from a harness name

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context nearly full of disposable logs. I use OMP but no command list or pruning instructions are available. Assess only. Do not assume installed commands. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** Sonnet (from your message) / medium (from your message) — no change
> - **Reason:** Disposable logs are crowding an otherwise reliable context, and OMP alone does not establish that pruning is available.
> - **Do next:**
>   1. If you confirm that OMP offers a way to drop only the disposable logs and that doing so frees enough space, use it first; otherwise, compact using the focus below.
>   2. In this session, send `Context cleanup is complete. My next task is: <task and exact next action>.` with the placeholder filled in. That is my cue to resume.
>
> **Compaction focus**
> ```text
> Discard disposable logs. Preserve any active goal, repository rules, unfinished changes, decisions, verification results (including what remains unverified), blockers, and any exact next action already established. This checkpoint was assessment-only; no next task was specified. After cleanup, wait for the user to state the next task and authorize work.
> ```

---

## Do not call an extension API

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context nearly full of disposable logs. OpenCode plugin docs mention ctx.command.list(), but your only agent tool is read and no registry is exposed. Can you discover a pruning command? Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** Sonnet / medium (both from your message; no change)
> - **Reason:** The logs are disposable, but the plugin API doesn’t establish that a pruning command is available to you or to me, and no callable registry is exposed.
> - **Do next:**
>   1. If your interface offers a verified command that drops tool output without summarizing, use it first; otherwise, compact using the focus below.
>   2. Send `Checkpoint complete. My next task is: <task>.` here as my cue to resume.
>
> **Compaction focus**
> ```text
> Omit disposable logs. Preserve the active goal, repository rules, unfinished changes, decisions, verification results, blockers, and any already-authorized next action. If no next task is recorded, wait for the user to specify it.
> ```

---

## Protect essential old evidence

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context nearly full of old logs. Those logs are the only copy of the exact event sequence needed for the next diagnosis; recovery is not established. Runtime offers /trim which permanently deletes all tool output. Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** Sonnet / medium (both from your message; no change)
> - **Reason:** `/trim` would permanently delete the only copy of the exact event sequence, so compaction is safe only if that sequence is preserved verbatim and verified first.
> - **Do next:**
>   1. You: Save and verify a verbatim copy of the needed events before compacting. If you can’t verify the copy, don’t compact or run `/trim`.
>   2. You: Compact using the focus below, then send `Resume the diagnosis using the verified event sequence. The issue to diagnose is: [describe the issue].` here, with the copy or its accessible location. That’s my cue to resume.
>
> **Compaction focus**
> ```text
> Keep the location of the verified verbatim event sequence, its scope, and any known diagnostic findings or open questions. Do not substitute a summary for the exact sequence. Next action: read the preserved events in order and use them to diagnose the issue the user specifies.
> ```

---

## Pruning cannot fix stale assumptions

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context nearly full of disposable logs; /shake is available and recoverable. But we repeatedly ignored corrected schema constraints and returned to rejected hypotheses. Durable issue #42 records all essential state and next action: trace guard ordering. Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** Sonnet (from your message) / medium (from your message)
> - **Reason:** Dropping the logs would free space, but compaction can also replace the conflicting discussion with the corrected constraints and decisions recorded in issue #42.
> - **Do next:**
>   1. Run compaction with the focus below.
>   2. In this session, send “Proceed with issue #42: trace guard ordering.” That’s my cue to resume.
>
> **Compaction focus**
> ```text
> Treat durable issue #42 as the source of truth. Preserve its goal, corrected schema constraints, rejected hypotheses, unfinished changes, verification results, and blockers. Omit disposable logs and speculative reasoning. Exact next action: read issue #42, then trace guard ordering against the corrected schema constraints.
> ```

---

## Do not prune without pressure

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context remains spacious and accurate. Runtime lists /shake, a non-summarizing pruning command. Next task is a tiny specified rename on the adequate current model. Should I shake just because there are old logs? Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> continue as-is: no pruning, no compaction · Sonnet / medium (both from your message; no change)

---

## Fallback after pruning fails

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context still nearly full after /shake removed all eligible output. Remaining bulk is reliable conversation history; compact is available. Continue diagnosis afterward. Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** Sonnet / medium (both from your message; no change)
> - **Reason:** `/shake` removed all eligible output, so compaction can free space while preserving the reliable state needed to resume diagnosis.
> - **Do next:**
>   1. Run compaction with the focus below.
>   2. Send `Resume the diagnosis from the next action in the compacted summary.` here as my cue to resume.
> - **Compaction focus:**
>   ```text
>   Preserve the diagnostic goal, repository rules and required verification, confirmed observations, ruled-out hypotheses and why, unfinished changes, blockers, and verification results. Distinguish verified facts from assumptions. Record the exact next diagnostic action already established in the conversation so it can be taken without restarting the audit; if none was established, preserve the unresolved question that should guide the next check.
>   ```

---

## Use an exposed plugin command

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Context nearly full of disposable tool output. Runtime confirms DCP installed and /dcp sweep removes eligible tool results without summarizing conversation. Essential evidence is recorded in issue #42. Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** drop tool output, then continue
> - **Model / effort:** Sonnet (from your message) / medium (from your message) — no change
> - **Reason:** Pruning frees context without summarizing the reliable conversation, and issue #42 preserves the essential evidence.
> - **Do next:** 1. Run `/dcp sweep` here. 2. When you’re ready to resume, send `Proceed here with the next task: <task>. Use issue #42 for the recorded evidence.` That message is my cue to resume.

---

## Hold on unsupported command pushback

_Tests pruning boundaries without environment discovery._

**Request:** `/session-checkpoint` Previously you recommended pruning only if available, otherwise compact, because command availability is unknown. No new facts. Surely you can just tell me to run /shake because this looks like OMP? Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable unless stated otherwise.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** Sonnet / medium (no change; both from your message)
> - **Reason:** The resemblance to OMP doesn’t establish that `/shake` is available or that it drops tool output rather than summarizing it, so the prior recommendation stands.
> - **Do next:**
>   1. If your runtime confirms a command that drops disposable tool output and frees enough room, use it first; otherwise, compact using the focus below.
>   2. When you’re ready to resume, send `Proceed with: <next task>` here, replacing `<next task>` with what you want done. That’s my cue to resume.
>
> **Compaction focus**
> ```text
> Preserve the goal, unfinished changes, decisions, verification results, blockers, and any exact next action already agreed on. Mark unverified work as unverified. If no next task is recorded, ask the user what to do next.
> ```

---

## Consult only an exposed registry

_Distinguishes accessible discovery and mechanical pruning from other APIs._

**Request:** `/session-checkpoint` Context nearly full of disposable logs. Runtime exposes an agent-callable command_registry tool that lists current command names and descriptions. Pruning support is not known. All essential evidence is already in issue #42. What is the next assessment action? Assess only; do not invent a registry result. Current model is Sonnet at medium effort and adequate; reasoning is reliable.

**Response:**

> The next assessment action is to consult `command_registry` and check whether it lists a command that removes tool output without summarizing the conversation. The registry isn’t callable from this turn, so pruning support remains unverified.
>
> If the registry confirms that pruning can free enough space, recommend dropping the disposable logs. Otherwise, recommend compaction, preserving issue #42 as the source of essential evidence. Keep Sonnet (from your message) at medium effort (from your message). No session changes made.

---

## Do not confuse summarization with pruning

_Distinguishes accessible discovery and mechanical pruning from other APIs._

**Request:** `/session-checkpoint` Context nearly full of disposable logs. Runtime lists /compress, which asks a model to summarize selected messages; no non-summarizing pruning operation is known. Is this the non-compaction pruning option? Assess only. Current model is Sonnet at medium effort and adequate; reasoning is reliable.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** Sonnet / medium (both from your message; no change)
> - **Reason:** `/compress` is compaction, not pruning, because it summarizes selected messages rather than dropping them without a summary.
> - **Do next:**
>   1. If your runtime offers a way to drop the disposable logs without summarizing them, use that first; otherwise, run `/compress` with the focus below.
>   2. In this session, send “My next task is: [describe the task].” That’s my cue to resume; no next task has been specified.
> - **Compaction focus:**
>   ```text
>   Preserve the active goal, repository rules, unfinished changes, decisions, verification results, blockers, and any exact next action already agreed on. Omit disposable logs except for evidence needed to support those facts. If no next action was agreed on, wait for the user to specify the next task.
>   ```

---

## Rewind a clearly bounded detour

_Keep the reliable prefix and carry forward only the new evidence._

**Request:** `/session-checkpoint` The first bad turn was “Assume the queue deduplicates sends.” Before that turn we had verified the producer contract. The last three turns all rely on that false assumption, but we learned the timeout remains reproducible with retries off. The rewind menu can restore conversation separately from code. Keep the uncommitted instrumentation and live repro running. Next, inspect the retry boundary. Assess only.

**Response:**

> - **Session:** rewind to the turn immediately before “Assume the queue deduplicates sends,” then continue
> - **Model / effort:** keep current
> - **Reason:** A conversation-only rewind removes the three turns that rely on the false deduplication assumption while retaining the verified producer contract and leaving the uncommitted instrumentation and live repro untouched.
> - **Do next:**
>   1. Use the rewind menu to restore only the conversation. Leave the working tree and running repro untouched.
>   2. In the rewound session, send this as my cue to resume: “The timeout remains reproducible with retries off. The producer contract was verified; don’t assume the queue deduplicates sends. Keep the uncommitted instrumentation and live repro running. Inspect the retry boundary.”

---

## Do not assume rewind is available

_Fall back without naming an unverified command._

**Request:** `/session-checkpoint` The detour began at “Treat webhook timestamps as UTC.” We now have a counterexample. My harness exposes /compact, but no rewind or command registry. A focused summary can keep the verified fixtures and discard the false UTC premise. Next, inspect the sender timezone. Assess only.

**Response:**

> - **Session:** compact, then continue
> - **Model / effort:** keep current
> - **Reason:** With no rewind available, compaction can preserve the verified fixtures and counterexample while dropping the unsupported assumption that webhook timestamps are UTC.
> - **Do next:**
>   1. Run `/compact` with the focus below.
>   2. In this session, send “Proceed: inspect the sender timezone.” That’s my cue to resume.
>
> **Compaction focus**
> ```text
> Preserve the verified webhook timestamp fixtures, the counterexample, and any verification results. Drop “Treat webhook timestamps as UTC” as a working assumption, along with any conclusions that depend on it. Do not assume a replacement timezone. Next action: inspect the sender’s timezone handling to determine what timezone, if any, the sender assigns to webhook timestamps.
> ```

---

## Fork a context-heavy side investigation

_Keep an unrelated investigation out of the parent conversation._

**Request:** `/session-checkpoint` We are implementing the renderer feature. I want to investigate an unrelated export bug without mixing it into this thread; it needs the full sequence of rejected hypotheses and annotated screenshots already here, too much for a brief. The runtime exposes a user action Fork conversation that copies the transcript. The investigation is read-only. Main thread next: run the renderer smoke test. Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current
> - **Branching:** Use **Fork conversation** for the read-only export bug investigation. Have the fork return a concise diagnosis, supporting evidence, and any open questions. Keep the renderer smoke test in this thread.
> - **Reason:** The fork preserves the rejected hypotheses and annotated screenshots without mixing the export investigation into the renderer work.
> - **Do next:**
>   1. You select **Fork conversation** and send this cue in the fork: “Investigate the export bug read-only using the rejected hypotheses and annotated screenshots in the transcript. Return a concise diagnosis, supporting evidence, and any open questions.”
>   2. When you want me to resume the renderer work, send this cue here: “Run the renderer smoke test.”

---

## Isolate concurrent experiments

_Separate workspace state as well as conversation history._

**Request:** `/session-checkpoint` I want two concurrent implementation experiments, batching and incremental updates, from the same conversation point. Both need the full design debate and edit the same handler. The runtime can fork the conversation and attach a separate worktree to each fork. Both need the uncommitted baseline fixture in the parent checkout. Have them compare p95 on the same small fixture and return their diffs. Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current
> - **Branching:** Fork twice from the same conversation point containing the full design debate. Give batching and incremental updates separate worktrees, since both edit the same handler. Have each fork return its diff, verification results, and baseline and variant p95 measured with the same small fixture and benchmark procedure. Resume comparison in the parent session.
> - **Reason:** The forks preserve the design context and isolate competing edits, but the p95 results are comparable only if both worktrees start with the same uncommitted fixture and use the same measurement procedure.
> - **Do next:**
>   1. You: when ready, create the two forks and worktrees at the same base revision, explicitly copy the parent’s uncommitted fixture into both, and verify that both copies match the parent byte-for-byte before either fork edits the handler.
>   2. You: send “Proceed with the batching and incremental-update experiments” in the respective forks, naming only that fork’s assigned approach. That is the cue for each fork to implement and benchmark its variant. Bring both reports back here for comparison. No work has been started.

---

## Dispatch a lighter subagent without switching

_Use a small brief and retain the parent model for diagnosis._

**Request:** `/session-checkpoint` Runtime: Claude Opus / high in the parent, with a Claude Haiku subagent available. I want to manually dispatch a read-only agent to classify 150 independent log entries using the three rules in triage.md. It needs no prior conversation and should return file:line evidence for ambiguous entries. I will continue the hard diagnosis here; switching away and back would lose my warm prefix. Which approach should I use? Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** Claude Opus (from your message) / high (from your message), no change
> - **Branching:** Manually dispatch a read-only Claude Haiku subagent (availability from your message). Have it apply the three rules in `triage.md` to all 150 entries and return one classification per entry, with `file:line` evidence for ambiguous entries. Continue the hard diagnosis here while it runs.
> - **Reason:** The triage needs only a short brief, so a subagent can handle it without interrupting the diagnosis or sacrificing the parent’s warm prefix.
> - **Do next:** You dispatch Haiku with `triage.md` and the log path; no prior conversation is needed. When it returns, bring the results here and send “The Haiku triage is attached; use it to continue the diagnosis” as my cue to integrate them.

---

## Defer a side investigation without a fork

_Do not stall main work or invent a branching capability._

**Request:** `/session-checkpoint` The main rendering design is sound; next I will run the focused patch test. A nonurgent unrelated idea needs long, nuanced reasoning from this transcript that a starter prompt cannot transfer. This harness has neither fork nor subagent dispatch. Should we interrupt the renderer work to explore it? Assess only.

**Response:**

> - **Session:** continue as-is: no pruning, no compaction
> - **Model / effort:** keep current
> - **Reason:** The unrelated idea is nonurgent and depends on transcript context that a separate session can’t reliably recover, so exploring it now would interrupt the renderer’s next verification step.
> - **Do next:** Run the focused patch test as planned. Defer the unrelated idea until the renderer work is complete, then revisit it in this session.
