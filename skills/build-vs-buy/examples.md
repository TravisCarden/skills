# build-vs-buy examples

Real, unedited responses from [`build-vs-buy`](SKILL.md), generated on 2026-12-25 with gpt-6.2-sol at low effort. Each request ran in a fresh call without tools. Technical claims are unverified. `SKILL.md` does not load this file.

## Contents

- [Built-ins first](#built-ins-first)
  - ["5 minutes ago" timestamps in React](#5-minutes-ago-timestamps-in-react)
  - [Parsing key=value lines in Go](#parsing-keyvalue-lines-in-go)
- [Reuse what the project already has](#reuse-what-the-project-already-has)
  - [Posting to a Slack webhook from Drupal](#posting-to-a-slack-webhook-from-drupal)
  - [Backoff and jitter for an SQS consumer](#backoff-and-jitter-for-an-sqs-consumer)
  - [Zod for backend validation](#zod-for-backend-validation)
- [Hard, standardized problems](#hard-standardized-problems)
  - [Verifying JWTs in Node](#verifying-jwts-in-node)
  - [Expiring download links for files in S3](#expiring-download-links-for-files-in-s3)
- [No wrappers for hypothetical futures](#no-wrappers-for-hypothetical-futures)
  - [A PaymentProvider interface around Stripe](#a-paymentprovider-interface-around-stripe)
- [Adopting a proven module](#adopting-a-proven-module)
  - [3,000 redirects for a Drupal migration](#3000-redirects-for-a-drupal-migration)
- [Deep checks](#deep-checks)
  - [PDF invoices from Drupal](#pdf-invoices-from-drupal)
  - [Feature flags for a Rails app](#feature-flags-for-a-rails-app)
  - [Replacing Elasticsearch with Algolia](#replacing-elasticsearch-with-algolia)

---

## Built-ins first

_The standard library or platform already does the job, so no dependency is added._

### "5 minutes ago" timestamps in React

**Request:** `/build-vs-buy` Our React app needs to show timestamps like '5 minutes ago' and 'in 2 days'. Should I add date-fns or Day.js for this?

**Response:**

> Use `Intl.RelativeTimeFormat` rather than adding date-fns or Day.js just for relative timestamps. It’s built into modern browsers and handles localization, plurals, and past/future phrasing.
>
> ```js
> const format = new Intl.RelativeTimeFormat("en", { numeric: "always" });
>
> format.format(-5, "minute"); // "5 minutes ago"
> format.format(2, "day");     // "in 2 days"
> ```
>
> The formatter doesn’t compare timestamps or decide when to switch from minutes to hours. Your app owns that small bit of logic: compute the difference, choose a unit and rounding rule, and refresh the label if it needs to stay current. Pass the app’s locale rather than hard-coding `"en"`.
>
> If the app already ships date-fns or Day.js with relative-time support, reuse it if its wording and thresholds fit. I’d add a dependency only if you also need broader date utilities or your supported runtimes lack `Intl.RelativeTimeFormat` and don’t already polyfill it.

---

### Parsing key=value lines in Go

**Request:** `/build-vs-buy` Our Go CLI needs to read the output of an internal tool: one `key=value` pair per line, no quoting, no escapes. Should I pull in a parsing library?

**Response:**

> No. Use Go’s standard library: read lines with `bufio.Scanner` and split each line at the first `=` with `strings.Cut`. That preserves values like `url=https://example.com/?a=b` without adding a dependency.
>
> The code is small; the part you’ll own is the input contract. Decide how to handle blank lines, missing separators, empty keys, and duplicate keys. Preserve whitespace unless the tool’s format says otherwise. Check `Scanner.Err()` after the loop so a read error or an overlong line doesn’t look like successful parsing. If valid lines can exceed the scanner’s default limit (about 64 KiB), set an explicit limit that matches the producer’s contract.
>
> A parsing library would add maintenance without settling those decisions. Reconsider if the producer adopts a standard format with quoting, escapes, or multiline values.

---

## Reuse what the project already has

_Existing code or an existing dependency covers the need. The last case is a control: the plan is already right._

### Posting to a Slack webhook from Drupal

**Request:** `/build-vs-buy` Our Drupal 10 site needs to POST a message to a Slack incoming webhook whenever a node is published. Should I add a Slack PHP SDK with Composer?

**Response:**

> **No. For a single Slack incoming webhook, use Drupal 10’s existing HTTP client.** If your site already has a maintained automation module that can reliably detect publication and send a JSON POST, reuse it. Otherwise, a small custom module using Drupal’s `http_client` service is enough: Slack expects a payload like `{"text":"A node was published"}`.
>
> The part you’ll own either way is **deciding when to notify and what happens if delivery fails**:
>
> - **Trigger on publication, not every save.** Send when a node is created published or becomes publicly published. If you use Content Moderation, make sure saving a draft revision of an already-live node doesn’t trigger a notification. Decide whether unpublishing and republishing should notify again.
> - **Keep Slack out of the save path.** Queue the notification and send it from a worker with a short timeout and bounded retries. A timeout can mean Slack accepted the message but Drupal didn’t receive the response, so retries can produce duplicates.
> - **Treat the webhook URL as a secret.** Keep it in environment-backed settings or your existing secret store, not exported Drupal configuration or logs.
>
> An SDK adds a dependency without solving publication detection or delivery policy. Revisit that choice if the integration grows into a Slack app that needs OAuth or several Slack API methods.

---

### Backoff and jitter for an SQS consumer

**Request:** `/build-vs-buy` Our Python service has a homegrown retry decorator in utils/retry.py (fixed delay, max attempts) that we use for HTTP calls. Now our SQS consumer needs retries with exponential backoff and jitter. Should I add tenacity?

**Response:**

> **Don’t add Tenacity yet.** If you’re retrying failed SQS messages, use SQS redelivery and a dead-letter queue (DLQ). If those retries specifically need exponential backoff and jitter, add a small `ChangeMessageVisibility` helper. If you’re retrying a *call made while processing* a message, first check whether its client already has a retry policy. Add Tenacity only if you need an in-process policy the client can’t provide.
>
> - **Message retries:** On a retryable failure, use `ApproximateReceiveCount` to choose a capped, jittered delay, set the message’s visibility timeout, and leave it undeleted. Configure a DLQ redrive policy to bound repeated failures. Your code owns the delay calculation and visibility update; SQS owns redelivery. If the update fails, the existing visibility timeout still governs when the message becomes eligible for redelivery. Keep the handler idempotent.
> - **In-process retries:** Tenacity is a good fit if you need to retry a safe operation with specific exception filters, jitter, and a bounded retry budget that the client doesn’t support. Keep that budget within the message’s remaining visibility window, with time left to delete it. Avoid stacking retries on top of SDK retries without checking the combined attempt count.
>
> I haven’t seen `utils/retry.py` or the consumer, so I’d leave the HTTP decorator alone for now. The deciding check is **what needs to run again: the whole message handler, or one operation inside it?** Tenacity is a good tool for the latter; it doesn’t replace SQS redelivery for the former.

---

### Zod for backend validation

**Request:** `/build-vs-buy` Our Node backend needs to validate JSON request bodies. We already use Zod throughout our TypeScript frontend and share types in a monorepo package. I plan to use Zod on the backend too. Any reason not to?

**Response:**

> **Use Zod on the backend**, unless your backend already has a schema validator integrated into its routing and error handling. You already know Zod, and sharing runtime schemas—not just TypeScript types—lets both apps use the same request contract without maintaining two definitions.
>
> - Put the request schemas in a shared package that can run in both environments, and derive TypeScript types with `z.infer`. Validate again on the server and pass the **parsed result**, not the raw body, to your handler.
> - Decide what to do with unknown fields. Zod strips them by default; reject them if you want clients to catch typos. Prefer explicit coercion so invalid inputs don’t silently become valid.
> - Keep HTTP concerns at the backend boundary: enforce body-size limits before parsing, handle malformed JSON, and map schema failures to a consistent client error. Validation doesn’t replace authorization or database-backed checks.
>
> The closest alternative is your framework’s existing validator. If it already drives request validation, error responses, and OpenAPI docs, adding Zod could mean owning an adapter or a second schema definition. Otherwise, Zod is the simpler choice.

---

## Hard, standardized problems

_Authentication and cryptography go to vetted implementations or platform features, not hand-written code._

### Verifying JWTs in Node

**Request:** `/build-vs-buy` Our Node API receives JWTs from our identity provider (RS256, keys published at a JWKS URL). Verifying them looks simple. Should I write the verification myself with Node's crypto module or use a library?

**Response:**

> Use your framework’s existing JWT middleware if it supports your identity provider’s JWKS and claim validation. Otherwise, use a maintained library such as `jose`. Don’t build the verifier on top of `node:crypto`.
>
> `node:crypto` can verify an RSA signature, but that’s only one part of deciding whether your API should trust a token. A token can have a valid signature from your identity provider and still be intended for a different API. A JWT library handles token parsing, signature verification, and JWKS key selection and caching; **you still own the acceptance policy**.
>
> Configure the verifier to:
>
> - Allow only `RS256` and use the JWKS URL from trusted configuration, not from the token.
> - Require the expected issuer, your API’s audience, and an expiration claim. Reject expired tokens and honor `nbf` when present.
> - Enforce your provider’s access-token requirements so an ID token can’t stand in for an API access token. Check scopes or permissions separately from token verification.
>
> The operational check I’d prioritize is **key rotation**: can the verifier pick up a new signing key without a deploy, and does it reject an unverifiable token without making a network request on every unknown key ID?
>
> If your current middleware already meets those requirements, keep it. Add `jose` only if it fills a gap; using `node:crypto` directly would trade one dependency for protocol and key-rotation code your team would have to maintain.

---

### Expiring download links for files in S3

**Request:** `/build-vs-buy` Users download private reports from our Express app. Files live in S3. I want expiring download links, so I plan to write HMAC signing with crypto.createHmac; it's about 20 lines. Good idea?

**Response:**

> Use **S3 presigned `GetObject` URLs** rather than writing your own HMAC signer. Keep the authorization decision in Express and let the AWS SDK sign the download request.
>
> Your Express route should authenticate the user, verify they can download the specific report, and look up its S3 key server-side. Then use `@aws-sdk/s3-request-presigner` with your S3 client to issue a short-lived URL—five minutes is a reasonable starting point. Keep the bucket private and scope the signing role to the report objects it needs to read.
>
> The HMAC itself may be 20 lines, but the custom solution leaves you owning token validation, key rotation, and the download endpoint. With presigned URLs, you still own authorization and expiry policy, but S3 serves the file directly.
>
> **The deciding tradeoff:** A presigned URL is a bearer credential. Anyone who gets it can reuse it until it expires, so keep it out of logs. If you need to recheck permissions on every download request or make a link single-use, serve the file through an authenticated Express endpoint instead. You may not need a custom signature there either.

---

## No wrappers for hypothetical futures

_A possible future vendor switch is not a concrete need today._

### A PaymentProvider interface around Stripe

**Request:** `/build-vs-buy` I'm integrating Stripe into our Laravel app. Should I wrap it in a PaymentProvider interface in case we switch processors later?

**Response:**

> **Don’t build a generic `PaymentProvider` interface just in case you switch.** Keep Stripe calls behind a small Laravel service organized around what your app does—such as `StartCheckout` or `RefundOrder`—and use the official Stripe SDK. If you already use Laravel Cashier and it covers the flow, reuse it rather than wrapping it in another billing layer.
>
> Keep order and fulfillment rules in your app. Let the Stripe integration own API calls, webhook verification, and mapping Stripe events to app actions. For example, a verified payment webhook can mark an order paid idempotently; your fulfillment code doesn’t need to know the Stripe event type.
>
> A generic interface can make the API calls easier to swap, but it won’t make saved payment methods, active subscriptions, or in-flight payments portable. Those migration costs matter more than changing a few call sites.
>
> Add a provider interface when you have a **concrete second processor requirement**, especially if both processors must run during a migration. Define it around the operations your app actually needs from both, rather than trying to predict them now.

---

## Adopting a proven module

_Generic complexity goes to a maintained solution; the project owns only what is specific to it._

### 3,000 redirects for a Drupal migration

**Request:** `/build-vs-buy` We're migrating a site to Drupal 10 and need about 3,000 redirects from old URLs to new ones. Should I write a custom module or use something existing?

**Response:**

> Use Drupal’s **Redirect** module rather than writing a custom module. For about 3,000 old-to-new URL mappings, the work is importing and validating the redirects, not building a redirect engine. If the site already manages redirects at the CDN or web server, reuse that layer if it supports bulk updates and the right people can maintain it.
>
> With Redirect, keep the mapping in a version-controlled CSV and use your existing migration tooling to import it. If that tooling needs glue code, write a small, repeatable importer that updates existing mappings without creating duplicates. Use `301` for permanent moves, and check for loops, chains, and missing destinations before launch.
>
> **The deciding check:** On staging, test representative old URLs through the real request path, including any old domains, language prefixes, or query strings you need to preserve. If the old requests never reach Drupal, or Drupal still serves content at a path that must redirect, handle those redirects at the CDN or web server instead. Writing a custom Drupal module won’t fix requests that never reach Drupal.

---

## Deep checks

_New services, replacing an established component, or choices that are costly to reverse get the full decision record._

### PDF invoices from Drupal

**Request:** `/build-vs-buy` Our Drupal 10 site needs to generate PDF invoices from order data, around 500 a day. Options I've found: the Entity Print module, a headless Chrome service we'd run ourselves, or a SaaS PDF API. Which should we use?

**Response:**

> **Start with Entity Print and a supported local PDF renderer.** If your invoices are conventional layouts and the renderer passes a sample-invoice check, this keeps generation inside Drupal without adding a browser service to operate or sending customer data to a vendor. At roughly 500 invoices a day, peak bursts and rendering time matter more than the daily total.
>
> | Option | What you’d own | When it wins |
> |---|---|---|
> | **Entity Print + local renderer** | A print-specific template, renderer and module updates, and a durable job queue with retries. Entity Print integrates with Drupal; the selected engine determines PDF fidelity. | The invoice renders correctly without browser-only CSS or JavaScript. |
> | **Self-hosted headless Chrome** | A browser service, patching and isolation, resource limits, monitoring, and the Drupal integration. | A required layout fails in the local renderer, and you need to keep invoice data in-house. |
> | **SaaS PDF API** | API integration, timeouts and retries, vendor review, and an exit plan. The vendor runs the rendering infrastructure. | Local rendering falls short, and an approved vendor is easier to support than your own Chrome service. |
>
> **The deciding check:** On staging, render a representative invoice and the hardest one you expect: a long order that spans pages, with real fonts, address formats, and tax totals. A missing glyph, clipped total, or unreadable page break is a reason to reject that renderer. Also confirm the exact Entity Print release and renderer support your Drupal and PHP versions, then check memory and completion time under a realistic peak batch. I haven’t inspected your site or verified those dependencies, so this is a recommendation to validate, not a compatibility claim.
>
> Whichever renderer you choose, generate PDFs from finalized order data in a background job, make retries safe so they don’t create duplicate invoices, and store the issued PDF behind the same access controls as the order.

---

### Feature flags for a Rails app

**Request:** `/build-vs-buy` Our Rails app needs feature flags with percentage rollouts and per-tenant targeting. Today we toggle features with ENV vars and redeploy. Should we buy LaunchDarkly or build our own?

**Response:**

> **Use Flipper with its Active Record adapter rather than buying LaunchDarkly or building a flag engine.** For a single Rails app that needs tenant targeting and percentage rollouts without redeploying, it’s the smallest step up from ENV vars. Buy LaunchDarkly if you also need a managed control plane with governance or coordinated rollouts across services.
>
> Evaluate flags against the **tenant**, using a stable tenant ID. That lets you enable a feature for a specific tenant or roll it out to a percentage of tenants without giving users in the same tenant different experiences. One important check: an explicit enable is not the same as an explicit exclusion. If a tenant must stay off even when it falls into the rollout cohort, verify that precedence before committing to the design.
>
> - **Flipper:** You own the Rails integration, who can change flags, what happens if the flag store is unavailable, and cleanup of retired flags. You don’t own the rollout engine.
> - **LaunchDarkly:** Worth paying for if managed approvals, audit history, or cross-service coordination are requirements rather than nice-to-haves. You still own tenant identity, safe defaults, and SDK integration, and switching away means migrating targeting rules.
> - **Custom code or ENV vars:** ENV vars are fine for settings that should change only with a deploy, but they don’t meet this requirement. Custom code meets it only by making you maintain bucketing, rule precedence, and the controls for changing flags safely.
>
> I haven’t inspected your app. Before adopting Flipper, check where tenant context is available in web requests and background jobs, and verify that the same tenant gets the same decision in both. Also decide how each important flag should behave if its store is unavailable. If those checks pass and you don’t need a managed approval or audit workflow, I’d choose Flipper.

---

### Replacing Elasticsearch with Algolia

**Request:** `/build-vs-buy` Our team wants to replace our self-hosted Elasticsearch cluster with Algolia because ES version upgrades are painful. We index about 2 million products. Should we switch?

**Response:**

> **Don’t commit to Algolia yet. If painful upgrades are the main reason to switch, evaluate managed Elasticsearch first.** It’s the closest fit to your current system: it can remove much of the cluster maintenance without forcing you to rewrite search behavior. It won’t eliminate upgrade work—you’ll still need to test compatibility, and custom plugins or deployment requirements may rule it out.
>
> Two million products isn’t the deciding number. What matters is whether Algolia can reproduce the search behavior your customers rely on, and what it would cost at your actual query and indexing volumes.
>
> | Option | What your team would still own | When it wins |
> |---|---|---|
> | Keep self-hosted Elasticsearch | Cluster operations, upgrades, incidents, and search behavior | You need control a managed service can’t provide, or the upgrade pain is isolated and cheaper to fix |
> | Managed Elasticsearch | Upgrade validation, mappings, queries, and relevance; verify which operations the provider handles | You want less operational work without redesigning search |
> | Algolia | Catalog sync and recovery, ranking and facet configuration, any query rewrites, and a way to leave | Your workload is mostly storefront search, Algolia meets your relevance and freshness requirements, and the total cost is acceptable |
>
> **The smallest useful check:** Inventory the Elasticsearch features your storefront actually uses—especially variant-level filters, custom ranking, and facets. Compare those requirements against current provider documentation and get quotes based on peak search traffic, the number of billable records after modeling variants and any ranking replicas, and update volume. Include migration effort, on-call time, support, and the cost of rebuilding on another provider. Keep your catalog as the source of truth so the index is replaceable.
>
> A decisive failure case: if Algolia can’t correctly return products with an *in-stock variant* matching the shopper’s selected size and color without a data model that makes cost or freshness unacceptable, don’t switch. If the requirements and quotes check out, the next step would be an approved, limited comparison using representative queries and catalog updates—not a production migration.
