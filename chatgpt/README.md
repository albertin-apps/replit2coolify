# Set up a ChatGPT deployment coach

**English** · [Deutsch](README.de.md)

The coach is an optional, recommended companion to the
[builder guide](../docs/builder/README.md). It follows the guide's steps in
the same order and uses the same names:

| When | Builder guide step |
|---|---|
| **Set up the coach here**, before or alongside step 1 | [1. Verify your GitHub account and join the admin's organization](../docs/builder/01-create-github-account.md) |
| Then ask it for help with | [2. Connect a Replit app to GitHub](../docs/builder/02-connect-replit-to-github.md) |
| | [3. Make the app Coolify-ready](../docs/builder/03-make-app-coolify-ready.md) |
| | [4. Deploy the app on Coolify](../docs/builder/04-deploy-on-coolify.md) |
| | [5. Updates and new apps](../docs/builder/05-updates-and-new-apps.md) |
| | [Troubleshooting](../docs/builder/troubleshooting.md) |

Each step page has a **💬 Ask your ChatGPT coach** box with an example message
to copy. Setup takes about five minutes and requires a ChatGPT account.

## Set it up

1. In ChatGPT, make a **New project** and name it `Replit to Coolify coach`. Keep it private.
2. Inside the project, open **⋯ → Project settings → Instructions**. Open the coach instructions, [English](INSTRUCTIONS.md) or [German](INSTRUCTIONS.de.md), copy all the text, and paste it into that field. Save the settings. Both are under 5,000 characters, so they fit the field.
3. Add the coach reference as a **project file**: download [REFERENCE.md](REFERENCE.md) (German: [REFERENCE.de.md](REFERENCE.de.md)) with GitHub's **Download raw file** button and upload it to the project. It holds the checks for each step. Optionally, on plans with more file slots, also upload the [builder guide pages](../docs/builder/README.md) in your language. See [OpenAI's Projects guide](https://help.openai.com/en/articles/10169521-projects-in-chatgpt) if the menus look different.
4. Start a chat inside the project with: **“I'm following the builder guide. I'm new to GitHub. Help me move an existing Replit app to Coolify without taking it offline.”** The coach first asks which steps you've already done and skips those. Use a new chat for each app. You can share the app's `DEPLOY_NOTES.md` after removing private details.

<details>
<summary>Why the instructions are split, and keeping the files current</summary>

The previous single instruction file was about 10,000 characters, and builders
found it didn't fit the **Instructions** field. OpenAI doesn't publish a
character limit for project instructions; users report about 8,000 characters
(⚠️ Verify). The short instructions stay well below that, and the longer
reference lives in a project file. Projects allow 5 files on Free, 25 on Go
and Plus and 40 on Pro and business plans
([OpenAI file limits](https://help.openai.com/en/articles/8555545-uploading-files-audio-and-videos-to-chatgpt)).

Project files don't update by themselves. When this kit changes, replace the
instructions and re-upload `REFERENCE.md`. The coach can also follow links to
the guide on GitHub, but that isn't guaranteed to work, so don't rely on it.

</details>

The coach starts with the [GitHub handoff](../README.md#start-here-get-github-ready-first)
before walking you through Replit or Coolify setup.

## What it can and can't do

The coach explains and guides; **you do the clicking**. It can't sign in,
click, grant permissions, or change settings in GitHub or Coolify.

The coach works without a connection to Replit. [Replit's ChatGPT integration](https://docs.replit.com/features/platforms/chatgpt) currently works only on apps created in the same ChatGPT chat, not on apps you built in Replit, and it publishes on Replit. Don't use it for this workflow; use the Replit Agent inside your project. Optional tools (ChatGPT's read-only GitHub app, ChatGPT's cloud browser, the GitHub CLI in Replit's Shell, Replit's MCP server) and their risks are listed in the [coach reference](REFERENCE.md#optional-tools). None of them is needed. Two are recommended as optional extras, `gh` in Replit's Shell and the supervised cloud browser for Coolify forms; see [Optional helpers](../docs/builder/optional-helpers.md). For a one-off session without a Project, paste the instructions into a regular chat. Use Projects rather than setting up a new custom GPT: [OpenAI lists December 11, 2026 as the standard retirement date for custom GPTs](https://help.openai.com/en/articles/20001519-custom-gpt-retirement-and-migration-faq), with some workspace exceptions.

Never paste passwords, access tokens, private keys, recovery codes, or secret values into the coach. Enter them only on the service that needs them.
