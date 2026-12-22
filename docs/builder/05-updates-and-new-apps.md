# Step 5: Updates and new apps

This is your **everyday routine** once an app has been set up.

[← Back to the overview](README.md)

---

## Updating an app you've already set up

```mermaid
flowchart LR
    A[Change the app on Replit] --> B[Test with Run]
    B --> C[Commit and Push]
    C --> D[Coolify redeploys automatically]
    D --> E[Check the live site]
```

1. **Make your changes** on Replit as usual, with the Agent or by hand.
2. **Test** by clicking **Run** in Replit.
3. **Send the changes to GitHub:**
   1. Open **Tools → Git**.
   2. Write a short message about what changed, for example
      `Add a search box`.
   3. Click **Commit**, then **Push** *(labels may differ)*.
4. **Wait a few minutes.** Coolify notices the new code on GitHub, rebuilds
   the app and swaps in the new version. You don't need to log in to Coolify.
5. **Check the live site** (for example `https://myapp.example.com`). You may
   need to refresh the page.

### Things to know

- **Only pushed changes go live.** Changes that are saved in Replit but not
  pushed stay on Replit. If the live site hasn't changed, the most common
  reason is a forgotten **Push**.
- **Small, frequent pushes are better** than one huge one. If something
  breaks, it's easier to see what caused it.
- **The Replit Agent may commit automatically** (Replit saves "checkpoints").
  That's fine, but those commits still need to be **pushed**. In the Git tool,
  a number next to **Push** usually means there are commits waiting to be
  sent *(may differ)*.
- **New secrets:** if you or the Agent add a new secret on Replit (for
  example a new API key), **also add it in Coolify** under the app's
  **Environment Variables** (or ask the admin), then click **Redeploy** or
  **Restart**. Coolify can't see Replit's Secrets.
- **Did an update go wrong?** Use Replit's rollback/checkpoint feature to go
  back to a working version, then **push** again. Coolify will redeploy the
  older, working version.

### How to see if an update deployed

In Coolify, open your app and click **Deployments**. The newest entry should
show your commit message and a status such as **Finished**. If it says
**Failed**, follow
[step 4, section 6](04-deploy-on-coolify.md#6-deploy) ("If the deployment
fails").

---

## Starting a brand-new app

Each new app needs the one-time setup, but it gets quicker each time:

1. **Build on Replit** and tell the Agent from the very first message that the
   app will be hosted on Coolify
   ([step 3, "New apps"](03-make-app-coolify-ready.md#new-apps-starting-from-scratch)).
2. **Connect to GitHub** and create a new **private** repository
   ([step 2](02-connect-replit-to-github.md)). You won't need to sign in to
   GitHub again; just create the repository and push.
3. **Add the app in Coolify** ([step 4](04-deploy-on-coolify.md)), or send
   the details to the admin and ask them to do it.

That's it. From then on, it's the update routine above.

### Moving an existing Replit app

Follow steps 2, 3 and 4 for that app. Keep the old Replit-hosted version
running until the Coolify version works properly, then:

- ask the admin about moving any **data** (users, saved records, uploaded
  files) from Replit, and
- once everything works, you can stop the Replit deployment to avoid paying
  for hosting twice.

> **Don't delete the Repl.** It's still where you build the app. Only the
> Replit *hosting* (Replit "Deployments") becomes unnecessary.

---

## Your one-line cheat sheet

> **Change on Replit → Run to test → Commit → Push → wait a few minutes →
> check the live site.**
