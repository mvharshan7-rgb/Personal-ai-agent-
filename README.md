# Personal AI Agent — Hermes on GitHub Codespaces

A Telegram-first personal AI assistant powered by [Hermes Agent](https://github.com/NousResearch/hermes-agent). This repository contains a Codespaces-ready setup; it does **not** contain model credentials or Telegram bot tokens.

## What this setup provides

- Hermes CLI and messaging gateway.
- Telegram as the only chat interface.
- Persistent Hermes configuration and conversation data inside the Codespace home directory while that Codespace is retained.
- A Codespaces development container that installs Hermes automatically.
- No secrets committed to Git.

## Requirements and cost notes

- A GitHub account with available Codespaces quota.
- A Telegram account and a bot created with [@BotFather](https://t.me/BotFather).
- A model provider account with a genuinely free tier, if available. Free model limits and availability can change; Hermes itself does not include unlimited free inference.
- Codespaces is **not an always-on free server**. When the Codespace stops, the Telegram bot goes offline. Start the Codespace and gateway again to resume.

## Start in GitHub Codespaces

1. Open this repository on GitHub.
2. Select **Code → Codespaces → Create codespace on main**.
3. Wait for the environment to finish creating. The post-create script installs Hermes.
4. Open the terminal and check:

   ```bash
   hermes --version
   ```

If the command is not found, open a new terminal and run:

```bash
source ~/.bashrc
hermes --version
```

## Configure the model

Run:

```bash
hermes model
```

Choose a provider/model whose free access is available to your account. Check the provider's current quota and terms before selecting it. Do not enter paid API credentials if you want to keep this project at ₹0.

## Connect Telegram (only)

1. Create a bot with [@BotFather](https://t.me/BotFather) using `/newbot`.
2. Copy the bot token. **Never paste it into this repository, a source file, an issue, or a public chat.**
3. In the Codespaces terminal, run:

   ```bash
   hermes gateway setup
   ```

4. In the interactive wizard, configure **Telegram only** and enter the token directly into the terminal prompt.
5. Start the gateway in the foreground:

   ```bash
   hermes gateway
   ```

6. Open your bot in Telegram and send `/start`.

Hermes' default messaging security requires users to be paired or allowlisted. Keep that protection enabled and pair only your own Telegram account. Do not make a terminal-enabled agent public.

## Everyday use

- Start the Codespace.
- In its terminal run `hermes gateway`.
- Chat with your bot in Telegram.
- To stop the gateway, press `Ctrl+C`.
- Useful Telegram commands: `/help`, `/status`, `/new`, `/model`, `/skills`.

## Troubleshooting

```bash
hermes doctor
hermes gateway status
```

If Telegram does not respond, confirm the Codespace is running, the gateway is active, the bot token was entered correctly, and your Telegram account has been paired/allowed.

## Security

- Never commit `.env`, Telegram tokens, API keys, OAuth credentials, or Hermes' private configuration.
- Keep the bot private and use Telegram pairing/allowlisting.
- Review tool permissions before enabling actions that modify files, repositories, or external services.
- Ask for confirmation before destructive or externally visible actions.

## Upstream documentation

- [Hermes Agent](https://github.com/NousResearch/hermes-agent)
- [Installation](https://hermesagent.com/docs/getting-started/installation)
- [Messaging gateway](https://hermesagent.com/docs/user-guide/messaging)
- [Security](https://hermesagent.com/docs/user-guide/security)
