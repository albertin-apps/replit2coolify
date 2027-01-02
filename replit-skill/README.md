# Prepare a Replit app for Coolify

**English** · [Deutsch](README.de.md)

This skill tells Replit Agent how to prepare your app without breaking **Run**. Preparation does not push, deploy or move live data. Separate commands can connect to GitHub, deploy to Coolify or diagnose a deployment. Try it on one app first.

After the skill runs, use `DEPLOY_NOTES.md` to
[let Agent deploy it to Coolify](../docs/builder/04-deploy-on-coolify.md) on your team's
separate deployment host. On the single-host alternative, send the repository,
branch and notes to the admin instead.

If the app uses Replit's built-in AI ("Replit managed"), the skill switches it
to your own provider key and asks which provider to use. Choose one first with
[Choosing an AI provider for your app](../docs/builder/ai-providers.md).

If you're following the kit's recommended automated workflow for the first time, finish
the [GitHub handoff](../README.md#start-here-get-github-ready-first) before starting in Replit.

1. On `https://replit.com`, select **Library** in the left sidebar, then the **Projects** tab, and click your app's project card to open it in the Project Editor. If the app already serves people, leave the live version running and work on a branch or copy. Back up the database and uploaded files separately; a copy of the code is not a data backup.
2. Open [the skill file](coolify-ready/SKILL.md) and copy its raw text, starting with the first `---`. In your Replit project's **Files** tool, create `.agents/skills/coolify-ready/SKILL.md` (create the folders if needed) and paste the text there. This path starts in the project's top folder, beside files such as `replit.md`. Don't replace your existing `replit.md`.
3. Paste one of the prompts below into **Agent** chat inside that app. If Agent doesn't find the skill, ask it to open `.agents/skills/coolify-ready/SKILL.md` and confirm it read it before editing. If you can't add the file, paste the skill text into Agent chat with the prompt instead; this applies to that conversation only.
4. Review the choices Agent raises before approving changes to logins, stored data, or hosting. When Agent finishes, open `DEPLOY_NOTES.md`. It tells you what to create and enter in Coolify, what still needs moving, and what Agent could actually check. Save it with the app code, not with your secret values.

**Existing app**

> Use the `coolify-ready` skill to prepare this existing app. First tell me what it relies on and whether anything needs my decision before you make changes. Keep it working in Replit and don't change the live app.

**New app** (after opening its project from **Library** → **Projects**)

> Use the `coolify-ready` skill while building this new app. Make it work with Replit Run and on Coolify. Ask before choosing a service that costs money or changes how people sign in or where their data is kept. Don't publish or deploy it yet.

For several projects, the source file in this repository is `replit-skill/coolify-ready/SKILL.md`. In Replit, you can import it once into your workspace: in Agent chat, select **+** → **Use a skill**, paste the public address of this folder as shown in your browser (for example `https://github.com/<kit-owner>/replit2coolify/tree/main/replit-skill/coolify-ready`, where `<kit-owner>` hosts this kit), select **Preview skills**, then **Import** ([Agent Skills](https://docs.replit.com/features/agent/skills)). Who can manage workspace skills depends on your plan ([Agent customization](https://docs.replit.com/features/agent/agent-customization)). Replit also reads [top-level `replit.md`](https://docs.replit.com/features/project-setup/replit-dot-md) as project context; the skill folder is the format for this reusable workflow. You don't need GitHub or ChatGPT to install it by copying the file.
