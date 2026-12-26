# AGENTS.md

This repo is a collection of agent skills written in Markdown. There is no test suite. Each skill is evaluated by running it against a model and having the owner judge the outputs.

## Layout

- `skills/<name>/SKILL.md` is the skill. `<name>` must match the frontmatter `name`, which may use only lowercase letters, numbers, and hyphens (max 64 characters).
- `skills/<name>/examples.md` (optional) holds real outputs for people to read. **Never reference it from `SKILL.md`.** If it is referenced, agents load it and copy its wording and structure.
- Add a row to the root README's "My Skills" table for each new skill. In each skill's `## Install` section, link directly to its ZIP and to the [chat app setup guide](CHAT-APPS.md), without a separate heading.

## Writing skills

- Frontmatter: `name`, `description`, and `disable-model-invocation: true` by default. Omit `user-invocable`; it defaults to true. A model-invocable description sits in the agent's context on every turn, so a skill earns that only when the agent must act without being asked, usually because the failure it prevents is the user not thinking to ask. Such a skill omits the flag, and its description leads with its trigger conditions and stays quiet in the ordinary case.
- A description says what the skill does and when to use it. Never state how it is invoked ("manually invoked", "user-only"): the flag does that, and other tools ignore the flag but still show the description to the model. Max 1,024 characters, no XML tags.
- A model-invocable skill says so in its own README and in the note under the root README's table.
- Write plainly: short sentences, no persona ("You are a ruthless …"), and no emphasis words ("CRITICAL", "mercilessly"). Persona and emphasis change the tone of the output, not how rigorous it is.
- Do not depend on other skills being installed. Users may install just one skill. If you mention another skill, give a fallback ("use X if available; otherwise …").
- If the `writing-for-agents` skill (github.com/mattpocock/skills) is available, read it before writing or editing a skill or this file; otherwise follow the rules here.
- Shorter is better, as long as every line changes the output. Test: remove a line and rerun; if nothing changes, delete it. Lines that only describe what the model already does are wasted.
- Avoid:
  - **Fixed counts** ("5–7 ideas", "2 pros and 2 cons"). They produce filler and options invented just to be rejected.
  - **Required disagreement.** Allow "the plan is sound".
  - **Quoted templates** like "Do A. If B, do C instead." Models copy them word for word.
  - **Visible scratchpads.**
- Put the conclusion first in the output format. Models follow the order of the output template literally. A verdict listed fifth ends up halfway down the response.

## Evaluating a skill

This is how `advise-me` was built. Use the same process for new skills and for major revisions.

1. **Critique the draft** against the failure modes in "Writing skills". Then run the skill on its own design, if it is the kind of skill that can do that.
2. **Build a test set of about 8–13 requests.** Include:
   - realistic requests from the target domain
   - a **control** where the user's plan is already right (the skill should agree)
   - a **trivial** question (the answer should stay short)
   - a request **missing one deciding fact** (the answer should be conditional and ask for that fact)
   - a **follow-up pushback** turn without new facts (the skill should keep its position)

   To test a second turn in a single call, summarize the first turn inside the request.
3. **Run each version against the same requests**, one call per request per version:
   - the plain model, with no skill
   - each skill version, with the body as the system prompt: `"The user invoked this skill. Follow it.\n\n" + <SKILL.md body>`, followed by any bundled files the skill reads

   Run on a Standard-tier and a Light-tier model at the lowest effort you can set. Add a Strong-tier model only for cases where the versions' responses differ; strong models rarely fail where weaker ones pass. Record the exact model names in the review and in `examples.md`. Do not name the provider, gateway, or account the evals happened to run through; that access changes from day to day.

   Occasional unexplained refusals happen. Retry them.
4. **Collect cheap signals**, such as:
   - word counts
   - where the verdict appears in the response
   - grader-model yes/no questions ("commits to one recommendation?", "main answer outside the user's frame?", "raises forced objections?")

   These are only signals. The grader model is coarse, and self-grading is biased.
5. **Get a blind review from the owner.** Shuffle the versions for each case, label them A/B/C, and write `review.md` plus a separate `key.json` to `/tmp`, outside the repo. The owner picks the best response per case. Then unblind and tally. The owner's picks decide.
6. **Test a stripped-down version.** Compare a version with only the essential rules against the full one. For `advise-me`, the owner preferred the roughly 10-line version 9.5–3.5, so it became the shipped skill.
7. **Fix what the review found and rerun.** For `advise-me`, the review found buried verdicts and a quoted template copied word for word. After the fixes, all 13 responses led with the verdict.

Findings worth reusing:
- Strong models already catch wrong premises without a skill.
- The measurable gains came from output rules: commit to a verdict, keep the position unless there is a new fact, do not invent objections, and keep it short.
- Without a skill, models answer the question asked and mention the better option only in passing. With the skill, the better option became the verdict.

## Examples files

Write `examples.md` only from the final `SKILL.md`, using a fresh run per request. Do not reuse outputs from older versions. Any change to a `SKILL.md` body makes its `examples.md` stale: rerun the same requests and replace every response in the same change.

- **Content:** responses stay unedited. Group the cases by the behavior they test, with a one-line italic description per group.
- **Header:** state the model and date, that the skill ran without tools, that the responses' technical claims are unverified, and that `SKILL.md` does not load the file.
- **Contents:** a table of contents with GitHub-style anchors, so headings must be unique.
- **Separators:** a `---` rule before each section and between examples.
- **Request:** a plain line, ``**Request:** `/<name>` <request>``.
- **Response:** in a blockquote. Change headings inside responses to `####` so they don't break the document's outline. Before doing that, check that no code block has a `#` line at column 0, which a blanket heading rewrite would alter.
- **README:** Link the file in the skill's README and give the number of responses.

## Chat app releases

- Declare one [SemVer](https://semver.org/) version for the collection with an annotated Git tag on a reviewed `main` commit. Use `vMAJOR.MINOR.PATCH` for stable releases and `vMAJOR.MINOR.PATCH-alpha.N` for alphas, starting at `alpha.1`. The tag, not `SKILL.md` frontmatter, identifies the release. Name the skills that changed in the tag annotation; GitHub uses it as the release notes.
- Bump major for a change that breaks a documented skill name, invocation, required input, or install path. Bump minor for compatible additions or deprecations and patch for compatible fixes. Never move a published tag or replace its files; release a new version instead.
- Run `bash scripts/package-skills.sh` with Bash and `zip` installed. It prints a fresh build directory and updates `var/skill-zips/latest` only after packaging succeeds. To rebuild a release locally, run it from a checkout or worktree of its tag. The script does not publish or require a tag.
- Keep runtime files with their `SKILL.md`. The packager leaves out READMEs, examples, and hidden files and removes `disable-model-invocation` from ZIP copies because Claude rejects it. Keep the field in source skills that require manual invocation in coding agents.
- Every release includes all skills. When the owner authorizes a release, push the reviewed commit and intended tag as one rollout. The [workflow](.github/workflows/release-chat-skills.yml) publishes the ZIPs from that tag. Check the release assets after publication. Alpha releases are prereleases. Do not tag or push as part of a review.
- Before committing a release candidate, update the ZIP link in **every** `skills/*/README.md`, including unchanged skills. For another alpha of the same planned release, increment `N`. Use `/releases/download/<tag>/<name>.zip` for that alpha. For stable releases use `/releases/latest/download/<name>.zip`; GitHub's `latest` excludes prereleases.
- Run `bash scripts/package-skills.sh <tag>` with the intended tag before tagging. This checks the download links against the release you are about to make, not the last published release. The release workflow runs the same check. After publication, verify that every linked ZIP is available.

## Commits

Use short imperative subjects in the style of `git log`: "Add advise-me skill", "Add README".

Commit each new skill separately with its README, examples if present, and its own root catalog row. Keep shared release maintenance separate. Permission to commit does not authorize tagging, pushing, or publishing.
