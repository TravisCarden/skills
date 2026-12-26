# adversarial-review

Find out whether a proposal holds up to a concrete counterexample.

## When to use it

Use this when you're about to rely on a decision, design, plan, or conclusion. Code can meet the spec and still fail the user if the spec rests on a bad assumption. A sound proposal can pass without objections.

For a standards and spec review of a diff, see Matt Pocock's [code-review](https://github.com/mattpocock/skills/tree/main/skills/engineering/code-review). To decide where a pull request needs human attention, see [review-focus](../review-focus/README.md).

## Install

```sh
npx skills add https://github.com/TravisCarden/skills --skill adversarial-review
```

For chat apps, [download `adversarial-review.zip`](https://github.com/TravisCarden/skills/releases/download/v0.1.0-alpha.2/adversarial-review.zip) and follow the [setup guide](../../CHAT-APPS.md).

## Use

```text
/adversarial-review Our offline users never appear in the telemetry. Does that justify dropping offline support? Uploads require a connection.
```

Supply the proposal, constraints, and evidence. If you need a separate reviewer or a different model, say so. A different model that inherits the author's conversation hasn't reviewed the work blind. Without an independent reviewer, the agent can challenge its own work but should label that as self-critique.

Expect a verdict, the consequence of any material objection, and the smallest correction or check that would settle it. A review doesn't authorize changes or sharing your work with an external service.

## Read more

- [Skill instructions](SKILL.md)
- [9 real example responses](examples.md), including false premises, conflicting reviews, and a sound change

The examples ran without tools or separate reviewers. Their technical claims are unverified.
