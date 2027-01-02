# Step 5: Updates and new apps

[Deutsch](../de/builder/05-updates-and-new-apps.md) · [← Back to the overview](README.md)

This is your **everyday routine** once an app has been set up.

---

## Updating an app you've already set up

```mermaid
flowchart LR
    A[Change the app on Replit] --> B[Test with Run]
    B --> C[Commit and Push]
    C --> D[Coolify redeploys automatically]
    D --> E[Check the live site]
```

1. **Make your changes** on Replit as usual, with the Agent or by hand. Open
   the project from <https://replit.com> → **Library** → **Projects** → your
   app's project card.
2. **Test** by clicking **Run** in the Project Editor.
3. **Send the changes to GitHub:**
   1. In the Project Editor, select **Tools**, then **Git** under **Setup**.
   2. Write a short message about what changed, for example
      `Add a search box`.
   3. Review the changes for secrets, then click **Commit**.
   4. Before clicking **Push**, check the agreed `owner/repo` and the branch
      Coolify deploys. Stop if the target doesn't match *(labels may differ)*.
4. **Wait a few minutes.** If Auto Deploy is enabled, Coolify notices the new
   code on the configured branch, rebuilds the app and swaps in the new
   version. You don't need to log in to Coolify.
5. **Check the live site** (for example `https://myapp.example.com`). You may
   need to refresh the page.

<details>
<summary>Things to know about updates</summary>

- **Changes need to be pushed to the deployed branch.** Changes that are
  saved in Replit but not pushed stay on Replit. If the live site hasn't
  changed, check whether you clicked **Push** and used the right branch.
- **Small, frequent pushes are better** than one huge one. If something
  breaks, it's easier to see what caused it.
- **The Replit Agent may commit automatically** (Replit saves "checkpoints").
  That's fine, but those commits still need to be **pushed**. In the Git tool,
  a number next to **Push** usually means there are commits waiting to be
  sent *(may differ)*.
- **New secrets:** if you or the Agent add a new secret in Replit's
  **Secrets** tool (for example a new API key), **also add it in Coolify** under the app's
  **Environment Variables** (or ask the admin), then click **Redeploy** or
  **Restart**. Coolify can't see Replit's Secrets.
- **Did an update go wrong?** Use Replit's rollback/checkpoint feature to go
  back to a working version. Check the changes and target before you
  **push** again. Coolify redeploys if Auto Deploy is enabled.

</details>

### How to see if an update deployed

In Coolify, open your app and click **Deployments**. The newest entry should
show your commit message and a status such as **Finished**. If it says
**Failed**, follow
[step 4, section 6](04-deploy-on-coolify.md#6-deploy) ("If the deployment
fails").

---

## Starting a brand-new app

1. For an app in Replit, install or refresh the [skill](../../replit-skill/README.md).
   Set up the [GitHub token](optional-helpers.md#a4-create-a-private-repository)
   and [Coolify token](04-deploy-on-coolify.md#fast-path-let-replit-agent-deploy-it)
   only for the stages you need.
2. In Replit **Agent**, say **“Move this app to Coolify.”** Agent checks what's
   already done and asks before it prepares the app (step 3), creates/connects
   and pushes the private repo (step 2), and configures/deploys it (step 4).
3. If a stage fails, Agent stops and tells you where to resume. Use the
   individual guides below if a stage doesn't fit. Verify the app before
   moving any traffic or retiring the old version.

Each new app needs its own setup, but it gets quicker each time. Yes, that
includes **one new private repository per app**. On the recommended path,
you or Replit Agent create it and add the Coolify app.

<details>
<summary>Why a new repository every time, and can it be automated?</summary>

Coolify deploys one repository and branch per app, and a Replit project
connects to one repository. Keeping one app per repository means one app's
mistakes or history can't affect another.

- **No per-app Coolify approval:** the GitHub App installation covers
  **All repositories** in the dedicated organization.
- **Alternative:** if the admin creates the repository, connect the URL they
  send you in step 2 instead of creating another.
- **Automation** (an admin script, templates, several apps in one
  repository) is possible but adds work elsewhere. ChatGPT and Replit's MCP
  server can't create the GitHub repository for you. As an alternative to the Git
  pane, you can use `gh` in Replit's Shell; see
  [Optional helpers](optional-helpers.md#a4-create-a-private-repository).
  See also [Alternatives](../alternatives.md#one-repository-per-app).

</details>


1. **Before opening Replit**, use your verified GitHub account, the agreed
   organization and branch. Use the private repository creation access
   confirmed in [step 1](01-create-github-account.md).
2. **Build on Replit** and tell the Agent from the very first message that the
   app will be hosted on Coolify
   ([step 3, "New apps"](03-make-app-coolify-ready.md#new-apps-starting-from-scratch)).
3. **Connect to GitHub** and create a **private** repository in the
   organization, or connect a repo if the admin assigned one
   ([step 2](02-connect-replit-to-github.md)). Confirm Replit's authorization
   and check the owner and branch before pushing.
4. **Add the app in Coolify** in your team on the separate deployment host
   ([step 4](04-deploy-on-coolify.md)). If you chose the single-host alternative,
   send the repository, branch and deploy notes to the admin.

That's it. From then on, it's the update routine above.

### Moving an existing Replit app

Confirm access and the repository as in step 1, then follow steps 2, 3 and 4
for that app. Keep the old Replit-hosted version
running until the Coolify version works properly, then:

- ask the admin about moving any **data** (users, saved records, uploaded
  files) from Replit, and
- once everything works, you can stop the Replit deployment to avoid paying
  for hosting twice.

> **Don't delete the Replit project.** It's still where you build the app.
> Only the Replit *hosting* (Replit "Deployments") becomes unnecessary.

---

## Your one-line cheat sheet

> **Change on Replit → Run to test → Commit → Push → wait a few minutes →
> check the live site.**
