# AI Agent Skills

My personal collection of agent skills, shared publicly in case others find them useful. [I make no promises whatsoever.](LICENSE) Read a skill's instructions before using it.

## My Skills

| Skill | Use it to |
|---|---|
| [`adversarial-review`](skills/adversarial-review/README.md) | Test whether a decision, design, or claim holds up to a concrete counterexample. |
| [`advise-me`](skills/advise-me/README.md) | Check the premise of a technical or business decision and get one recommendation. |
| [`build-vs-buy`](skills/build-vs-buy/README.md) | Choose between reuse, built-ins, dependencies, services, and custom code. |
| [`docs-optimizer`](skills/docs-optimizer/README.md) | Fix stale, conflicting, or unnecessary instructions that agents load. |
| [`prior-art`](skills/prior-art/README.md) | Find existing standards and established models, and the edge cases they handle, when designing or revisiting a schema, format, or protocol. |
| [`review-focus`](skills/review-focus/README.md) | Check whether a pull request is ready for your review, then find where only a human's judgment or context helps. |
| [`salvage`](skills/salvage/README.md) | Decide what to preserve from unfinished work before retiring a branch, worktree, or stash. |
| [`session-checkpoint`](skills/session-checkpoint/README.md) | Reassess context, branching, model, and effort without stopping authorized work. |

All skills support manual invocation. `prior-art` and `session-checkpoint` also support model invocation: `prior-art` so it can prompt a check you would not think to ask for, and `session-checkpoint` for material transition decisions. Each skill page explains when to use it and links to its instructions and real example responses.

## Install

Install all the skills:

```sh
npx skills add https://github.com/TravisCarden/skills
```

To install one skill, use the command on its page. For ChatGPT, Claude, or Gemini, see the [chat app setup guide](CHAT-APPS.md).

## Other Public Skills

See [my recommendations and exclusions](RECOMMENDATIONS.md) for skills from other authors.
