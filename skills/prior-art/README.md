# prior-art

Before you design a schema, format, protocol, or workflow, find out whether the field already solved it, and which edge cases it already found.

## When to use it

Use this when you design or revisit a schema, format, protocol, or workflow for a problem a field has already solved, such as health records, money, time and recurrence, identity, scheduling, permissions, or offline sync. Also use it when a homemade design keeps surfacing edge cases. The aim is to avoid rediscovering them one at a time.

The model can also invoke it on its own. The failure it prevents is not knowing to ask, so waiting for a manual invocation defeats the purpose. When the model invokes it, it runs a quick pass: it stays silent for structures that only carry fields or local plumbing and when nothing useful comes to mind, answers from what the model already knows plus at most one local search of the standards the repo already uses, and makes no web calls.

Use only as much of a standard as the design needs. For a hard part of an agreed design, the skill may suggest checking what your stack already provides. It does not recommend libraries or extensions; use [build-vs-buy](../build-vs-buy/README.md) to evaluate implementation options. For whether the problem itself is the right one, see [advise-me](../advise-me/README.md).

## Install

```sh
npx skills add https://github.com/TravisCarden/skills --skill prior-art
```

For chat apps, [download `prior-art.zip`](https://github.com/TravisCarden/skills/releases/download/v0.1.0-alpha.2/prior-art.zip) and follow the [setup guide](../../CHAT-APPS.md).

## Use

Describe what you are about to design. To get the deep pass, invoke the skill with your design question or ask for a deeper pass in any words:

```text
/prior-art I'm designing the tables for recurring calendar events, including exceptions and time zones.
```

The deep pass checks the standard's scope, the edge cases that could change your design, and overlaps with standards the repo already uses against primary sources. Ask for a quick check to get only the quick pass.

Expect the recommendation first, including any condition that could change it, then the edge cases and alternatives that matter. For advice, that is the answer. For design or implementation, it asks before committing to an unresolved choice that materially changes the contract, stored model, or migration. If there is no such choice, it continues with your task.

## Read more

- [Skill instructions](SKILL.md)
- [10 example responses](examples.md)
