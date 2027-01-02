# Troubleshooting

[Deutsch](../de/builder/troubleshooting.md) · [← Back to the overview](README.md)

Something not working? Find the section that matches, and follow the steps in
order. **Golden rule:** when you ask for help (from the Replit Agent or the
admin), say what you did, what you expected, and what happened instead, and
include any error text, copied exactly.

> **Never share secrets when asking for help.** Before pasting a log or
> screenshot, check it doesn't contain passwords, API keys or your real server
> address if you're posting somewhere public.

> **💬 Ask your ChatGPT coach** *(optional)*. Start with the matching section
> below. If you're still stuck, tell the coach which step you're on:
>
> *"I'm on step [number] of the builder guide. I did [what you did] and
> expected [what should happen], but [what happened]. Here's the error text
> with secrets removed: [paste]."*
>
> The coach explains and guides; the Replit Agent changes your app's code; the
> admin handles anything in [When to ask the admin](#when-to-ask-the-admin).
> Remove passwords, keys, tokens and private data before pasting.

---

## GitHub and Replit

### I'm locked out of GitHub / lost my phone

Use one of the **recovery codes** you saved in
[step 1](01-create-github-account.md#recommended-use-an-authenticator-app).
On the GitHub login page, after your password, look for an option such as
**Use a recovery code** *(label may differ)*. If you don't have the codes,
follow GitHub's account recovery process; this can take several days.

### Replit says "authentication failed" or "permission denied" when pushing

Replit's permission may be missing or expired, or your account may lack
write access. This isn't the Coolify GitHub App connection.

1. In the Project Editor, select **Tools** → **Git** and sign in to GitHub again
   ([step 2, section 2](02-connect-replit-to-github.md#2-sign-in-to-github-from-replit-first-time-only)).
2. If Replit asks to **pass GitHub credentials** or **confirm for this
   session**, accept.
3. Verify your organization membership, repository write access and the
   agreed `owner/repo` and branch. Then try **Push** again.

### Push is rejected because GitHub has changes I don't have

Someone or something changed the code on GitHub directly (for example editing
a file on the GitHub website).

1. Check the remote and branch, then click **Pull** in the Git tool. This
   fetches the changes.
2. Review the result, then click **Push** again.
3. If Replit reports a **conflict**, ask the Replit Agent: *"Git reports a
   conflict when pulling. Please resolve it, keeping my latest changes."* Or
   ask the admin.

### I made the repository public by mistake

On GitHub, open the repository → **Settings** → scroll to the
**Danger Zone** → **Change visibility** → **Make private**. If the repository
contained any secrets (passwords, API keys) while public, treat them as
leaked: create new ones with the service that issued them, and update them in
Replit and Coolify.

---

## The Replit Agent

### The Agent doesn't seem to follow the Coolify instructions

- Start a **new** Agent chat. Skills and instruction files are picked up at the
  start of a conversation.
- Mention it directly: *"Use the coolify-ready skill."*
- Check the skill is really there ([step 3](03-make-app-coolify-ready.md)):
  either listed in the Agent chat under **+** → **Use a skill**, or saved in
  the project at exactly
  `.agents/skills/coolify-ready/SKILL.md`. A small spelling difference in
  that path (missing dot, `skill` instead of `skills`) means Replit won't find
  it.

### The Agent wants to deploy on Replit

Say no, and remind it: *"This app is hosted on Coolify, not Replit. Don't set
up a Replit deployment."*

### The app works on Replit but not on Coolify

This is the most common problem, and usually one of these:

- **Wrong port:** Coolify's **Ports Exposes** doesn't match the app's port.
- **A missing environment variable:** a secret exists in Replit's
  **Secrets** but wasn't added in Coolify.
- **A Replit-only feature:** the app still uses Replit's built-in database,
  storage or login, which don't exist outside Replit.

Copy the end of the Coolify log (see below) into the Agent and ask it to
check these three things.

### AI features stopped working after moving

The app's AI features worked on Replit but fail on Coolify, or stopped after
you switched keys.

1. **Still using Replit's built-in AI?** Replit-managed AI access doesn't work
   outside Replit. Switch to your own key:
   [Choosing an AI provider for your app](ai-providers.md).
2. **Variables missing or misspelled?** Compare Coolify's **Environment
   Variables** with the AI names in `DEPLOY_NOTES.md` (for example
   `AI_PROVIDER`, `AI_API_KEY`, `AI_MODEL`, `AI_BASE_URL`), then redeploy.
3. **Check the application log** for the error text:
   - "unauthorized", "invalid API key" or status 401/403: wrong or deleted
     key, or a key from a different provider than `AI_PROVIDER`.
   - "model not found" or 404: `AI_MODEL` isn't available from that provider
     or gateway; copy the exact name from its model list.
   - "insufficient credit", "quota" or status 402/429: add credit or raise the
     spending limit in the provider's console.
4. Still stuck? Paste the cleaned-up error (no keys) into the Replit Agent.

---

## Deploying on Coolify

### Let Replit Agent diagnose (read-only)

1. In your Coolify team, create a short-lived token as in [step 4](04-deploy-on-coolify.md#fast-path-let-replit-agent-deploy-it),
   scoped to this app, with **read** only. Add **read:sensitive** only if
   you need build logs and accept that it can also expose app secrets.
   ⚠️ Verify on your instance: v4.7.13 source uses these abilities and
   omits build logs without sensitive-read access.
2. Save it in Replit **Secrets** as `COOLIFY_DIAGNOSTICS_TOKEN` with the
   `COOLIFY_URL` from step 4. In **Agent**: **“Use `coolify-ready` to diagnose
   this app's latest Coolify deployment. Make no changes and show no raw logs.”**
3. Use the plain-language findings to decide what to fix. If logs are hidden,
   read them in Coolify as below. Revoke the diagnostic token in Coolify and
   remove it from Replit Secrets when finished.

### How to read the logs

There are two kinds of log in Coolify:

- **Deployment logs** (under **Deployments**, click the latest one): what
  happened while **building** the app. Look here if the deployment **failed**.
- **Application logs** (the **Logs** tab): what the app says while it's
  **running**. Look here if the deployment **succeeded** but the site doesn't
  work.

In both, the useful part is usually at the **bottom**. Copy the last 20–30
lines and give them to the Replit Agent, or to the admin.

### No deployment server is listed

**⚠️ Verify:** Start in the Coolify team the admin named, using your own account.
If the server still doesn't appear, ask the admin to check these in order:

1. **Wrong team or no server registered:** the intended team must own the
   deployment server; a new team doesn't inherit `localhost`.
2. **Server unusable:** check SSH reachability and Coolify validation.
3. **Builds only:** a build-only server can't host the app.
4. **Placement denied:** `localhost` is for the admin on the single-host
   path. On the separate host, the admin should check your Member access
   and the first-app rules in [Builder access](../admin/04-builder-access.md),
   not promote you just to fill the list.

### My repository isn't listed in Coolify

**⚠️ Verify:** for a newly created repo, click **Refresh** in the picker
if available, or reload the page and reopen the GitHub App wizard.
If it's still missing, check the active team and that you can select its
GitHub App. Ask the admin to verify installation access if needed.

- If your apps live in the **admin's organization**: check the repository
  was created in the organization, not in your personal account (the
  repository address starts with the organization's name). If it's in the
  wrong place, ask the admin; it can be moved ("transferred").
- If your apps live in **your personal account**: the Coolify GitHub
  connection must be allowed to see your repositories. Ask the admin; you may
  need to approve access once, on GitHub, under **Settings → Applications**
  *(label may differ)*. See [Alternatives](../alternatives.md) for personal
  repositories; don't use one as an accidental fallback.
- If access was given only to **selected repositories**, the new one must be
  added to that list (on GitHub, the app's **Configure** page). Ask the admin
  if unsure.

### The deployment fails during the build

- The log mentions **"Dockerfile not found"** or **"no such file"**: the
  build pack doesn't match the repository, or the recipe file wasn't pushed.
  Check the file exists on GitHub, and that the **Build Pack** is set to
  **Dockerfile** or **Docker Compose** accordingly.
- The log mentions **missing packages** or **"module not found"**: paste the
  error into the Replit Agent; it can usually fix the recipe file.
- The build stops with **"out of memory"** or simply stops: the server may be
  too small for this build. Tell the admin.

### The deployment succeeds but the site shows an error

| What you see | Likely cause | What to do |
| --- | --- | --- |
| **"Bad Gateway"** or **"502"** | The app isn't answering on the expected port, or crashed on start. | Check **Ports Exposes**. Then check the **Logs** tab for a crash message. |
| **"No available server"** or **"404 page not found"** (plain text) | The web address isn't linked to the app. | Check the **Domains** field, save, and **Redeploy**. |
| The browser warns that the connection **isn't secure** | The HTTPS certificate isn't ready, or the address doesn't point at the server yet. | Wait 5–10 minutes and try again. If it persists, ask the admin to check the DNS record. |
| **"This site can't be reached"** | The web address doesn't exist yet. | Ask the admin to set up the address (DNS), or use **Generate Domain** for testing. |
| The app loads but **can't log in / save data** | A missing environment variable or database. | Compare the variables in Coolify with Replit's **Secrets**. Ask the admin about databases. |

### I pushed changes but the live site hasn't changed

1. Did you actually **Push**, not just commit? Check the agreed repository
   on GitHub: does the branch configured in Coolify show your latest commit
   message?
2. In Coolify, open the app → **Deployments**. Is there a new deployment?
   - **No:** automatic deployment may be off. See
     [step 4, section 7](04-deploy-on-coolify.md#7-check-automatic-deployments-are-on),
     or click **Deploy**/**Redeploy** manually.
   - **Yes, but failed:** read the deployment log (above).
   - **Yes, and finished:** refresh the page in your browser, or try a
     private/incognito window.

### I can't log in to Coolify

**Locked out by Coolify 2FA?** Try a saved recovery code yourself. If that
doesn't work, ask your admin to follow the [Coolify account recovery guide](../admin/07-reset-builder-2fa.md).
Never send anyone your password or a code. For other sign-in errors, tell the
admin what you see without sharing secrets.

---

## When to ask the admin

Ask the admin when anything involves:

- the **server** itself (too slow, out of space, down),
- **web addresses** (DNS) or **HTTPS** certificates,
- **databases** or moving data from Replit,
- **Coolify's access to GitHub**, or
- anything where you're unsure and worried about breaking something.

That's what they're there for.
