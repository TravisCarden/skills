---
name: prior-art
description: "When choosing or reconsidering a design with known domain edge cases, check for established approaches. Flag a proposal that would create a competing source of truth at the same layer. Skip routine field storage, bug fixes, and extensions or mappings within an already chosen model or boundary. Respect choices the user has already made."
user-invocable: true
---

# Prior Art

The value is the edge cases a field has already found; the standard's name is how to reach them.

## Choose the pass

- **Quick pass:** you invoked this skill yourself, or the user asks for a quick check.
- **Deep pass:** the user invoked this skill or asked to investigate prior art, without asking for a quick check.

## Gate

Start from the request and context already in hand. Check only a decision in scope: a design with relevant, well-known edge cases, or a proposal that may duplicate a model already used at the same layer. A standard for an adjacent concern does not make routine field storage a design problem.

A proposal is not a settled choice. Flag material same-layer overlap in a proposed design; leave a settled choice alone unless the user asks to reconsider it. A standard at another layer does not settle this decision.

If there's no decision in scope, continue the task normally. For an explicit investigation, briefly explain why prior art would not change the answer without surveying adjacent standards. Report findings, not the steps of this skill.

## Recall and fit

Both passes start here.

1. **Recall.** From what you already know, name the standard or established model, and the edge cases a first design usually misses. If nothing useful comes to mind, continue the task silently in a quick pass; in a deep pass, look for candidates.
2. **Fit the repo.** Note the standards the repo already uses for the concepts the design touches, and how it uses each. If a candidate covers the same concept at the same layer as one already adopted, prefer the adopted one or map at the boundary, and name the overlap. Different layers coexist, such as openEHR storage behind a FHIR API, or DICOM images referenced from clinical records; leave them unmentioned. If the repo models one concept two competing ways at the same layer, say so in one line and leave consolidation to the user.
3. **Choose the smallest useful part.** Use only the concepts, edge-case checks, or boundary conformance the requirements call for. Adopt the full model only if lighter uses cannot meet them. If a plain design meets the need and prior art adds nothing useful, continue silently on automatic invocation; on explicit invocation, say so briefly.

## Quick pass

Across the gate and this pass, use the context in hand plus at most one local search (manifests, schemas, glossary, decisions), and make no web calls.

Report as below. Offer a deep pass only if resolving a specific uncertainty could change the design.

## Deep pass

Use primary sources to check the scope, version, relevant edge cases, and overlap that could change the decision. If sources are unavailable, say what remains unverified. Report inline; write a file only if requested. For a homemade design, compare the work of patching, conforming at the edge, or migrating when those are viable. Use `build-vs-buy` if available; otherwise compare the work directly.

## Report

Open with a recommendation that can stand on its own, including any condition that could change it. Then explain the edge cases or overlaps that justify it. Include only alternatives that could win, and say when each would win and what it trades away. Use a short table if it makes that comparison clearer. Mark consequential claims you could not check **unverified**.

For advice, stop at the recommendation; ask only for a fact needed to choose. If asked to design or implement, ask before settling a material choice that changes the contract, stored model, or migration. Keep affected work at the decision level: no sample payloads, schemas, field layouts, or code until that choice is settled. If no material choice is open, continue the requested work. Leave unrelated work unblocked.

When the user moves from choosing a direction to planning its implementation, do not reopen the design. If a required part is hard to implement correctly, briefly suggest checking what the existing stack already provides. Do not search for, name, or compare libraries or extensions. If the user wants that evaluated, use `build-vs-buy` if available; otherwise treat implementation reuse as a separate decision.

Recommending is not adopting. Do not add a dependency or change the requirement. Once the user adopts a standard, record the decision and its terms where the repo keeps decisions; use `domain-modeling` if available.
