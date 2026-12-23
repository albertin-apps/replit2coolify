# Step 3: Make the app Coolify-ready

[Deutsch](../de/builder/03-make-app-coolify-ready.md) · [← Back to the overview](README.md)

**Time needed:** about 15–30 minutes per app, mostly waiting for the Replit
Agent. **You do this:** once per app. New apps can be made Coolify-ready from
the very start (see the end of this page).

---

## What this step does, and why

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
  while the app runs on Replit.

You don't have to make these changes yourself. This project provides an
**instruction file for the Replit Agent** that explains them, so the Agent can
do the work and tell you what it changed.

> **Where the instruction file is:** in this project at
> [`replit-skill/coolify-ready/SKILL.md`](../../replit-skill/coolify-ready/SKILL.md).
> It's a Replit **Skill** called **coolify-ready**. Its exact contents are
> maintained separately; follow any notes in that folder if they differ from
> this page.

For more help setting it up, see the [Replit Skill guide](../../replit-skill/README.md).

---

## Choose how to give the instructions to the Replit Agent

There are two ways. **Option A is best if you'll make many apps**, because you
set it up once.

### Option A: Add it as a workspace Skill (set up once, used everywhere)

Replit lets you add **Skills** to your workspace: reusable instructions the
Agent loads whenever a task needs them. Once added, the Agent can use the
Coolify instructions in **every** app, old and new.

1. Get the `replit-skill/coolify-ready/` folder from this project. On the
   project's GitHub page, open the folder and download its files, or ask the
   admin to send them to you as a `.zip` file.
2. In Replit, open your **Settings** and find **Customization** → **Skills**
   *(labels may differ)*.
3. Click **Create skill**, then **Choose file or folder**, and upload the
   `coolify-ready` folder (or the `.zip`).
4. Make sure the skill is switched **on**.

**If you can't find Skills:** Replit is still developing this feature and what
you can do depends on your plan. Use Option B instead.

> Skills only affect **new** Agent conversations. If a chat is already open,
> start a new one after adding the skill.

### Option B: Put the Skill inside one app (per app)

Replit also picks up Skills stored inside an app, at a fixed location:
**`.agents/skills/coolify-ready/SKILL.md`**. If the file is in exactly that
place, the Agent finds it by itself; you don't need to point it there.

1. Open
   [`replit-skill/coolify-ready/SKILL.md`](../../replit-skill/coolify-ready/SKILL.md)
   in this project and copy all of its text.
2. In your Repl, create the file **`.agents/skills/coolify-ready/SKILL.md`**:
   - In the **Files** panel, create a folder named `.agents`, inside it a
     folder named `skills`, inside that a folder named `coolify-ready`, and
     inside that a file named `SKILL.md`. Paste the text in and save.
   - Spell it exactly as shown: the dot at the start of `.agents`, the plural
     `skills`, and capital letters in `SKILL.md`.
   - **Can't see the `.agents` folder after creating it?** Names starting with
     a dot are "hidden". Look for a **Show hidden files** option in the Files
     panel's menu *(label may differ)*. Or simply ask the Agent: *"Create the
     file .agents/skills/coolify-ready/SKILL.md with exactly this text:"* and
     paste the text after it.
3. Start a **new** Agent chat so the Agent notices the new Skill.

**Fallback:** if Replit doesn't seem to pick the Skill up, you can save the
same text as any file in your Repl (for example `coolify-ready.md`). In that
case the Agent will **not** find it by itself: you must say in every request
*"Read coolify-ready.md and follow it."*

---

## Ask the Agent to do the work

Open the **Agent** chat in your Repl and send a message like this:

> Please make this app ready to deploy on Coolify. Use the coolify-ready
> skill. Don't remove any features. When
> you're done, explain in simple terms what you changed, which port the app
> uses, and which environment variables (secrets) I'll need to enter in
> Coolify.

**What you'll see:** the Agent reads your app, changes or adds some files
(you'll probably see a new `Dockerfile` or `docker-compose.yaml`), may test
the app, and then sums up what it did.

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

### Check the app still works on Replit

Click **Run** in Replit and use the app as normal. The changes should not break
it on Replit. If something is broken, tell the Agent what's wrong, in plain
words.

### Send the changes to GitHub

Push the changes to GitHub, just as in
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

- If you added the **workspace Skill** (Option A), simply include a line in
  your very first request to the Agent, for example:

  > Build me a recipe-finder app. It will be hosted on Coolify, so use the
  > coolify-ready skill from the start (include a Dockerfile, read the port
  > and secrets from environment variables, and avoid Replit-only services).

- If you use Option B, create `.agents/skills/coolify-ready/SKILL.md` in the
  new Repl first, then send a request like the one above.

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
  or **rollback** feature to go back to the version before the changes
  *(label may differ)*.

More help: [Troubleshooting](troubleshooting.md#the-replit-agent).

---

## Done? Check:

- [ ] The app has a `Dockerfile` or `docker-compose.yaml`.
- [ ] You've written down the build pack, port and environment-variable
      names.
- [ ] The app still works when you click **Run** in Replit.
- [ ] The changes have been **pushed** to GitHub.

Next: [Step 4: Deploy the app on Coolify](04-deploy-on-coolify.md)

*References: Replit documentation, "Agent Customization"
(<https://docs.replit.com/features/agent/agent-customization>) and "replit.md"
(<https://docs.replit.com/features/project-setup/replit-dot-md>).*
