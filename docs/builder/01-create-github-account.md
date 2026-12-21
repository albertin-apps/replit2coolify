# Step 1: Create your GitHub account

**Time needed:** about 15–20 minutes. **You do this:** once, ever.

[← Back to the overview](README.md)

---

## What GitHub is, and why you need it

GitHub is a website that stores the code of software projects. Think of it as
a **filing cabinet with a perfect memory**: every time you save a version of
your app there, GitHub keeps it, so nothing is ever lost.

In our setup GitHub is the **go-between** for Replit and Coolify:

- Replit **sends** your app's code to GitHub.
- Coolify **collects** the code from GitHub and runs it.

Coolify can't reach into Replit directly, so GitHub is the shared meeting
point. You'll need your own account so that the apps belong to **you**.

GitHub's **Free** plan is all you need. It includes unlimited **private**
repositories (a repository is one app's folder in the filing cabinet).

---

## 1. Sign up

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

## 2. Verify your email address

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

### What 2FA is

Two-factor authentication means logging in needs **two things**: your
password **and** something only you have, usually your phone. Even if someone
learned your password, they still couldn't get in.

### Why it matters here

GitHub requires 2FA for people who publish code, and your apps will be code on
GitHub. GitHub may show a banner asking you to turn it on within a set number
of days. It's easier to do it now, calmly, than when GitHub insists.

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
  (next step), choose **Private**. Private means only you, and people you
  invite, can see the code. Your app's *website* can still be public; private
  only hides the source code. That's safer, because code can accidentally
  include passwords or keys.
- **Add a profile picture and name** (optional). This helps the admin
  recognise you when you're invited to things.

---

## 6. Accept the admin's invitation (only if you get one)

The admin may invite you to a **GitHub organization**. An organization is a
shared team space on GitHub, a bit like a shared folder. If your apps live
there, the admin's Coolify server can already see them, and the admin can help
if something goes wrong.

1. Look for an email from GitHub with a subject like
   *"… invited you to join …"*. You may also see a notice at the top of the
   GitHub website.
2. Click **View invitation** (or **Join**) and then **Join** the organization
   *(labels may differ)*.

**If you don't get an invitation:** that's fine. Your apps will live in your
own account. In step 4 the admin (or you) will give Coolify permission to see
the repositories it needs.

**If the invitation has expired:** ask the admin to send a new one.

---

## Done? Check:

- [ ] You can log in to <https://github.com> with your username and password.
- [ ] Logging in asks for a 6-digit code from your phone (2FA is on).
- [ ] Your recovery codes are saved somewhere safe.
- [ ] (If invited) you can see the admin's organization under your profile
      picture → **Your organizations**.

Next: [Step 2: Connect a Replit app to GitHub](02-connect-replit-to-github.md)
