# salvage

Decide what to keep from an old branch, worktree, or stash without changing it.

## When to use it

Use this when you've lost track of why you started something or when the project has moved on. You might still need the feature but want none of the implementation. Or the only thing worth keeping might be a test that reproduces a bug.

## Install

```sh
npx skills add https://github.com/TravisCarden/skills --skill salvage
```

For chat apps, [download `salvage.zip`](https://github.com/TravisCarden/skills/releases/download/v0.1.0-alpha.2/salvage.zip) and follow the [setup guide](../../CHAT-APPS.md).

## Use

```text
/salvage Look at the old search worktrees and the related stashes. What were we trying to do? Is anything worth integrating now?
```

Name the target branch if it isn't obvious. If the agent can't read the repository, supply the relevant history, diffs, working tree status, and decisions.

Expect a recommendation for each item, with recorded intent separated from inference. The skill uses local evidence. It does not fetch, apply stashes, or clean up. A recommendation to retire a branch isn't permission to delete it.

## Read more

- [Skill instructions](SKILL.md)
- [9 real example responses](examples.md), including abandoned designs, active worktrees, and incomplete evidence

The examples ran without tools. They illustrate decisions from supplied evidence, not inspections of actual repositories.
