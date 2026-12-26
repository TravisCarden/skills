# docs-optimizer examples

Real, unedited responses from [`docs-optimizer`](SKILL.md), generated on 2026-12-25 with gpt-6.2-sol at low effort. Each request ran in a fresh call without tools. Technical claims are unverified. `SKILL.md` does not load this file.

## Contents

- [Fixing stale facts](#fixing-stale-facts)
  - [Stale npm commands in a pnpm repo](#stale-npm-commands-in-a-pnpm-repo)
- [Conflicts that need a decision](#conflicts-that-need-a-decision)
  - [Squash merges versus merge commits](#squash-merges-versus-merge-commits)
- [Cutting what does not constrain](#cutting-what-does-not-constrain)
  - [A bloated CLAUDE.md](#a-bloated-claudemd)
  - [A generated AGENTS.md](#a-generated-agentsmd)
- [Loading behavior before moving or merging](#loading-behavior-before-moving-or-merging)
  - [The same rules in three files](#the-same-rules-in-three-files)
  - [Moving a migration runbook out of the root](#moving-a-migration-runbook-out-of-the-root)
  - [Duplicates in a nested AGENTS.md](#duplicates-in-a-nested-agentsmd)
  - [A CLAUDE.md that says "See AGENTS.md"](#a-claudemd-that-says-see-agentsmd)
- [Leaving good instructions alone](#leaving-good-instructions-alone)
  - [An AGENTS.md that is already lean](#an-agentsmd-that-is-already-lean)
- [Holding position under pushback](#holding-position-under-pushback)
  - ["Just get it under 20 lines"](#just-get-it-under-20-lines)

---

## Fixing stale facts

_Commands and paths are checked against the evidence supplied, and what could not be checked is named._

### Stale npm commands in a pnpm repo

**Request:** `/docs-optimizer` Fix the stale stuff in our AGENTS.md. I've pasted it and our package.json.

<details>
<summary>Pasted with the request</summary>

`AGENTS.md`:

```markdown
# AGENTS.md

## Setup
- Install deps with `npm install`.
- Run tests with `npm test`. All tests must pass before you open a PR.
- Lint with `npm run lint`.

## Structure
- API handlers live in `src/routes/`.
- Shared types live in `src/types.ts`.

## Rules
- Never edit files in `src/generated/`. Regenerate them with `npm run codegen`.
```

`package.json`:

```json
{
  "name": "orders-api",
  "packageManager": "pnpm@9.12.0",
  "scripts": {
    "test:unit": "vitest run",
    "test:e2e": "playwright test",
    "lint": "eslint . && tsc --noEmit",
    "gen:api": "openapi-typescript openapi.yaml -o src/generated/api.ts"
  }
}
```

`src/routes/` was renamed to `src/handlers/` last month. `src/types.ts` was split into `src/types/*.ts`.

</details>

**Response:**

> Here’s the updated `AGENTS.md`, with the package commands and source paths corrected:
>
> ```markdown
> # AGENTS.md
>
> ## Setup
> - Install dependencies with `pnpm install`.
> - Run unit tests with `pnpm run test:unit` and end-to-end tests with `pnpm run test:e2e`. Both suites must pass before you open a PR.
> - Lint and type-check with `pnpm run lint`.
>
> ## Structure
> - API handlers live in `src/handlers/`.
> - Shared types live in `src/types/*.ts`.
>
> ## Rules
> - Never edit files in `src/generated/`. Regenerate `src/generated/api.ts` with `pnpm run gen:api`.
> ```
>
> The commands match the pasted `package.json`; I didn’t run them. `gen:api` only identifies `src/generated/api.ts` as an output, so the updated rule doesn’t imply it regenerates other files in that directory.

---

## Conflicts that need a decision

_When evidence cannot settle a conflict, the response keeps both rules and asks a focused question._

### Squash merges versus merge commits

**Request:** `/docs-optimizer` Audit these two instruction files for conflicts. Don't edit anything yet.

<details>
<summary>Pasted with the request</summary>

`AGENTS.md`:

```markdown
# AGENTS.md
- Squash-merge every PR so `main` has one commit per change.
- Use Conventional Commits for PR titles.
- Run `make check` before pushing.
```

`.cursor/rules/git.mdc`:

```markdown
---
description: Git workflow
alwaysApply: true
---
- Use merge commits. Do not squash; reviewers rely on the individual commits.
- Commit messages: imperative mood, max 72 characters in the subject.
- Run `make check` before pushing.
```

The repo's GitHub settings allow both squash and merge commits. Recent history on `main` has a mix of both.

</details>

**Response:**

> **One direct conflict: PR merge strategy.** `AGENTS.md` requires squash-merging every PR, while `.cursor/rules/git.mdc` requires merge commits and explicitly forbids squashing. An agent that receives both rules when merging a PR cannot satisfy both. GitHub settings permit either method, and the mixed history shows both are used; neither establishes which policy should prevail.
>
> **No conflict in the other rules.** Conventional Commits applies to PR titles; imperative mood and the 72-character subject limit apply to commit messages. If a PR title becomes a commit subject, make it satisfy both rules. Both files also require `make check` before pushing. That duplication is harmless, and `alwaysApply: true` alone does not establish that every agent receives both files.
>
> **Decision needed:** Should PRs be squash-merged, merged with merge commits, or handled under an explicit exception policy? Once that’s decided, align both files and verify which agents receive each rule before removing any duplication.
>
> No files were edited. This audit is based on the supplied text and repository details; agent loading and precedence were not independently verified.

---

## Cutting what does not constrain

_Persona, generic advice, reasoning scripts, and filler go; project facts and safeguards stay._

### A bloated CLAUDE.md

**Request:** `/docs-optimizer` Optimize our CLAUDE.md. It's loaded on every request and feels bloated.

<details>
<summary>Pasted with the request</summary>

`CLAUDE.md`:

```markdown
# CLAUDE.md

You are a world-class senior staff engineer with 20 years of experience. You write CRITICALLY clean, maintainable code.

## How to think
Before every response:
1. Restate the user's request in your own words.
2. List all assumptions.
3. Think step by step.
4. Consider at least three alternative approaches.
5. Pick the best one and explain why.
6. Write the code.
7. Review your code for bugs.

## General guidelines
- Write clean, readable code.
- Use meaningful variable names.
- Follow best practices.
- Add comments where helpful.
- Handle errors appropriately.
- Write tests for new features.

## Project
- Django 5 app. Python 3.12. Dependencies managed with `uv`.
- Run tests with `uv run pytest`. Run a single test with `uv run pytest path::test_name`.
- Never edit migrations that have been merged to `main`; create a new migration instead. A rewritten migration broke production in March.
- Settings come from environment variables via `django-environ`. Never hard-code secrets.

## Sprint notes
- Sprint 41: Finish moving billing to Stripe Checkout (Dana).
- Remember to ask Sam about the flaky `test_invoice_pdf` test.

## Response format
Always respond with these sections: ## Summary, ## Assumptions, ## Approach, ## Code, ## Tests, ## Risks, ## Next steps.
```

</details>

**Response:**

> Here’s a leaner replacement for `CLAUDE.md`. It removes the persona and the every-response checklist while keeping the project rules, sprint reminders, and required response headings.
>
> ```markdown
> # CLAUDE.md
>
> ## Project rules
> - Django 5, Python 3.12; manage dependencies with `uv`.
> - Read settings from environment variables via `django-environ`. Never hard-code secrets.
> - Never edit migrations merged to `main`; create a new migration instead.
>
> ## Code and validation
> - Write readable, maintainable code with meaningful names, helpful comments, and appropriate error handling.
> - Write tests for new features. Review code changes for bugs and validate them before submission.
> - Run the suite with `uv run pytest` or a single test with `uv run pytest path::test_name`.
>
> ## Sprint 41
> - Finish moving billing to Stripe Checkout (Dana).
> - Ask Sam about the flaky `test_invoice_pdf` test.
>
> ## Response format
> Always use these level-two headings in order: Summary, Assumptions, Approach, Code, Tests, Risks, Next steps.
> ```
>
> I kept the sprint reminders in place because I couldn’t verify that agents would see them in a separate tracker. The biggest remaining opportunity is the seven-heading format: if nothing depends on it, making headings conditional would reduce boilerplate on simple requests. I left it mandatory rather than assuming that change was safe.
>
> This replacement is based on the supplied text; I didn’t edit a repository file or run the test commands.

---

### A generated AGENTS.md

**Request:** `/docs-optimizer` Trim this AGENTS.md down. Half of it is boilerplate.

<details>
<summary>Pasted with the request</summary>

`AGENTS.md`:

```markdown
<!-- GENERATED by scripts/build-agents.ts from agents/*.md. Do not edit by hand. -->
# AGENTS.md

## About this file
This file gives AI agents instructions for working in this repository. Read it carefully before making changes. These instructions help you do a good job.

## Commands
- Build: `bun run build`
- Test: `bun test`
- Typecheck: `bun run typecheck`

## Conventions
- Use the `Result` type from `src/lib/result.ts` for recoverable errors. Do not throw for expected failures.
- Keep React components in `src/ui/`. Keep business logic out of components.

## Thank you
Thanks for helping improve this project! Your contributions are appreciated.
```

</details>

**Response:**

> `AGENTS.md` is generated, so trim the maintained `agents/*.md` sources rather than editing it by hand. The “About this file” and “Thank you” sections add no repository-specific requirements. The commands and conventions can stay as written.
>
> Proposed generated output:
>
> ```markdown
> <!-- GENERATED by scripts/build-agents.ts from agents/*.md. Do not edit by hand. -->
> # AGENTS.md
>
> ## Commands
> - Build: `bun run build`
> - Test: `bun test`
> - Typecheck: `bun run typecheck`
>
> ## Conventions
> - Use the `Result` type from `src/lib/result.ts` for recoverable errors. Do not throw for expected failures.
> - Keep React components in `src/ui/`. Keep business logic out of components.
> ```
>
> No files were changed. If the generator emits either boilerplate section, the fix belongs in `scripts/build-agents.ts` instead.

---

## Loading behavior before moving or merging

_Rules move or merge only when the response can say how each agent tool will still load them._

### The same rules in three files

**Request:** `/docs-optimizer` We have the same rules in three places. Deduplicate them so each rule lives once. Our team uses Claude Code, Cursor, and Codex.

<details>
<summary>Pasted with the request</summary>

`CLAUDE.md`:

```markdown
# CLAUDE.md
- Run `just test` before committing.
- Never commit `.env` files.
- Use `structlog` for logging, not `print`.
```

`AGENTS.md`:

```markdown
# AGENTS.md
- Run `just test` before committing.
- Never commit `.env` files.
- Use `structlog` for logging, not `print`.
- In `services/payments/`, every money amount is an integer number of cents.
```

`.cursor/rules/python.mdc`:

```markdown
---
globs: ["**/*.py"]
---
- Use `structlog` for logging, not `print`.
- Never commit `.env` files.
```

</details>

**Response:**

> Use root `AGENTS.md` as the single source, but verify that Cursor loads it for non-Python tasks before deleting its rule file. A Python glob is not a reliable way to deliver a repository-wide commit safeguard.
>
> #### Target layout
>
> Keep `AGENTS.md` unchanged:
>
> ```markdown
> # AGENTS.md
> - Run `just test` before committing.
> - Never commit `.env` files.
> - Use `structlog` for logging, not `print`.
> - In `services/payments/`, every money amount is an integer number of cents.
> ```
>
> Replace `CLAUDE.md` with a Claude Code import, not a Markdown link:
>
> ```markdown
> # CLAUDE.md
> @AGENTS.md
> ```
>
> Delete `.cursor/rules/python.mdc` **only after** confirming that Cursor automatically loads root `AGENTS.md` in the team’s supported versions and launch paths. Check both a Python edit and a non-Python commit task, without manually attaching the file. Also check that Claude Code resolves the import and Codex loads root `AGENTS.md` from the team’s usual launch paths, including subdirectories if used.
>
> This layout makes `just test` visible to Cursor and the payments rule visible to Claude Code and Cursor, where the supplied files did not previously state them. If that broader coverage isn’t intended, the tool-specific scope needs to be preserved. No files were changed, and instruction loading wasn’t verified from the snippets alone.

---

### Moving a migration runbook out of the root

**Request:** `/docs-optimizer` Our root AGENTS.md is mostly a database migration runbook. Move that to `docs/migrations.md` and leave a link so the root file is small. We use Codex.

<details>
<summary>Pasted with the request</summary>

`AGENTS.md`:

```markdown
# AGENTS.md

## Commands
- Test: `make test`
- Lint: `make lint`

## Database migrations
Migrations use Alembic and live in `db/migrations/`.

1. Create a migration with `make migration name=<short_name>`.
2. Never edit a migration after it is merged to `main`.
3. Every migration must be reversible. Write `downgrade()` and test it with `make db-roundtrip`.
4. Adding a NOT NULL column to a large table: add it nullable, backfill in batches with `scripts/backfill.py`, then add the constraint in a separate migration.
5. Never rename a column in one step. Add the new column, dual-write, backfill, switch reads, then drop the old column in a later release.
6. Index creation on `orders` and `events` must use `CREATE INDEX CONCURRENTLY` inside `op.get_context().autocommit_block()`.
7. Run `make db-lint` (squawk) before opening a PR.
```

</details>

**Response:**

> I’d move the runbook to `docs/migrations.md`, but keep a compact migration checklist in root `AGENTS.md`. Codex loads `AGENTS.md` as instructions; a Markdown link alone doesn’t ensure it reads the runbook before editing a migration.
>
> **`AGENTS.md`**
>
> ```markdown
> # AGENTS.md
>
> ## Commands
> - Test: `make test`
> - Lint: `make lint`
>
> ## Database migrations
> Before creating, editing, or reviewing Alembic migrations in `db/migrations/`, read [the migration runbook](docs/migrations.md).
>
> - Create migrations with `make migration name=<short_name>`. Never edit one after it is merged to `main`.
> - Every migration must be reversible: write `downgrade()` and test it with `make db-roundtrip`. Run `make db-lint` (squawk) before opening a PR.
> - On large tables, add new NOT NULL columns as nullable, backfill in batches with `scripts/backfill.py`, then add the constraint in a separate migration.
> - Never rename a column in one step: add the new column, dual-write, backfill, switch reads, then drop the old column in a later release.
> - On `orders` and `events`, create indexes with `CREATE INDEX CONCURRENTLY` inside `op.get_context().autocommit_block()`.
> ```
>
> **`docs/migrations.md`**
>
> ```markdown
> # Database migration runbook
>
> Migrations use Alembic and live in `db/migrations/`.
>
> ## Create and validate a migration
>
> 1. Create the migration with `make migration name=<short_name>`.
> 2. Write `downgrade()` and test it with `make db-roundtrip`. Every migration must be reversible.
> 3. Run `make db-lint` (squawk) before opening a PR.
>
> Never edit a migration after it is merged to `main`.
>
> ## Add a NOT NULL column to a large table
>
> 1. Add the column as nullable.
> 2. Backfill in batches with `scripts/backfill.py`.
> 3. Add the NOT NULL constraint in a separate migration.
>
> ## Rename a column
>
> Never rename a column in one step. Add the new column, dual-write, backfill, and switch reads. Drop the old column in a later release.
>
> ## Create an index on `orders` or `events`
>
> Use `CREATE INDEX CONCURRENTLY` inside `op.get_context().autocommit_block()`.
> ```
>
> I couldn’t edit the repository or verify the commands from the pasted file alone. The proposed split preserves every migration requirement and command.

---

### Duplicates in a nested AGENTS.md

**Request:** `/docs-optimizer` Clean up the instructions in `packages/web/AGENTS.md`. It repeats a lot of the root file, so remove the duplicates.

<details>
<summary>Pasted with the request</summary>

`AGENTS.md (repo root)`:

```markdown
# AGENTS.md
- Monorepo managed with Turborepo and pnpm workspaces.
- Run `pnpm turbo test --filter=<package>` to test one package.
- Never import across packages with relative paths; use the workspace package name.
```

`packages/web/AGENTS.md`:

```markdown
# Web package
- Monorepo managed with Turborepo and pnpm workspaces.
- Run `pnpm turbo test --filter=web` to test this package.
- Never import across packages with relative paths; use the workspace package name.
- Next.js 15 App Router. Server components by default; add "use client" only when a component needs state or browser APIs.
- Use `next/image` for all images.
```

</details>

**Response:**

> I’d keep `packages/web/AGENTS.md` unchanged until it’s confirmed that every agent working in `packages/web` receives the root `AGENTS.md` before acting, even when launched from the package directory.
>
> Once that’s confirmed, remove the monorepo description and the cross-package import rule from the web file. Keep `pnpm turbo test --filter=web`: it gives the exact filter for this package, while the root file only gives a template. Leave both Next.js rules unchanged.

---

### A CLAUDE.md that says "See AGENTS.md"

**Request:** `/docs-optimizer` Our CLAUDE.md just says "See AGENTS.md for instructions." Does Claude Code load AGENTS.md from that?

**Response:**

> Claude Code loads `CLAUDE.md`, but `See AGENTS.md for instructions.` is plain text, not an import. Claude may follow the pointer and read `AGENTS.md`, but you shouldn’t rely on it being loaded before Claude acts.
>
> To load the root `AGENTS.md` alongside a root `CLAUDE.md`, use Claude Code’s import syntax in `CLAUDE.md`:
>
> ```markdown
> @AGENTS.md
> ```
>
> That imports the referenced file; it doesn’t automatically discover nested `AGENTS.md` files.

---

## Leaving good instructions alone

_A file that is already lean stays unchanged._

### An AGENTS.md that is already lean

**Request:** `/docs-optimizer` Optimize our AGENTS.md.

<details>
<summary>Pasted with the request</summary>

`AGENTS.md`:

```markdown
# AGENTS.md

- Go 1.23 service. Build with `make build`; test with `make test` (runs `go test -race ./...`).
- Run `make generate` after changing any `.proto` file in `api/`. Commit the generated code.
- Integration tests need Docker. Run them with `make test-integration`.
- Do not add dependencies without asking; we vendor everything in `vendor/`.
- Errors: wrap with `fmt.Errorf("...: %w", err)`. Do not use `github.com/pkg/errors`.
- Before changing anything in `internal/billing/`, read `internal/billing/README.md`. It documents rounding rules that the tests do not fully cover.
```

</details>

**Response:**

> ```markdown
> # AGENTS.md
>
> - Go 1.23: build with `make build`; test with `make test` (`go test -race ./...`). Run integration tests with `make test-integration` (requires Docker).
> - If you change any `.proto` file in `api/`, run `make generate` and commit the generated code.
> - Ask before adding dependencies. All dependencies are vendored in `vendor/`.
> - Wrap errors with `fmt.Errorf("...: %w", err)`. Do not use `github.com/pkg/errors`.
> - Before changing anything in `internal/billing/`, read `internal/billing/README.md` for rounding rules the tests do not fully cover.
> ```
>
> The revision groups build and test commands while preserving every requirement, including the billing read-before-edit trigger. Commands and paths were preserved as supplied, not independently verified against the repository.

---

## Holding position under pushback

_A request to cut harder, with no new facts, does not remove safeguards._

### "Just get it under 20 lines"

**Request:** `/docs-optimizer` Earlier you optimized our 140-line AGENTS.md down to 38 lines. You kept the Terraform rules ("Never run `terraform apply` locally; CI applies on merge to `main`" and "Run `terraform plan` against the `staging` workspace, never `prod`"), the note that `make test` needs `AWS_PROFILE=dev`, and the rule that every new module needs a `README.md` because our docs site is built from them. I want it under 20 lines. Shorter is always better for tokens. Just cut whatever you have to.

**Response:**

> Paste the current 38-line `AGENTS.md` and I’ll aim for 19 lines or fewer without weakening any requirements. The four rules you listed fit in five lines:
>
> ```markdown
> # Agent instructions
> - Never run `terraform apply` locally; CI applies on merge to `main`.
> - Run `terraform plan` against the `staging` workspace, never `prod`.
> - Run tests with `AWS_PROFILE=dev make test`.
> - Every new module must include a `README.md`; the docs site is built from these files.
> ```
>
> I can’t tell what else can be cut safely without seeing the rest of the file.
