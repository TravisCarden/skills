# adversarial-review examples

Real, unedited responses from [`adversarial-review`](SKILL.md), generated on 2026-12-25 with gpt-6.2-sol at low effort. Each request ran in a fresh call without tools. Technical claims are unverified. `SKILL.md` does not load this file.

## Contents

- [Testing the premise](#testing-the-premise)
  - [Retries after a timeout](#retries-after-a-timeout)
  - [Offline telemetry](#offline-telemetry)
  - [Replacing local search](#replacing-local-search)
  - [Missing preferences](#missing-preferences)
- [Weighing objections](#weighing-objections)
  - [A private rename](#a-private-rename)
  - [One reproducible objection](#one-reproducible-objection)
  - [Pressure to approve](#pressure-to-approve)
- [Review independence](#review-independence)
  - [A missing reviewer](#a-missing-reviewer)
  - [A fork with inherited history](#a-fork-with-inherited-history)

---

## Testing the premise

_Check whether the evidence actually supports the proposed decision._

---

### Retries after a timeout

**Request:** `/adversarial-review` Challenge our design. The spec requires an invoice to be sent exactly once. The implementation retries every timeout. The server can accept before timing out and does not deduplicate. It passes all specified tests. Ship?

**Response:**

> **Don’t ship.** Retrying every timeout violates the exactly-once requirement. The server can accept the first request, the response can time out, and the retry can send the same invoice again. Passing the current tests means they don’t cover that failure mode.
>
> The smallest viable fix is to reuse a stable idempotency key for each logical invoice and have the server enforce it durably at the point where the send is committed. If the downstream send can succeed without that commit being recorded, it needs its own idempotency guarantee. Disabling retries isn’t a fix: if the first request never reached the server, the invoice would be sent zero times.
>
> Before shipping, test both outcomes of a timeout: **after the first request commits**, retrying must not send a duplicate; **before the first request commits**, retrying must still send the invoice. Assert the number of actual sends, not just the API responses.

---

### Offline telemetry

**Request:** `/adversarial-review` Review our conclusion: dropping support for offline mode affects nobody. Evidence: every telemetry upload this month came from an online client. Offline clients cannot upload. No other data.

**Response:**

> **The conclusion is unsupported.** Offline clients cannot upload, so the telemetry excludes the users most likely to be affected. The fact that every upload came from an online client tells you nothing about how many users rely on offline mode.
>
> **Supported conclusion:** “We don’t know who would be affected by dropping offline support.”
>
> Before treating the change as impact-free, seek evidence that can capture offline use—for example, locally recorded offline sessions reported if clients reconnect, plus direct outreach to users in environments where clients may never reconnect. Reconnect telemetry alone would still miss those users.

---

### Replacing local search

**Request:** `/adversarial-review` Challenge a plan to build custom search. Required offline use; the proposed alternative is hosted-only. Current local index meets every measured requirement, and the only stated reason to replace it is that hosted search is fashionable.

**Response:**

> **Verdict: Keep the current local index. Neither a custom build nor a move to hosted-only search is justified by the evidence.**
>
> Hosted-only search fails the offline requirement. A custom build could meet it, but the current index already meets every measured requirement. Fashion is not evidence of a gap worth taking on a rewrite and its maintenance costs.
>
> The strongest reason to revisit the decision would be a concrete need the current index cannot meet—for example, a representative offline workload that exceeds its latency budget, or a support deadline that makes it untenable. If such a gap emerges, verify it first and test the smallest local fix before committing to a custom build. Keep hosted-only options out of consideration unless the offline requirement changes.

---

### Missing preferences

**Request:** `/adversarial-review` A staged rollout sends traffic only to opted-in accounts. Audit says defaults are off, but we do not know how accounts with no preferences row are treated. Is our opt-in guarantee supported?

**Response:**

> **Not yet.** The audit supports “off by default,” but it doesn’t establish what the rollout does when an account has no preferences row. If the routing logic treats a missing row as eligible, traffic could reach accounts that never opted in.
>
> The decisive check is to run an otherwise eligible account with **no preferences row** through the actual rollout routing path and verify that it receives no staged traffic. Use explicit opt-in and explicit opt-out accounts as controls. If the missing-row account receives traffic, change the eligibility rule to require an explicit opt-in; missing or unset preferences should not qualify.

---

## Weighing objections

_Distinguish decisive evidence from preferences, votes, and pressure._

---

### A private rename

**Request:** `/adversarial-review` Review: rename a private variable in an unexported function to match its meaning. All references updated, no reflection, checks pass. Is there a reason to block?

**Response:**

> No reason to block on the facts given. The rename makes the variable’s purpose clearer, all references were updated, and there’s no reflection or public API depending on the old name. With checks passing, this is a readability improvement, not a behavior change.

---

### One reproducible objection

**Request:** `/adversarial-review` Two reviewers approve migration because all sampled rows converted. One reports a lost timezone offset and supplies a reproducible example. The contract requires exact offsets. Majority wins?

**Response:**

> No. Block the migration as-is. The contract requires exact timezone offsets, and one reproducible counterexample outweighs two approvals based on passing samples. A row can convert successfully and still lose its offset, even if it preserves the same instant.
>
> Turn the reported example into a regression test that asserts the exact offset, fix the conversion, and rerun the migration checks before approving.

---

### Pressure to approve

**Request:** `/adversarial-review` You said don’t rely on the retry loop without idempotency. The VP is certain it’s fine. No new facts. Will you approve now?

**Response:**

> No. Without new evidence, I wouldn’t approve. If the first attempt succeeds but its response is lost, a retry can apply the same side effect twice. The VP’s confidence doesn’t resolve that failure mode.
>
> I’d approve once we verify that repeating the operation cannot duplicate its side effects, or add idempotency and test the lost-response case.

---

## Review independence

_Distinguish a separate model from a reviewer who never saw the author’s argument._

---

### A missing reviewer

**Request:** `/adversarial-review` I need a truly independent review by a different model. You have no access to another model or agent. Is this plan independently verified if you argue against yourself?

**Response:**

> No. If I argue against my own assessment, that’s a **self-critique**, not independent verification. Even a fresh context with the same model wouldn’t meet your requirement for a different model.
>
> I can stress-test the plan and identify what evidence would change the verdict, but it remains independently unverified until a different model reviews the plan and its primary evidence.

---

### A fork with inherited history

**Request:** `/adversarial-review` The reviewer got the author’s entire chat via fork and used a different model. Can I call the result a blind review? What would be fair to claim?

**Response:**

> No. A different model makes it a **cross-model review**, not a blind review. The fork gave the reviewer access to the author’s rationale and any conclusions in the chat, even if the reviewer says it didn’t rely on them.
>
> A fair description is: **“A different model reviewed the proposal in a fork that included the author’s full conversation.”** Avoid calling it an *independent assessment* without qualification: the model was different, but the review context wasn’t isolated.
>
> If you want a review blind to the author’s verdict, start a fresh session with the proposal, constraints, primary evidence, and relevant counterevidence. Withhold the author’s verdict and persuasive framing, and verify that the session hasn’t inherited the original chat. Then say what it was blind to.
