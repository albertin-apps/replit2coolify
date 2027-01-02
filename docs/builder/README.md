# Builder's guide: moving your Replit apps to your own Coolify server

[Deutsch](../de/builder/README.md) · [Project home](../../README.md)

This guide is for **the person who builds apps on Replit**. We call you the
**builder**. You do not need to be a programmer. Every step explains:

- **what** to click,
- **why** it matters, and
- **what to do if your screen looks different**.

**Short version first.** Each step shows the actions to take. Background and
"why" explanations are folded away in sections like the one below; click the
▶ arrow to open one when you want more detail.

<details>
<summary>When a button on your screen looks different</summary>

Websites rename buttons and move menus from time to time. If a button in this
guide has a slightly different name on your screen, look for the closest
match. Where we're unsure of an exact label, we mark it with
*(label may differ)* or **⚠️ Verify**. The Replit steps say when their labels
were last checked. If you're unsure, send your ChatGPT coach a screenshot
(with private details hidden) instead of guessing.

</details>

---

## The big picture

Today your apps live on **Replit**. Replit is where you *build* them, and it
can also *host* them, which means keeping them running on the internet.

From now on you'll keep **building on Replit exactly as before**, but your apps
will be **hosted on a private server** managed with a tool called **Coolify**.
Someone you know (we call them the **admin**) sets that server up for you,
after setting up the shared GitHub organization.

To get an app from Replit to the server, we use **GitHub** as a post office in
the middle:

```mermaid
flowchart LR
    A[You build on Replit] -->|Push| B[GitHub keeps the code]
    B -->|After Coolify setup| C[Coolify builds and runs it]
    C --> D[Visitors open your app]
```

1. **Replit** is your workshop. You and the Replit Agent write the app here.
2. **GitHub** is a safe, private filing cabinet for your app's code. Replit
   sends ("pushes") a copy of your code there.
3. **Coolify** is the server software. It picks up your code from GitHub, turns
   it into a running app and gives it a web address.

<details>
<summary>Why not just host on Replit?</summary>

With your apps on a host you control, hosting costs are easier to plan and
your apps aren't tied to a single platform. Replit stays the place where you build.

</details>

---

## Who does what

| Task | Who | How often |
| --- | --- | --- |
| Set up and own the GitHub organization, invite you as a member and confirm repository access | **Admin** | Before Coolify setup |
| Verify your GitHub account, join the organization and confirm access | **You** | Before opening Replit |
| Set up your ChatGPT coach (optional, recommended) | **You** | Once, alongside step 1 |
| Set up Coolify, the separate deployment host, your team, domains, HTTPS and the GitHub App | **Admin** | Once, after the GitHub stage |
| Create a private repository and connect the Replit app to it | **You** | Once per app |
| Make the app "Coolify-ready" with the Replit Agent | **You** | Once per app |
| Add the app in Coolify | **You** on the recommended path | Once per app |
| Make changes and send them to GitHub | **You** | Whenever you like |
| Redeploy after changes | **Automatic** | After the app is added and Auto Deploy is enabled |

**Recommended: self-service.** After the one-time setup, you create private
repositories and add apps in your Coolify team on the separate deployment host.
Replit Agent can do both with your approval. A push alone doesn't create an app
unless the admin has enabled the optional Actions workflow.

**Single-host alternative:** the admin adds every app. Send them the
repository name (`owner/repo`) and branch.

---

## The steps

The first time, work through these in order. Each one takes about 10 to 30
minutes.

1. [Verify your GitHub account and join the admin's organization](01-create-github-account.md).
   This is a prerequisite for the recommended automation. The admin starts
   with [GitHub organization setup](../admin/00-github-organization.md),
   before setting up Coolify.

   **Alongside this step (optional, recommended):**
   [set up your ChatGPT coach](#your-chatgpt-coach-optional-recommended).
   Set it up first if you want help creating your GitHub account. Otherwise,
   set it up as soon as you finish this step, before opening Replit.
2. [Connect a Replit app to GitHub](02-connect-replit-to-github.md). Once per
   app.
3. [Make the app Coolify-ready](03-make-app-coolify-ready.md). Once per app,
   using the instruction file in this project.
4. [Deploy the app on Coolify](04-deploy-on-coolify.md). Once per app.
5. [Updates and new apps](05-updates-and-new-apps.md). Your everyday routine
   from then on.

Help pages:

- [Troubleshooting](troubleshooting.md): what to do when something goes wrong.
- [Glossary](glossary.md): plain-language meanings of the technical words.
- [Choosing an AI provider for your app](ai-providers.md): for apps with AI
  features, because Replit's built-in AI doesn't work on Coolify.
- [ChatGPT coach](../../chatgpt/README.md): optional, set up alongside step 1,
  then used throughout the guide.
- [Optional helpers](optional-helpers.md): checking repositories with `gh` in
  Replit, and supervised form filling in Coolify with ChatGPT's cloud browser.
- [Alternatives](../alternatives.md): personal repositories and other
  workflows are separate from the recommended organization-based setup.

---

## Your ChatGPT coach (optional, recommended)

A **ChatGPT coach** is a private ChatGPT Project set up with this kit's
instructions. It follows these steps in the same order and helps when a
screen looks different, a word is unfamiliar, or something fails. You don't
need it, but it helps if you're new to GitHub.

- **When:** alongside [step 1](01-create-github-account.md). Then it's ready
  for connecting Replit, preparing the app, deploying in Coolify, and
  troubleshooting.
- **How:** it takes about five minutes and requires a ChatGPT account. Follow
  [Set up a ChatGPT deployment coach](../../chatgpt/README.md): create a
  private Project, paste in the short coach instructions, upload the coach
  reference file, and start a new chat for each app.
- **Picks up where you left off:** at the start of each chat, the coach asks
  which steps you've already done and skips them.
- **Returning after a pause?** If you set up the coach earlier, first
  [refresh it](../../chatgpt/README.md#already-set-up-the-coach-refresh-it):
  replace its instructions and files with the current ones and start a new
  chat. The setup has changed, so re-check your organization membership,
  private repository creation and Coolify team login too.
- **Where it helps:** look for **💬 Ask your ChatGPT coach** boxes on each
  step. Each one has an example message you can copy and adapt.
- **What it can't do:** it can't click, sign in, or change settings in GitHub
  or Coolify. You do the clicking. ChatGPT's Replit connection only works on
  apps created in that ChatGPT chat, so use the Replit Agent inside your
  project to change your app. Two optional helpers, `gh` in Replit and
  ChatGPT's supervised cloud browser, are explained in
  [Optional helpers](optional-helpers.md). Other extras and their risks are in
  [Alternatives](../alternatives.md#7-optional-helper-tools-decide-before-using).
- **Never paste** passwords, 2FA or recovery codes, API keys, tokens or other
  secret values into ChatGPT. Share variable *names* and error text with
  secrets removed.

---

## Before you start

- [ ] You can open your **email inbox**, because GitHub sends a code there.
- [ ] You have a **smartphone** for a security app (explained in step 1).
- [ ] *(Optional, recommended)* You can sign in to **ChatGPT**, so you can set
      up the [coach](#your-chatgpt-coach-optional-recommended) alongside step 1.
- [ ] Before opening Replit, confirm the GitHub account and organization
      membership, and confirm you can create private repos under the agreed owner
      ([step 1](01-create-github-account.md)).
- [ ] You can log in to your **Replit** account for step 2.
- [ ] Before step 4, confirm the one-time self-service setup is ready. The admin will give you:
  - the **Coolify address**, which looks something like
    `https://coolify.example.com` (yours will be different),
  - a **Coolify invitation**, your team, project, environment and deployment host, and
  - confirmation that Coolify's GitHub App covers **All repositories** in your organization.

> **Keep addresses and passwords private.** This guide uses made-up examples
> such as `coolify.example.com` and `myapp.example.com`. Never post your real
> server address, passwords or secret keys anywhere public: forums, public
> GitHub repositories, or screenshots you share online.

---

## Where this workflow comes from

The general approach (Replit → GitHub → Coolify) follows a publicly available
tutorial in a hosting company's documentation. We used that article only as a
reference for the steps. This project has **no relationship with any hosting
company**, and you don't need any particular provider. The Coolify server can
run anywhere.
