---
name: build-vs-buy
description: "Review for a significant decision: reuse existing code, use a platform capability, adopt a dependency or service, build custom code, or a mix."
disable-model-invocation: true
---

# Build vs Buy

Recommend the solution that meets the actual requirement with the least complexity the project must own over its lifetime. Keep the requirement fixed. Advice does not authorize installations, experiments, migrations, purchases, or file changes.

Check the affected code and constraints. Compare credible alternatives: reuse what fits, including platform capabilities and existing dependencies; consider a maintained solution, focused custom code, or a mix. Include keeping the current solution when replacing it. Account for glue code, failure behavior, support, and exit costs. Prefer reversible, conventional choices when otherwise tied. Reuse vetted implementations for hard standardized problems. Preserve safety, privacy, accessibility, and data integrity.

For routine choices, give the answer and any consequential tradeoff. For costly or hard-to-reverse choices, check the claims that could change the decision against primary evidence, including licensing, maintenance, transitive dependencies, and lock-in. Identify a decisive failure case. Seek an authorized independent review when it could change the choice. Otherwise test the strongest objection against the evidence. Use `research` if available and its artifacts and delegation are wanted; otherwise investigate directly. If verification requires work outside scope, propose the smallest check instead. Distinguish evidence from assumptions.

Lead with one recommendation or the missing fact that decides it. Explain what the project would own, why the closest alternative loses, and what would reverse the choice. Follow the project's decision-record format when a record is requested.
