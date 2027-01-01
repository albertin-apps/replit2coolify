# Step 3: Make the app Coolify-ready

[Deutsch](../de/builder/03-make-app-coolify-ready.md) · [← Back to the overview](README.md)

**Time needed:** about 15–30 minutes per app, mostly waiting for the Replit
Agent. **You do this:** once per app. New apps can be made Coolify-ready from
the very start (see the end of this page).

---

> **Replit labels last checked:** 2026-12-31, against
> [Replit's Agent Skills docs](https://docs.replit.com/features/agent/skills).
> If your screen differs, send your
> [ChatGPT coach](README.md#your-chatgpt-coach-optional-recommended) a
> screenshot instead of guessing.

This step gives the Replit Agent an instruction file, the **coolify-ready**
skill, and asks it to adapt your app. The file is in this project at
[`replit-skill/coolify-ready/SKILL.md`](../../replit-skill/coolify-ready/SKILL.md).
More help: [Replit Skill guide](../../replit-skill/README.md).

<details>
<summary>What this step does, and why</summary>

Replit runs apps in its own special way. A Coolify server runs apps in a more
standard way, using **containers**: sealed boxes holding the app and
everything it needs (see [Glossary](glossary.md#container)). For Coolify to
build and run your app, the app needs a few small changes, for example:

- a **recipe file** (called a `Dockerfile`, or a `docker-compose.yaml` for apps
  with several parts) that tells Coolify how to build and start the app,
- the app must **listen on the right port** (the "door number" where visitors
  knock) and accept visitors from outside, not only from Replit,
- **secrets** (passwords, API keys) must come from settings rather than being
  written into the code, and
- **Replit-only features** (such as Replit's built-in database, file storage or
  login) may need swapping for standard alternatives, because they only work
  while the app runs on Replit. The same goes for Replit's built-in AI
  ("Replit managed"): see
  [Choosing an AI provider for your app](ai-providers.md).

You don't have to make these changes yourself. The skill explains them to the
Agent, so the Agent can do the work and tell you what it changed. Its exact
contents are maintained separately; follow any notes in that folder if they
differ from this page.

</details>

---

## 1. Open your project's Agent

1. On <https://replit.com>, select **Library** in the left sidebar, then the
   **Projects** tab.
2. Click your app's project card, for example `recipe-finder`. The **Project
   Editor** opens with the **Agent** chat.

## 2. Add the coolify-ready skill

There are two ways. **Option A is best if you'll make many apps**, because you
add it once to your workspace.

### Option A: Import it from GitHub into your workspace (once)

1. In the Agent chat, click **+**, then **Use a skill**. The **Workspace
   Skills** picker opens.
2. Choose **Add from GitHub** *(⚠️ Verify)* and paste the public folder
   address of this kit's skill. To get it, open this kit's
   `replit-skill/coolify-ready` folder on GitHub and copy the address from
   your browser. It looks like
   `https://github.com/<kit-owner>/replit2coolify/tree/main/replit-skill/coolify-ready`,
   where `<kit-owner>` is the account or organization that hosts the kit.
3. Select **Preview skills**, tick **coolify-ready**, then select **Import**.

The skill now appears on the **Skills** tab under the **GitHub** filter and
can be used in every project.

**If you can't import it:** who can manage workspace skills depends on your
Replit plan ([Agent Customization](https://docs.replit.com/features/agent/agent-customization)).
Use Option B instead.

### Option B: Put the skill file inside one project

Replit also picks up skills stored inside a project at exactly
**`.agents/skills/coolify-ready/SKILL.md`**.

1. Open
   [`replit-skill/coolify-ready/SKILL.md`](../../replit-skill/coolify-ready/SKILL.md)
   in this project and copy all of its text.
2. Easiest: in the Agent chat, write *"Create the file
   .agents/skills/coolify-ready/SKILL.md with exactly this text:"* and paste
   the text after it.
3. Start a **new** Agent chat so the Agent notices the skill.

<details>
<summary>Creating the file by hand, and a fallback</summary>

In the project's file tree, create a folder named `.agents`, inside it a
folder named `skills`, inside that a folder named `coolify-ready`, and inside
that a file named `SKILL.md`. Paste the text and save. Spell it exactly: the
dot at the start of `.agents`, the plural `skills`, and capitals in
`SKILL.md`. Names starting with a dot may be hidden; look for an option to
show hidden files in the file tree's menu *(⚠️ Verify)*.

If the Agent doesn't pick the skill up, save the same text as any file in
your project, for example `coolify-ready.md`. The Agent then **won't** find it
by itself: say in every request *"Read coolify-ready.md and follow it."*

Skills only affect **new** Agent conversations. If a chat is already open,
start a new one after adding the skill.

</details>

---

## 3. Ask the Agent to do the work

In the project's **Agent** chat, send a message like this:

> Please make this app ready to deploy on Coolify. Use the coolify-ready
> skill. Don't remove any features. When
> you're done, explain in simple terms what you changed, which port the app
> uses, and which environment variables (secrets) I'll need to enter in
> Coolify.

**What you'll see:** the Agent reads your app, changes or adds some files
(you'll probably see a new `Dockerfile`, `docker-compose.yaml` and
`DEPLOY_NOTES.md`), may test the app, and then sums up what it did.

> **💬 Ask your ChatGPT coach** *(optional)*. The Replit Agent changes the
> code; the coach helps you understand and check the result:
>
> *"I'm on step 3 of the builder guide. The Replit Agent used the
> coolify-ready skill and wrote this summary (secret values removed): [paste].
> Help me check it against the 'Done? Check' list before I push."*
>
> Share environment-variable **names** only, never their values.

### Keep the Agent's summary

**Copy the Agent's final summary** into a note somewhere safe. You (or the
admin) will need these details in step 4:

- [ ] **Build pack:** does the app use a `Dockerfile` or a
      `docker-compose.yaml`?
- [ ] **Port:** which number does the app listen on (for example `3000`,
      `5000` or `8080`)?
- [ ] **Environment variables:** the list of names, such as `DATABASE_URL`
      or `OPENAI_API_KEY`. (Names only. Never paste the actual secret values
      into a chat or note that others can see.)
- [ ] **Database or file storage:** does the app need one? If so, the admin
      may need to help set it up in Coolify.
- [ ] **AI features:** if the app uses AI, which provider and model, and the
      AI variable names (for example `AI_PROVIDER`, `AI_API_KEY`, `AI_MODEL`).
      If the Agent mentions "Replit managed" AI, follow
      [Choosing an AI provider for your app](ai-providers.md) before pushing.

### Check the app still works on Replit

Click **Run** in the Project Editor and use the app as normal. The changes should not break
it on Replit. If something is broken, tell the Agent what's wrong, in plain
words.

### Send the changes to GitHub

In the Project Editor, select **Tools** → **Git**, then push the changes just as in
[step 2, section 4](02-connect-replit-to-github.md#4-push-your-code-for-the-first-time):
write a message such as `Make app Coolify-ready`, **Commit**, then **Push**.
Review the changes for secrets and verify the agreed `owner/repo` and target
branch before pushing.

**Why:** Coolify only sees what's on GitHub. Changes that stay in Replit are
invisible to it.

---

## Existing apps vs new apps

### Existing apps (already built on Replit)

Do everything on this page once for each app. Older apps are more likely to
use **Replit-only features**. If the Agent says it had to replace something
(for example Replit's built-in database), ask it:

> What data needs to be moved from Replit to the new setup, and how?

Then share the answer with the admin **before** switching visitors over to
Coolify, so no data is lost.

### New apps (starting from scratch)

Make the app Coolify-ready **from the beginning**. It's much easier than fixing
it later:

- If you imported the skill into your **workspace** (Option A), simply include a line in
  your very first request to the Agent, for example:

  > Build me a recipe-finder app. It will be hosted on Coolify, so use the
  > coolify-ready skill from the start (include a Dockerfile, read the port
  > and secrets from environment variables, and avoid Replit-only services).

- If you use Option B, create `.agents/skills/coolify-ready/SKILL.md` in the
  new project first, then send a request like the one above.

> **Tip:** Replit also has a project file called `replit.md`, which the Agent
> reads in every conversation about that app. You can add a line to it such
> as *"This app is deployed on Coolify. Always use the coolify-ready
> skill."* so the Agent never forgets.

---

## If it looks different

- **The Agent says the app is already Coolify-ready:** great. Ask it to
  confirm the port and the list of environment variables anyway, and continue.
- **The Agent suggests deploying on Replit instead:** say no. Remind it that
  the app will be hosted on Coolify and should follow the instructions.
- **The Agent asks you to choose between options you don't understand:** ask
  it to explain the choices in simple terms and say which it recommends, or
  pass the question to the admin.
- **The app breaks on Replit after the changes:** tell the Agent exactly what
  you see (copy any red error text). You can also use Replit's **checkpoints**
  or **rollback** feature to go back to the version before the changes.

More help: [Troubleshooting](troubleshooting.md#the-replit-agent).

---

## Done? Check:

- [ ] The app has a `Dockerfile` or `docker-compose.yaml`.
- [ ] You've written down the build pack, port and environment-variable
      names.
- [ ] The app still works when you click **Run** in Replit.
- [ ] The changes have been **pushed** to GitHub.

Next: [Step 4: Deploy the app on Coolify](04-deploy-on-coolify.md)

*References: Replit documentation, "Agent Skills"
(<https://docs.replit.com/features/agent/skills>), "Agent Customization"
(<https://docs.replit.com/features/agent/agent-customization>) and "replit.md"
(<https://docs.replit.com/features/project-setup/replit-dot-md>).*
