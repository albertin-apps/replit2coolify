# Set up a ChatGPT deployment coach

**English** · [Deutsch](README.de.md)

Set up the coach after [step 1 of the builder guide](../docs/builder/01-create-github-account.md)
and before opening Replit. If you're already in the middle of the guide,
you can set it up now and tell the coach where you are. You can also skip
the coach and follow the guide on your own.

1. In ChatGPT on the web, hover over **Projects** in the sidebar and select
   **+** (**New project**). Name it `Replit to Coolify coach` and select
   **Create project**. Keep it private.
2. Inside the project, open **⋯ → Project settings → Instructions**. Copy
   all the text from [the coach instructions](INSTRUCTIONS.md) into that
   field and save it. **⚠️ Verify:** If your menus look different, check
   [OpenAI's Projects guide](https://help.openai.com/en/articles/10169521-projects-in-chatgpt).
3. Start a chat inside the project: **“I’ve finished step 1 of the builder
   guide. I’m moving an existing Replit app. What should I check before
   connecting it to GitHub in step 2?”** Expect the coach to help check
   the GitHub handoff before suggesting a Replit action. If you're building
   a new app or starting at another step, change the prompt to match.

Keep the [builder guide](../docs/builder/README.md#the-steps) open. Use one
chat per app and tell the coach the step number, what you tried, and what
you saw. You can share a short excerpt from the guide or the app's
`DEPLOY_NOTES.md` after removing private details.

No Replit connection is required. The coach explains the steps; you sign
in and make changes in Replit, GitHub, and Coolify, or ask your admin to
handle their part. Use Replit Agent in the Replit editor to run the skill.
If you already use [Replit's ChatGPT integration](https://docs.replit.com/features/platforms/chatgpt),
don't assume it can open your existing app. For a one-off session without
a Project, paste the instructions into a regular chat. Use Projects rather
than [retired custom GPTs](https://help.openai.com/en/articles/20001519-custom-gpt-retirement-and-migration-faq).

Never paste passwords, access tokens, private keys, verification or
recovery codes, or other secret values into the coach. Enter them only on
the service that needs them. Use placeholders for private addresses and
repository names.
