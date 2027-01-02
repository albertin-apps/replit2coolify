# Step 4: Deploy the app on Coolify

[Deutsch](../de/builder/04-deploy-on-coolify.md) · [← Back to the overview](README.md)

**Time needed:** about 15–30 minutes per app, including the first build.
**Recommended path:** let Replit Agent deploy to your team's separate
deployment host. Use the manual steps below if the API path doesn't fit.

<details>
<summary>Alternative: the admin adds the app on a single host</summary>

If you chose one host, the admin adds each app on `localhost`. Send them:

- the full **GitHub repository name** (for example `your-org/recipe-finder`)
  and the **target branch**,
- the **build pack** (Dockerfile or Docker Compose) and **port** from
  [step 3](03-make-app-coolify-ready.md#keep-the-agents-summary),
- the **names** of the environment variables, and pass the secret values to
  them **privately** (not by ordinary email or chat; ask the admin how they'd
  like to receive them), and
- the **web address** you'd like, if you have one in mind.

Once the admin confirms the app is running and Auto Deploy works, continue
to [step 5](05-updates-and-new-apps.md).

</details>

---

<details>
<summary>What this step does, and why</summary>

So far your code is in GitHub. Now you tell Coolify:

1. **which repository** to collect,
2. **how to build it** (with the recipe file the Agent made),
3. **which door (port)** the app answers on,
4. **which secrets** it needs, and
5. **which web address** visitors should use.

By default a GitHub push doesn't create a Coolify resource. The admin can
opt a repo into [GitHub Actions provisioning](../admin/06-api-automation.md).
Otherwise, once the app exists, Coolify's **Auto Deploy** can deploy pushes
to its configured branch.

> **About button names.** Coolify is updated often. The labels below come
> from Coolify's documentation and v4.7.13 source; if yours differ slightly,
> look for the closest match. Coolify's own help is at
> <https://coolify.io/docs>.

</details>

---

## Before you start

- [ ] Your app is on GitHub and was made Coolify-ready (steps 2 and 3).
- [ ] You have the Coolify address from the admin, for example
      `https://coolify.example.com`, and your login.
- [ ] The admin has confirmed that the server, project and **Coolify GitHub
      App** are ready, and that this GitHub App can read the agreed
      `owner/repo` in the organization you joined
      ([step 1, section 6](01-create-github-account.md#6-join-the-admins-github-organization)).
      Replit's GitHub authorization doesn't provide this access. For personal
      repositories, see [Alternatives](../alternatives.md).

## Fast path: Let Replit Agent deploy it

1. Confirm the Agent prepared and pushed a root `Dockerfile`, `DEPLOY_NOTES.md`
   and `coolify.json`. Use the manual path for Compose or if the app still
   needs a database, volume, data move or other setup the Agent can't perform.
2. **One time:** sign in to Coolify with your account, select your assigned team,
   then go to **Keys & Tokens → API Tokens → New token**. Grant **read**,
   **write** and **deploy** for the current team only, with a short expiry.
   Never select **root**. Ask the admin to confirm REST API access is enabled.
3. In Replit **Secrets**, set `COOLIFY_URL` to the admin's HTTPS Coolify address
   and paste the token into `COOLIFY_API_TOKEN`. Have any approved portable
   app values ready in Replit Secrets. Never paste them into Agent chat.
4. In **Agent** chat: **“Use the `coolify-ready` skill to deploy this app to
   Coolify. Show me the target and ask before each change. Don't print secrets.”**
   Confirm the team, repository, branch and domain. After Agent reports the
   outcome, open the app over HTTPS and try its main action.

<details>
<summary>Permissions, fallback and revocation</summary>

⚠️ Verify on your instance: v4.7.13 source permits a Member with team-wide
Write/Deploy to create the token and create, configure and deploy on the
team's deployment host, subject to the resource and GitHub App permissions.
Project-only tokens cannot use team-wide discovery or the private GitHub
source. Don't raise your role if access fails. Agent checks `curl` and `jq`
in Replit Shell; their availability and this API flow still need live testing.
Use an unused hostname the admin approves, with DNS already set up and
Coolify automatic DNS off for that domain.
Use the manual path if any check fails. Don't run this and GitHub Actions
provisioning at the same time.

When finished or if the token is exposed, use **Keys & Tokens → API Tokens →
Revoke** on that token, confirm, then remove `COOLIFY_API_TOKEN` from Replit
Secrets. Use the [read-only diagnostic path](troubleshooting.md#let-replit-agent-diagnose-read-only)
if you only need deployment status or logs.

</details>

## Manual fallback: Use the Coolify dashboard

> **💬 Ask your ChatGPT coach** *(optional)* to guide you one screen at a time:
>
> *"I'm on step 4 of the builder guide, deploying in Coolify. My repository is
> `example-org/example-app` on branch `main`. The Agent's summary says build
> pack: [Dockerfile or Docker Compose], port: [number], environment variables:
> [names only]. Walk me through adding the app, one screen at a time."*
>
> The coach can't click in Coolify for you. Never paste your Coolify password
> or secret values; enter those only in Coolify. Optional: ChatGPT's cloud
> browser can fill in these forms while you watch and confirm each change; see
> [Optional helpers](optional-helpers.md#b-chatgpts-cloud-browser-for-coolify-forms).

---

## 1. Log in to Coolify

1. Open the Coolify address in your browser (e.g. `https://coolify.example.com`).
2. Accept the invitation and sign in with your own account. Switch to the
   Coolify team the admin named.

**What you'll see:** the Coolify **dashboard**, with a menu on the left
(**Dashboard**, **Projects**, **Servers**, and more).

**If the browser warns that the site isn't secure:** stop and tell the admin.
Don't type your password into a page with a security warning.

## 2. Open your team's project

In Coolify, a **project** is just a folder that groups related apps.

1. Click **Projects** in the left menu.
2. Open the project the admin set up and select the agreed **environment**,
   such as `production`.

## 3. Add your app as a new resource

1. **⚠️ Verify:** click **+ New** or **Add Resource** in your project.
2. Choose **Git Repository (with GitHub App)** in v4.7.13.
   **⚠️ Verify:** other releases may call it **Private Repository (with GitHub App)**.
   - **⚠️ Verify:** when asked for a server, choose the deployment target the
     admin named, not `localhost`. If it isn't listed, see [No deployment server](troubleshooting.md#no-deployment-server-is-listed).
3. Choose the **GitHub App** the admin set up (there's probably only one).
4. **Repository:** pick your app's repository, then select **Load repository**
   if shown (⚠️ Verify).
   - **If it's new and not listed,** click **Refresh** in the repository picker
     if available (⚠️ Verify), or reload and reopen the GitHub App wizard.
     If it's still missing, see
     [Troubleshooting](troubleshooting.md#my-repository-isnt-listed-in-coolify).
5. **Branch:** the agreed branch you pushed to in step 2 (usually `main`).
6. **Build Pack:** choose what the Agent documented in `DEPLOY_NOTES.md`:
   - **Dockerfile** if the app has a file called `Dockerfile`, or
   - **Docker Compose** if it has a `docker-compose.yaml` (or `.yml`).
7. **Port / Ports Exposes:** if Coolify asks now, enter the port from the
   Agent's summary (for example `3000`). Otherwise set it in the next section.
8. Click **Continue**.

**What you'll see:** the app's **Configuration** page, with tabs or sections
such as **General**, **Environment Variables**, **Advanced**, **Logs** and
**Deployments**.

> **TODO (screenshot):** Coolify "New resource" page showing "Private
> Repository (with GitHub App)".

## 4. Check the general settings

On the **General** section of the Configuration page:

- **Ports Exposes:** must match the port your app listens on (from the Agent's
  summary). If this is wrong, the app builds but visitors get an error.
- **Domains:** this is the web address of your app.
  - **To test quickly,** click **Generate Domain**. Coolify creates a
    temporary address that works straight away (it may end in something like
    `.sslip.io`).
  - **For the real address,** enter it with `https://` at the front, for
    example `https://myapp.example.com`. The admin must first point that
    address at the server (a "DNS record"). **Ask the admin which addresses
    you may use.** Once it's set up, Coolify obtains the HTTPS padlock
    certificate automatically.
  - For **Docker Compose** apps, the domain is set per service: look for a
    **Domains** box next to the service that serves the website.
- Click **Save**.

## 5. Add the environment variables (secrets)

**Environment variables** are settings the app reads when it starts: database
addresses, API keys, passwords. Keeping them here, instead of in the code,
keeps secrets out of GitHub. On Replit you may have stored these under
**Secrets**; Coolify needs its own copy.

1. Open **Environment Variables**.
2. For each name in the Agent's list, add a variable:
   - **Name** (also called **Key**): exactly as written, for example
     `OPENAI_API_KEY`. Capital letters and underscores matter.
   - **Value:** the secret itself. Copy it from Replit's **Secrets** tool, or
     from wherever you got it originally.
3. Click **Save** (or **Update**).

**Tips:**

- Coolify may offer a **Developer view** *(label may differ)* where you can
  paste many lines at once in the form `NAME=value`. Handy if there are many.
- Leave special options such as **Build Variable** alone unless the Agent or
  the admin said otherwise.
- **The app uses AI?** Add the AI variables from `DEPLOY_NOTES.md`, for
  example `AI_PROVIDER`, `AI_API_KEY`, `AI_MODEL` and, if listed,
  `AI_BASE_URL`. Use the key you created for this app, not Replit-managed
  values; see [Choosing an AI provider for your app](ai-providers.md).
  After deploying, use the AI feature once to test it.
- **The app needs a database?** Ask the admin to add one in Coolify (from the
  same project, **+ New** → **Database**). Coolify then shows a connection
  address to paste into a variable such as `DATABASE_URL`.

## 6. Deploy

1. Click **Deploy** (top right of the app's page).
2. Coolify starts building. Click **Logs** or the latest entry under
   **Deployments** to watch progress.

**What you'll see:** lots of scrolling technical text. That's normal. You don't
need to read it all. It goes through roughly these stages: fetching the code
from GitHub, building, starting the app, and connecting the web address. The
first build can take several minutes.

**When it's finished:** the status shows something like **Running** (often
green), and the deployment is marked **Finished** or **Success**.

3. Open the app's web address (click the link under **Domains**). You should
   see your app.

**If the deployment fails** (red, or a status like **Failed** or
**Exited**):

1. Open the deployment's log and scroll to the **bottom**. The real problem is
   usually in the last 20–30 lines.
2. Copy those lines after removing secrets or other private details.
3. Paste them into the Replit Agent with:
   > My app failed to deploy on Coolify. Here is the end of the deployment
   > log. What's wrong and how do we fix it?
4. Let the Agent fix it. Check the changes, repository and branch, then
   **push** from Replit. Coolify tries again if Auto Deploy is enabled;
   otherwise click **Redeploy**.

Want the error explained first? Paste the same cleaned-up lines into your
[ChatGPT coach](README.md#your-chatgpt-coach-optional-recommended). Let the
Replit Agent make the code changes.

See also [Troubleshooting](troubleshooting.md#deploying-on-coolify).

## 7. Check automatic deployments are on

So that pushes to the configured branch update the live app automatically:

1. Open **Advanced** (in some versions **Advanced → Deployment**).
2. Make sure **Auto Deploy** is **on** *(in newer versions you may instead see
   an "Auto deploy" choice; pick* **Deploy on push (webhooks)***)*.

With the GitHub App connected, confirm a push to the configured branch appears
in **Deployments**. If it doesn't or the setting isn't there, ask the admin.

---

## Done? Check:

- [ ] Coolify shows the app as **Running**.
- [ ] The app opens at its web address, with a padlock in the browser's
      address bar.
- [ ] Auto deploy is on.
- [ ] Your app works as it did on Replit (log in, save something, etc.).

> **Switching visitors over.** If the app was previously used at its Replit
> address, keep the Replit version until you're happy with the Coolify one.
> Then ask the admin about moving any data and pointing your old address at
> Coolify.

Next: [Step 5: Updates and new apps](05-updates-and-new-apps.md)

*References: Coolify documentation (<https://coolify.io/docs>), including
"Automatic deployments" and the Docker Compose build pack page.*
