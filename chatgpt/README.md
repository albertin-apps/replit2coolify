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
2. Inside the project, open **⋯ → Project settings → Instructions**. Open [the coach instructions](INSTRUCTIONS.md), copy all the text, and paste it into that field. Save the settings. See [OpenAI's Projects guide](https://help.openai.com/en/articles/10169521-projects-in-chatgpt) if the menu looks different.
3. Start a chat inside the project with: **“I'm following the builder guide and I'm on step 1. I'm new to GitHub. Help me move an existing Replit app to Coolify without taking it offline.”** Change the step number to match where you are. Use a new chat for each app to keep its steps separate. You can optionally share the app's `DEPLOY_NOTES.md` after removing private details.

The coach starts with the [GitHub handoff](../README.md#start-here-get-github-ready-first)
before walking you through Replit or Coolify setup.

## What it can and can't do

The coach explains and guides; **you do the clicking**. It can't sign in,
click, grant permissions, or change settings in GitHub or Coolify.

The coach works without a connection to Replit. [Replit's ChatGPT integration](https://docs.replit.com/features/platforms/chatgpt) can create, update, and inspect apps it can access; don't assume it can open an older app just because it's connected. Use the Replit editor when in doubt. For a one-off session without a Project, paste the instructions into a regular chat. Use Projects rather than setting up a new custom GPT: [OpenAI lists December 11, 2026 as the standard retirement date for custom GPTs](https://help.openai.com/en/articles/20001519-custom-gpt-retirement-and-migration-faq), with some workspace exceptions.

Never paste passwords, access tokens, private keys, recovery codes, or secret values into the coach. Enter them only on the service that needs them.
