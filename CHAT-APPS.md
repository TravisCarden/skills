# Install skills in a chat app

Supported web chat apps: ChatGPT, Claude, and Gemini. Other chat interfaces are untested. Skills that need repository, pull request, or coding agent access still need that context in the app.

## Download a skill

Open [GitHub Releases](https://github.com/TravisCarden/skills/releases), pick a release or prerelease, and download `<skill-name>.zip` from **Assets**. For example, download `advise-me.zip` to install `advise-me`. Use the skill ZIP, not GitHub's **Source code** ZIP.

## Build from source

To try unreleased skills or revisions, run `bash scripts/package-skills.sh` from the repository root with Bash and `zip` installed. Use the ZIPs in the directory it prints, also available at `var/skill-zips/latest/`. The source folders contain coding-agent settings that some chat apps reject.

## Install or update

| App | Install | Update |
|---|---|---|
| [Claude web](https://claude.com/docs/skills/how-to#upload-the-skill) | Turn on code execution and file creation. Go to **Customize → Skills** (or **Plugins → Skills**) and upload the ZIP. | Upload the new ZIP and make sure only the new copy is enabled. |
| [Gemini](https://support.google.com/gemini/answer/17094296) | Go to **Customize → Skills → Create → Upload** and select the ZIP. | Open the existing skill and select **⋮ → Replace skill**. Upload the new ZIP and save. |
| [ChatGPT with Skills enabled](https://help.openai.com/en/articles/20001066-skills-in-chatgpt) | Go to **Plugins → Skills → Add → Upload from your computer** and select the ZIP. | Upload the new ZIP as a new skill. Keep only the new copy installed. |

If ChatGPT rejects a duplicate name, save any local edits before removing the old copy and uploading again.

If your ChatGPT account doesn't have Skills, create a [Project](https://help.openai.com/en/articles/10169521-projects-in-chatgpt) and paste the skill's `SKILL.md` instructions, without the YAML header, into **Project settings → Instructions**. Add any reference files the skill needs as project sources. Replace the instructions and reference files when you want to update.

Chat apps can activate enabled skills automatically even when your coding agent requires manual invocation. Try the skill in a new chat after installing or updating it.

Imports do not sync with GitHub. To get notified of new releases, select **Watch → Custom → Releases** on the repository page.
