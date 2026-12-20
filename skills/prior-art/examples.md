# prior-art examples

Real responses from the final [`prior-art`](SKILL.md) skill, generated on December 20, 2026 with GPT-6.2 Sol (default effort). Each request ran separately with no tools. Technical claims in the responses are unverified.

This file is for readers. `SKILL.md` does not reference or load it.

## Contents

- [Borrow only what fits](#borrow-only-what-fits)
  - [Family medical records](#family-medical-records)
  - [Recurring calendar events](#recurring-calendar-events)
  - [A common HTTP error format](#a-common-http-error-format)
- [Compare what could actually work](#compare-what-could-actually-work)
  - [Customer addresses](#customer-addresses)
  - [Order webhooks](#order-webhooks)
  - [Medication storage in an openEHR repo](#medication-storage-in-an-openehr-repo)
  - [Lab results at an existing FHIR boundary](#lab-results-at-an-existing-fhir-boundary)
- [Keep ordinary work simple](#keep-ordinary-work-simple)
  - [Global feature flags](#global-feature-flags)
  - [Fixing an existing recurrence bug](#fixing-an-existing-recurrence-bug)
  - [Planning implementation after approval](#planning-implementation-after-approval)

---

## Borrow only what fits

_A standard can supply the missing cases without becoming the entire design._

### Family medical records

**Request:** `/prior-art` Quick check: I'm building a small app to track my family's medical records: conditions, medications, lab results, and appointments. What established model should inform the database design?

**Response:**

> Use **HL7 FHIR R4 as a reference model**, not as your database schema. For a small family app, ordinary relational tables are enough. Borrow FHIR’s distinctions where they prevent ambiguity; add a FHIR export layer only if you need to exchange records with another system.
>
> | What you track | FHIR model | Distinction worth keeping |
> |---|---|---|
> | Conditions | `Condition` | When a condition began is not necessarily when it was recorded. An active condition and a confirmed diagnosis are also separate facts. |
> | Medications | `MedicationRequest`, `MedicationStatement` | What was prescribed can differ from what someone reports taking or has stopped taking. |
> | Lab results | `Observation`, `DiagnosticReport` | A report can group several results. Keep each result’s unit and any reference range supplied by the lab. |
> | Appointments | `Appointment`, `Encounter` | A booking is not a visit that happened. Canceled and missed appointments still belong in the schedule history. |
>
> Keep **who the record is about** separate from **who entered it or can access it**. A parent may manage a child’s record, but the child is still the subject of the medical data.
>
> If a specific clinic or patient portal needs to exchange data with the app, check its required FHIR version and profiles before committing to an exchange format. That’s a reason to conform at the boundary, not to copy the full FHIR model into your database.

---

### Recurring calendar events

**Request:** `/prior-art` Quick check: Design the data model for weekly events and events on the second Tuesday of the month. Support moved or cancelled occurrences and attendees in different time zones.

**Response:**

> Use a small recurrence model based on **RFC 5545 (iCalendar)**: a series defines the schedule, and exceptions move or cancel individual occurrences. Keep the two patterns you need—weekly on a weekday and monthly on the second Tuesday—rather than implementing the full recurrence standard.
>
> - **Give the series one scheduling time zone.** If the intent is “9 a.m. in New York,” generate occurrences at 9 a.m. New York time and display the resulting instant in each attendee’s zone. Attendees may see their local meeting time shift when their region changes clocks on a different date. Use a named zone, not a fixed UTC offset.
> - **Identify exceptions by the original occurrence.** This is iCalendar’s `RECURRENCE-ID` model. A move changes when the occurrence happens, not which occurrence it is. Keep a cancellation as an explicit exception so expanding the series doesn’t bring it back.
> - **Define the daylight-saving edge cases.** Under RFC 5545, a recurrence rule skips a generated local time that doesn’t exist during a spring-forward gap. If a local time occurs twice during fall-back, it refers to the first occurrence. Follow those rules if calendar interoperability matters.
>
> Before settling the stored model: **Should every series stay anchored to its scheduling zone’s wall clock, or do you also need series that stay fixed in UTC?** Those choices produce different schedules across daylight-saving changes.

---

### A common HTTP error format

**Request:** `/prior-art` Quick check: Our REST API returns a different error format at each endpoint. Recommend a common approach. Some existing clients may depend on the old formats.

**Response:**

> Use **RFC 9457 Problem Details** (`application/problem+json`) as the common error format. Preserve legacy formats for existing clients and make Problem Details opt-in through your existing API versioning or negotiation mechanism. Change the default only at a version boundary or after you’ve verified that affected clients have migrated.
>
> - **Make errors machine-readable.** Use stable `type` URIs for errors clients need to distinguish. Keep `title` and `detail` for humans; clients shouldn’t parse them. For field validation, define one documented extension that all endpoints use.
> - **Preserve HTTP semantics.** Keep the actual HTTP status authoritative and retain headers such as `Retry-After` and `WWW-Authenticate` where applicable. Don’t expose stack traces or internal details.
> - **Treat the old error shape as part of the contract.** If the API already has versioning, use it for the rollout. Otherwise, explicit `Accept: application/problem+json` is a lighter opt-in; don’t treat a missing `Accept` header or `*/*` as consent to change formats.

---

## Compare what could actually work

_The recommendation turns on a real difference in requirements or what the repo already does._

### Customer addresses

**Request:** `/prior-art` Quick check: I need to store customer shipping addresses for our order system. What model should I start with?

**Response:**

> Start with a **plain, country-aware shipping address**, and save a **snapshot on the order** when the customer confirms it. Keep any reusable address in the customer’s address book separate, so edits there don’t change where an existing order is supposed to ship.
>
> The useful prior art is **UPU S42**: take the lesson that address components and formatting vary by country, without adopting the full standard. Keep the country explicit, allow multiple address lines, and don’t require a state or postal code everywhere. Preserve the address as entered, including non-Latin characters, and format it for the destination rather than assuming a US-style layout.
>
> If you only ship domestically, start with the fields your carriers actually require. Move to a more structured, country-specific model only if carrier validation or label generation requires it; otherwise, map to the carrier’s format at the integration boundary.

---

### Order webhooks

**Request:** `/prior-art` Quick check: Design the public payload and delivery behavior for order-state webhooks. Some customers mirror order state; others may need to act on every transition. We may already have customers consuming an existing envelope.

**Response:**

> **Preserve the existing envelope if customers already depend on it. Use one event to serve both audiences only if each transition can carry the resulting state and be recovered after a delivery gap.** Otherwise, keep the state-update feed and offer a separate durable transition feed to customers who need to act on every change.
>
> The key distinction is that mirrors can skip intermediate states; automation may not. If an order goes from paid to shipped to delivered, a mirror can apply `delivered` and ignore a late `shipped` notification. A fulfillment integration may still need to process `shipped`. A current-state API can repair the mirror, but it can’t recover that missed transition.
>
> - **For mirrors:** Make it possible to recognize a newer order revision and ignore stale deliveries. Provide a way to resync current state after an outage.
> - **For transition consumers:** Give each transition a stable identity across retries and a per-order position. If you promise every transition, make gaps detectable and recoverable through replay or history for a documented retention window. If subscriptions filter transitions, don’t make consumers guess whether a gap was filtered or missed.
> - **For delivery:** Expect duplicates and out-of-order arrival. Document what counts as acknowledgment, how long retries continue, and what recovery is available after retries stop. Don’t imply exactly-once processing.
>
> **Prior art:** CloudEvents is an established envelope model. It’s worth considering for a new public contract, but it doesn’t define order-transition semantics or delivery guarantees. Replacing a live envelope just to conform would create a migration without solving either problem. **Unverified:** whether the existing envelope is live and what consumers rely on.
>
> Before fixing the payload or delivery contract: **What envelope and guarantees, if any, are customers already using? And must transition consumers be able to recover every transition after an outage, or is bounded retry with current-state resync enough?**

---

### Medication storage in an openEHR repo

**Request:** `/prior-art` Quick check: Our backend stores clinical data as openEHR compositions in EHRbase. We are considering new Postgres tables for a medications feature, modeled on FHIR MedicationRequest. Which direction should we take?

**Response:**

> **Keep medication orders in openEHR/EHRbase as the clinical source of truth.** Use an openEHR medication-order template, map to FHIR `MedicationRequest` if an API or integration needs it, and add Postgres tables only for a derived read model or app-specific workflow state. Choose a separate authoritative store only if the feature is meant to be an independent prescribing service that owns the order lifecycle.
>
> The overlap is at the storage layer: a FHIR-shaped table that owns medication orders would create a second clinical record model alongside openEHR. A FHIR API over openEHR does not create that conflict. The hard part of two writable stores is deciding which record wins when an order is amended, stopped, or entered in error, and preserving its history. Also keep requests distinct from what was dispensed or administered.
>
> **Unverified:** whether your existing templates cover the prescribing lifecycle you need. Check that first, especially order status and intent, dosage timing and tapering, and repeats or substitution. If the gap is query performance, use a rebuildable projection. If the gap is clinical meaning that the template cannot represent, resolve that before committing to either stored model.

---

### Lab results at an existing FHIR boundary

**Request:** `/prior-art` Quick check: We store clinical data in openEHR and expose a FHIR R4 API. How should lab results map from the existing store to that API without introducing another clinical data store?

**Response:**

> Keep openEHR as the source of truth and expose a **read-only FHIR R4 projection**. Map individual lab results to `Observation`, and use `DiagnosticReport` when the source identifies a lab report or report-level grouping. Link the report to its results through `DiagnosticReport.result`. You don’t need a second clinical store: generate resources from openEHR, and add a rebuildable search index only if on-demand queries can’t meet your API’s search or performance requirements.
>
> | What openEHR records | FHIR R4 projection |
> |---|---|
> | A lab report with its own identity, status, or conclusion | `DiagnosticReport` referencing the result observations. Don’t assume one openEHR composition equals one report. |
> | An independently meaningful analyte result | `Observation`, with its code, typed value, units, interpretation, and reference range where recorded. Use LOINC and UCUM where mappings are validated; preserve the source coding. |
> | A panel whose members are independently meaningful | If the API needs a panel `Observation`, group members with `hasMember`. Use `component` for values that belong to one observation and aren’t independently reported. |
> | A recorded specimen | `Specimen`, referenced by the report or individual result as appropriate. Don’t assume every result in a report used the same specimen. |
>
> The main pitfalls are **identity, status, and time**. Derive stable FHIR IDs from durable source identities, not list positions or version IDs, so a correction can update the same logical resource. Map report and observation statuses separately rather than copying the report status onto every result. Keep collection or clinically relevant time distinct from release time, and use `dataAbsentReason` only when the source actually records why an observation value is missing.
>
> Map from the **deployed openEHR templates** to the **FHIR profiles your API promises**, rather than building a generic archetype-to-resource converter. The key local check is whether those templates preserve report grouping and durable result identity across corrections. Where they don’t, don’t infer either from composition boundaries or row order.

---

## Keep ordinary work simple

_A simple design stays simple; reuse of implementation code is a separate decision._

### Global feature flags

**Request:** `/prior-art` Quick check: I need a table for global on/off flags: name, enabled, and updated_at. No targeting or rollouts. Does an established model buy me anything?

**Response:**

> Use the plain table. With only global on/off flags, an established model won’t simplify the data or its semantics.
>
> OpenFeature is relevant if you later want a standard API for evaluating flags across providers, but it doesn’t prescribe how to store them. For now, make `name` unique and decide whether an unknown name means “off” or a configuration error.

---

### Fixing an existing recurrence bug

**Request:** `/prior-art` Quick check: We already use iCalendar recurrence semantics. A weekly meeting fixed at 9 a.m. in New York appears an hour late after the March clock change. Our code expands the series from a UTC start. What should change?

**Response:**

> Expand the recurrence at **9:00 a.m. in `America/New_York`**, then convert each occurrence to UTC. The meeting is fixed to New York wall-clock time, not to a UTC hour.
>
> That’s already part of iCalendar’s recurrence model (RFC 5545): use a local `DTSTART` with `TZID=America/New_York` as the recurrence anchor. At 9:00 a.m., the UTC time is 14:00 before the spring change and 13:00 after it. Expanding from 14:00 UTC year-round is what makes the meeting appear at 10:00 a.m. after the change.
>
> If existing series store only a UTC start, recover the intended time zone from reliable metadata or ask the organizer. A UTC timestamp alone can’t tell you whether the meeting was meant to stay fixed in local time or in UTC.

---

### Planning implementation after approval

**Request:** `/prior-art` Quick check: I've accepted your recommendation to borrow iCalendar recurrence semantics for weekly and nth-weekday schedules, time zones, and moved or cancelled occurrences. We're planning the implementation now. What should we do about the hard parts? Don't pick a package.

**Response:**

> Keep the agreed iCalendar semantics. The hard parts are preserving an occurrence’s identity after it moves, handling daylight-saving transitions correctly, and returning the right results for a date window. Before writing recurrence logic, check what your existing stack already handles and verify it against those cases.
>
> | Hard part | Implementation guidance |
> |---|---|
> | **Wall-clock time and DST** | Expand a zoned schedule in its named time zone, not by adding fixed intervals to UTC timestamps. A weekly 9 a.m. meeting should stay at 9 a.m. across offset changes. RFC 5545 distinguishes a nonexistent local time *generated by a rule* (skip it; it does not count toward `COUNT`) from a nonexistent local time *explicitly supplied* as a date-time (interpret it using the offset before the gap). An ambiguous local time in a fall-back overlap refers to the first occurrence. Test these separately. |
> | **Moved and cancelled occurrences** | Key each exception by the series and the occurrence’s **original scheduled start**, following `RECURRENCE-ID` semantics. A move changes when the occurrence is shown, not which occurrence it is. A cancellation suppresses that original occurrence. Don’t use the replacement start as the key. |
> | **Window queries** | Expand the base rule only as far as the query requires, but also find overrides by their **replacement** time. Otherwise, a move from outside the window into it disappears, or a move out of the window leaves a stale occurrence behind. Test both directions. |
> | **Rule boundaries** | Test a fifth weekday in a month that doesn’t have one, every-other-week rules with an explicit week start, and an occurrence exactly on `UNTIL` (inclusive). Verify that exclusions don’t cause a `COUNT`-limited rule to generate extra occurrences to make up for the excluded ones. |
>
> Start with fixture tests that assert both the **original recurrence identity** and the **displayed start time**. That catches bugs that a calendar view alone can hide. If you cache future expansions, decide how to invalidate them when time-zone rules change; treat the cache as derived data, not the schedule itself.
