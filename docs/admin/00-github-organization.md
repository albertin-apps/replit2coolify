# 0. GitHub organization and builder handoff

[Deutsch](../de/admin/00-github-organization.md) · [Admin checklist](README.md)

Start here, before setting up the server or connecting Replit. The recommended
setup is a dedicated **GitHub Free organization** that owns the builder's private
app repositories. The builder still signs in with their own personal GitHub account.
Keeping the app repositories together lets you help without sharing logins and
avoids approving each new repository for Coolify later.

## Create or reuse an organization

1. As the admin, sign in with **your own** GitHub account. Go to
   **Your profile picture → Your organizations → New organization → Free plan**.
   Pick an available name, for example `family-apps`, or reuse a dedicated Free
   organization you already own. Keep unrelated repositories out of it: in
   [step 3](03-github-app.md), you'll grant Coolify access to **All repositories**
   in this organization.
2. Ask the builder for the username of their personal GitHub account. If they
   don't have one yet, send them [builder step 1](../builder/01-create-github-account.md)
   now. In the organization, go to **People → Invite member** and invite the
   builder by username or email as a **Member**, not an **Owner**.
3. Ask the builder to accept while signed in to that account. In **People**,
   verify that the builder is an active **Member**, not just a pending invite.

## Decide who creates the private repositories

- **Builder creates them:** In **Organization settings → Member privileges**,
  check whether members can create **private** repositories. Confirm with the
  builder, signed in as themselves, that the organization is available as
  **Owner** when creating a private repo on GitHub.
- **Admin creates them:** If organization policy doesn't allow members to create
  private repositories, provision a private repository for each app and give
  the builder **Write** access to that repository, directly or through a team.
  Confirm the builder has accepted any additional invitation and has that
  access. Give them the repository URL so they can connect the existing repo
  rather than trying to create it from Replit. Don't make the builder an
  **Owner** just to let them push code.

## Share the handoff

Tell the builder the exact organization name to look for as **Owner** (for
example `family-apps`), who creates each private repository, and the URL of any
repo you've already created. For example: “Use `family-apps` as the owner. I'll
create the private repos; connect to `https://github.com/family-apps/recipes`
for your first app.”

This step checks GitHub membership and repository permissions only. When the
builder [later authorizes Replit](../builder/02-connect-replit-to-github.md),
confirm that the organization's OAuth policy allows it. If GitHub asks for
approval, an organization owner can review the request under
**Organization settings → Third-party access**. Install and test the Coolify
GitHub App separately in [admin step 3](03-github-app.md).

## Optional: use a personal account as the repository owner

If you don't want a shared organization, agree explicitly that the builder's
personal account will own the private repositories. Confirm the exact GitHub
username and tell the builder to choose it as **Owner**. See the personal-account
options in [step 3](03-github-app.md) for the trade-offs and approval steps, or
read the [workflow alternatives](../alternatives.md).

Next: [Server and Coolify install](01-server-and-coolify.md)
