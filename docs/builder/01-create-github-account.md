# Step 1: Verify your GitHub account and join the admin's organization

[Deutsch](../de/builder/01-create-github-account.md) · [← Back to the overview](README.md)

**Time needed:** about 15–20 minutes. **You do this:** once, ever.

---

## What GitHub is, and why you need it

GitHub stores your app's code between Replit and Coolify. You need a free
account, secured with 2FA, and membership in the admin's organization.

<details>
<summary>More about GitHub and this setup</summary>

GitHub is a website that stores the code of software projects. Think of it as
a **filing cabinet with a perfect memory**: every time you save a version of
your app there, GitHub keeps it, so nothing is ever lost.

In our setup GitHub is the **go-between** for Replit and Coolify:

- Replit **sends** your app's code to GitHub.
- Coolify **collects** the code from GitHub and runs it.

Coolify can't reach into Replit directly, so GitHub is the shared meeting
point. You sign in with **your own account**, but the **admin's organization**
owns the repositories in the recommended workflow. A verified account and
membership in that organization are prerequisites for this setup. The admin
starts with [GitHub organization setup](../admin/00-github-organization.md),
before setting up Coolify. A personal repository is a separate choice; see
[Alternatives](../alternatives.md) instead of substituting it here.

GitHub's **Free** plan is all you need. It includes unlimited **private**
repositories (a repository is one app's folder in the filing cabinet).

</details>

> **💬 Ask your ChatGPT coach** *(optional)*. If you
> [set up the coach](../../chatgpt/README.md) before starting, it can guide you
> through signing up and setting up two-factor authentication (2FA), for example:
>
> *"I'm on step 1 of the builder guide. Help me create my GitHub account and
> turn on two-factor authentication. Tell me one thing to click at a time and
> wait for me."*
>
> Never paste your password, emailed or 6-digit codes, the QR code or setup
> key, or your recovery codes into the chat.

---

## 1. Create your account (if you don't already have one)

If you already have the GitHub account you intend to use with Replit, sign in
to it and continue to section 2.

1. Open <https://github.com/signup> in your web browser.
2. Enter your **email address**. Use one you check regularly, because GitHub
   sends important security messages there.
3. Choose a **password**. Make it long and unique (not one you use anywhere
   else). A password manager can create and remember it for you.
4. Choose a **username**. This becomes part of your web addresses on GitHub,
   for example `github.com/your-username`. Pick something simple and
   professional; it's awkward to change later.
5. Answer the **email preferences** question however you like.
6. Complete the **puzzle** GitHub shows to check you're a person.
7. Click **Create account** *(label may differ)*.

> **Signing up with Google or Apple:** GitHub also lets you sign up with a
> Google or Apple account. That works too, but a separate email and password
> keeps things simpler when another site (like Replit) asks you to log in to
> GitHub.

**What you'll see next:** a page asking for a code that GitHub has emailed to
you.

## 2. Verify your GitHub account email

Already have an account? Open your profile picture → **Settings → Emails**.
If your email address is already verified, skip to section 4. Otherwise, use
GitHub's verification option there and check your inbox.

1. Open your email inbox and look for a message from GitHub.
2. Copy the code from that email into the GitHub page (or click the link in the
   email, if there is one).

**Why it matters:** GitHub won't let you create repositories or connect other
services until your email is verified.

**If the email doesn't arrive:** wait a few minutes, check your spam or junk
folder, and look for a **Resend** option on the GitHub page.

## 3. Skip the questionnaire (optional)

GitHub may ask a few questions about how you plan to use it, or suggest a paid
plan. You can answer however you like or skip it. **Choose the Free plan** if
asked. You don't need any paid features.

---

## 4. Turn on two-factor authentication (2FA)

<details>
<summary>What 2FA is, and why GitHub needs it</summary>

**What 2FA is.** Two-factor authentication means logging in needs **two things**: your
password **and** something only you have, usually your phone. Even if someone
learned your password, they still couldn't get in.

**Why it matters here.** GitHub requires 2FA for people who publish code, and your apps will be code on
GitHub. GitHub may show a banner asking you to turn it on within a set number
of days. It's easier to do it now, calmly, than when GitHub insists.

</details>

### Recommended: use an authenticator app

An **authenticator app** shows a new 6-digit number every 30 seconds. Good free
options include Google Authenticator, Microsoft Authenticator, or the one built
into your password manager.

1. Install an authenticator app on your phone.
2. On GitHub, click your **profile picture** (top-right) → **Settings**.
3. In the left menu click **Password and authentication**.
4. Under **Two-factor authentication**, click **Enable two-factor
   authentication**.
5. GitHub shows a **QR code** (a square barcode). Open your authenticator app,
   choose **add account** or **+**, and point the phone camera at the QR code.
6. The app now shows a 6-digit code for GitHub. Type it into the GitHub page
   under **Verify the code from the app**.
7. GitHub shows your **recovery codes**. **This is important:**
   - Click **Download** (or copy them) and keep them somewhere safe, for
     example in your password manager or printed in a drawer.
   - These codes are your spare keys. If you lose your phone, they're the only
     way back into your account.
8. Confirm that you've saved them, and finish.

**If you can't scan the QR code:** click the **setup key** link under the QR
code. GitHub shows a text code you can type into your authenticator app
instead.

### Optional extra: add a passkey

A **passkey** lets you log in with your fingerprint, face or phone unlock
instead of typing codes. GitHub lets you add one **after** you've set up an
authenticator app (or SMS):

1. **Settings** → **Password and authentication**.
2. Under **Passkeys**, click **Add a passkey** and follow the prompts from your
   device.

This is optional; the authenticator app on its own is enough.

> **TODO (screenshot):** GitHub "Password and authentication" page showing the
> "Enable two-factor authentication" button.

---

## 5. Recommended settings

- **Keep repositories private.** When Replit creates a repository for your app
  (next step), choose **Private**. Only people and integrations granted access
  can see the code. Your app's *website* can still be public; private only
  hides the source code. Never put passwords or keys in the repository.
- **Add a profile picture and name** (optional). This helps the admin
  recognise you when you're invited to things.

---

## 6. Join the admin's GitHub organization

A **GitHub organization** is a shared team space, a bit like a shared folder.
The admin owns the organization and invites you as a **member**, not an
owner. Later the admin grants the Coolify GitHub App access to the relevant
repositories; joining by itself doesn't give Coolify access.

1. Make sure GitHub is signed in to the intended account. Give the admin
   that exact username.
2. Look for an email from GitHub with a subject like
   *"… invited you to join …"*. You may also see a notice at the top of the
   GitHub website.
3. Click **View invitation** (or **Join**) and then **Join** the organization
   *(labels may differ)*.
4. Open your profile picture → **Your organizations** and confirm the exact
   organization is listed for this account.

**If you don't get an invitation:** stop and ask the admin to issue it to
the intended account. Don't fall back to a personal repository by accident.

**If the invitation has expired:** ask the admin to send a new one.

---

## 7. Check readiness before opening Replit

Agree on the exact GitHub **Owner** (the organization's name), repository
name and target branch with the admin. Decide who creates the private
repository: the admin confirms either that you can create it in the
organization, or that they will create or assign it and grant you **write**
access. For an assigned repository, open its GitHub page and confirm access
with the intended account. This is a readiness check only: you don't need
to open Replit, create a test repository, or push anything.

## Done? Check:

- [ ] You can sign in to <https://github.com> with the intended account and
      your email is verified.
- [ ] 2FA is on and you can use your authenticator app or passkey.
- [ ] Your recovery codes are saved somewhere safe.
- [ ] You accepted the invitation and see the expected organization under
      your profile picture → **Your organizations**.
- [ ] You agreed on the exact owner, repository name, branch and who creates
      the repository. The admin has confirmed creation rights or write access.

No coach yet? Now is a good time to
[set up your ChatGPT coach](README.md#your-chatgpt-coach-optional-recommended)
(optional), before you open Replit.

Next: [Step 2: Connect a Replit app to GitHub](02-connect-replit-to-github.md)
