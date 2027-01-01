# Choosing an AI provider for your app

[Deutsch](../de/builder/ai-providers.md) · [← Back to the overview](README.md)

**Read this if your app has AI features**, such as a chat box, summaries,
image generation or transcription. **When:** during
[step 3](03-make-app-coolify-ready.md), before you deploy in
[step 4](04-deploy-on-coolify.md). Apps without AI features can skip this page.

> **Checked against official docs:** 2027-01-01. Providers change their
> consoles often, and the menu labels here weren't checked on screen. Labels
> marked **⚠️ Verify** may differ; follow the closest match or the provider's
> own guide linked below.

---

## Why Replit's built-in AI doesn't come along

When you ask the Replit Agent for AI features on a paid Replit plan, it
usually sets them up with **Replit AI Integrations**. You'll have seen
**"OpenAI (Replit managed)"**, **"Anthropic (Replit managed)"** or similar in
the Agent's reply. Replit then holds the provider's key for you and bills the
usage to your Replit credits
([Replit AI Integrations](https://docs.replit.com/features/integrations/replit-ai-integrations)).

That access belongs to Replit, not to your app. Once your app runs on Coolify,
it needs **its own API key** from an AI provider, stored in Coolify's
environment variables. Replit's docs also support this "bring your own key"
setup through Replit **Secrets**, so the same key can keep the app working on
Replit too.

<details>
<summary>How Replit connects the app, and why it won't work on Coolify</summary>

Replit's documentation says Replit manages the credentials and bills your
Replit account, but doesn't document how the app receives them. Apps built
this way have been reported to read variables such as
`AI_INTEGRATIONS_OPENAI_API_KEY` and `AI_INTEGRATIONS_OPENAI_BASE_URL`
(similar names for Anthropic and others), where the base URL points at a
Replit-provided endpoint instead of the provider's own address
**⚠️ Verify** in your project.

Replit doesn't say that these values work outside Replit. Assume they don't:
they are Replit's credentials, tied to your Replit account and billing. **Don't
copy them into Coolify.** Replace them with your own key as described below.

</details>

---

## Quick steps

1. **Check whether your app uses Replit's AI.** In the project's Agent chat, ask:

   > Does this app use Replit AI Integrations or any Replit-managed AI
   > credentials? List the AI providers, models and environment variable
   > **names** it uses. Don't show any values.

2. **Pick a provider** with the [table below](#pick-a-provider). If unsure,
   pick the company whose AI you already know and keep the model the app uses
   today.
3. **Create an API key** for this app in that provider's console, add credit
   and set a spending limit ([how](#create-an-api-key)).
4. **Store the key in Replit Secrets**, never in the chat or the code. Use the
   name from the next step, usually `AI_API_KEY`.
5. **Ask the Agent to switch** (it uses the
   [coolify-ready skill](../../replit-skill/coolify-ready/SKILL.md)):

   > This app will run on Coolify. Replace Replit AI Integrations with my own
   > [OpenAI / Anthropic / xAI / OpenRouter / Vercel AI Gateway] API key. Read
   > `AI_PROVIDER`, `AI_API_KEY`, `AI_MODEL` and, if needed, `AI_BASE_URL`
   > from environment variables. My key is already in Replit Secrets as
   > `AI_API_KEY`. List the names in `.env.example` and `DEPLOY_NOTES.md`.

6. **Click Run** in Replit and try the AI feature once. It now uses your own
   key, so the usage appears at your provider, not on Replit's usage page.
7. **In step 4**, add the same variable names in Coolify's
   [Environment Variables](04-deploy-on-coolify.md#5-add-the-environment-variables-secrets),
   then [test after deploying](#test-after-deploying).

> **💬 Ask your ChatGPT coach** *(optional)*:
>
> *"My app uses AI. The Agent said it uses [provider] (Replit managed). I have
> a [ChatGPT / Claude / Grok] subscription, or: I already have an API account
> with [provider]. Help me choose a provider and walk me through creating a
> key. I'll enter the key myself."*
>
> Never paste an API key into ChatGPT or any other chat.

---

## Pick a provider

| You are… | Use | What to know |
|---|---|---|
| **New to APIs, with a ChatGPT, Claude or Grok subscription** | The **API** of the same company: [OpenAI API platform](https://platform.openai.com), [Claude Console](https://platform.claude.com), [xAI Console](https://console.x.ai) | Your chat subscription **doesn't pay for your app's API usage**. The API has a separate account, separate billing and pay-per-use prices ([OpenAI](https://help.openai.com/en/articles/9039756-managing-billing-for-chatgpt-and-the-api-platform), [Anthropic](https://support.claude.com/en/articles/9876003-why-is-claude-api-usage-billed-separately-from-my-paid-claude-plan)). xAI's quickstart also asks you to load the Console account with credits ([xAI](https://docs.grok.com/developers/quickstart)). Create an API key there and add credit. |
| **Already using an API account** with OpenAI, Anthropic or xAI | Your existing account | Create **one key per app**, ideally in its own project or workspace, and set a spending limit for it. Keep your other apps' keys separate. |
| **Want to try or switch models easily, or use several providers** | [OpenRouter](https://openrouter.ai/docs/quickstart) or [Vercel AI Gateway](https://vercel.com/docs/ai-gateway) | One key reaches many models from different companies; switching model is usually just changing `AI_MODEL`. Trade-offs: another company sits between your app and the model, with its own account, fees and data policies (see below). |
| **Not sure** | The company whose AI the app uses today | The Agent then changes the least code. Ask the admin if someone else pays. |

<details>
<summary>More on the flexible options: OpenRouter and Vercel AI Gateway</summary>

Both are **gateways**: your app sends requests to them, and they forward them
to the model's provider.

- **OpenRouter** uses prepaid credits. It says it passes through provider
  prices without markup on inference, but charges a fee when you buy credits
  ([OpenRouter FAQ](https://openrouter.ai/docs/faq)). It doesn't log prompts
  and answers by default, but the providers it routes to have their own data
  policies ([logging](https://openrouter.ai/docs/guides/privacy/logging),
  [provider logging](https://openrouter.ai/docs/guides/privacy/provider-logging)).
  Keys can have spending limits
  ([limits](https://openrouter.ai/docs/api_reference/limits)).
- **Vercel AI Gateway** needs a Vercel account for the key and billing, but
  your app doesn't need to run on Vercel. Vercel says it adds no markup to
  provider token prices ([AI Gateway](https://vercel.com/docs/ai-gateway),
  [pricing](https://vercel.com/docs/ai-gateway/pricing)). Keys can have
  budgets ([budgets](https://vercel.com/docs/ai-gateway/observability-and-spend/budgets)).

Check each service's current pricing and data terms before sending real user
data. If your app handles sensitive data, agree the choice with the admin.

</details>

---

## The settings your app will use

The coolify-ready skill asks the Agent to read these **environment variables**.
The Agent may use provider-specific names instead, such as `OPENAI_API_KEY`;
`DEPLOY_NOTES.md` lists the exact names.

| Name | What to put in it | Secret? |
|---|---|---|
| `AI_PROVIDER` | `openai`, `anthropic`, `xai`, `openrouter` or `vercel` | No |
| `AI_API_KEY` | The key you created for this app | **Yes** |
| `AI_MODEL` | The model name from the provider's model list | No |
| `AI_BASE_URL` | Only when the Agent's notes ask for it (see below) | No |

<details>
<summary>Base addresses for OpenAI-compatible services</summary>

OpenAI, xAI, OpenRouter and Vercel AI Gateway accept OpenAI-style requests,
so one client in the app can reach any of them by changing the base address.
Anthropic uses its own SDK, or a gateway.

| Provider | `AI_BASE_URL` |
|---|---|
| OpenAI | Leave empty (the SDK's default) |
| Anthropic | Leave empty when using Anthropic's SDK |
| xAI | `https://api.grok.com/v1` as shown in [xAI's quickstart](https://docs.grok.com/developers/quickstart) **⚠️ Verify**: older guides use `https://api.x.ai/v1` |
| OpenRouter | `https://openrouter.ai/api/v1` ([quickstart](https://openrouter.ai/docs/quickstart)) |
| Vercel AI Gateway | `https://ai-gateway.vercel.sh/v1` ([OpenAI-compatible API](https://vercel.com/docs/ai-gateway/sdks-and-apis/openai-chat-completions)) |

Model names differ per service; for example gateways usually prefix the
company, as in `openai/…`. Copy the exact name from the service's model list.

</details>

---

## Create an API key

The steps are similar everywhere. Labels differ between providers and change
often (**⚠️ Verify** them on screen).

1. Sign in to the provider's **developer console** (not the chat app) with
   2FA turned on.
2. Add a payment method or prepaid credit in its **Billing** area.
3. If offered, create a **project** or **workspace** named after the app, for
   example `recipe-finder`.
4. Set a **spending limit** or budget (see the table).
5. Create an **API key** named after the app. Copy it once; most consoles only
   show it when it's created.
6. Paste it straight into Replit **Secrets** as `AI_API_KEY`. In step 4, paste
   it into Coolify's **Environment Variables**. Nowhere else.

| Provider | Create a key | Spending limits |
|---|---|---|
| OpenAI | [API keys](https://platform.openai.com/api-keys), [quickstart](https://developers.openai.com/api/docs/quickstart) | Monthly limits per organization, project or key ([spend limits](https://developers.openai.com/api/docs/guides/spend-limits)) |
| Anthropic | [Claude Console](https://platform.claude.com), [get started](https://platform.claude.com/docs/en/get-started) | **Spend limits** in the Console, also per workspace ([rate limits](https://platform.claude.com/docs/en/api/rate-limits)) |
| xAI | [xAI Console](https://console.x.ai), [quickstart](https://docs.grok.com/developers/quickstart) | Prepaid credits; **⚠️ Verify** other limits in the Console |
| OpenRouter | [quickstart](https://openrouter.ai/docs/quickstart) | Prepaid credits and per-key limits ([limits](https://openrouter.ai/docs/api_reference/limits)) |
| Vercel AI Gateway | [getting started](https://vercel.com/docs/ai-gateway/getting-started) | Per-key budgets ([budgets](https://vercel.com/docs/ai-gateway/observability-and-spend/budgets)) |

---

## Keep keys safe and costs under control

- **Only two places:** Replit **Secrets** and Coolify **Environment
  Variables**. Never put a key in code, `.env.example`, a commit, a screenshot,
  an email, or any chat, including your ChatGPT coach.
- **One key per app**, so you can see each app's costs and switch one off
  without affecting the others.
- **Set a spending limit** before going live, and check usage in the
  provider's console after the first days.
- **Rotate** if in doubt: create a new key, replace it in Replit Secrets and
  in Coolify, redeploy, test, then delete the old key.
- **Revoke immediately** if a key was exposed (pasted in a chat, pushed to
  GitHub, shown in a screenshot), then create a new one.

<details>
<summary>Why this matters</summary>

Anyone holding your key can use the AI service at your expense until you
delete it. Spending limits cap the damage. Project collaborators on Replit can
see secret values, so only invite people you trust. OpenAI's
[key safety guide](https://help.openai.com/en/articles/5112595-best-practices-for-api-key-safety)
explains the same practices.

</details>

---

## Test after deploying

1. After the Coolify deployment finishes, open the app and use its AI feature
   once.
2. Check that the request appears in the provider's usage page (it can take a
   few minutes).
3. If it fails, open the Coolify **Logs** and look for the error near the end,
   then see [Troubleshooting](troubleshooting.md#ai-features-stopped-working-after-moving).

---

## Done? Check:

- [ ] The app no longer uses Replit-managed AI credentials.
- [ ] Your own key is in Replit Secrets and the AI feature works on **Run**.
- [ ] The key has a spending limit, and it's used by this app only.
- [ ] `DEPLOY_NOTES.md` lists the AI variable names for Coolify.

Back to [step 3](03-make-app-coolify-ready.md) or on to
[step 4](04-deploy-on-coolify.md).

*References: Replit,
"[Replit AI Integrations](https://docs.replit.com/features/integrations/replit-ai-integrations)"
and "[Secrets](https://docs.replit.com/core-concepts/project-editor/app-setup/secrets)";
the provider pages linked above.*
