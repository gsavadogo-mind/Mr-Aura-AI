# Security and privacy

## Gemini API key

- The key lives only in the `.env` file. `install.sh` creates it with read access for your user only (`chmod 600`).
- `.env` is listed in `.gitignore`. Never commit it, never paste it in an issue, a screenshot or a chat, and never put it in `config.yaml`.
- Do not keep copies of the key in other files (for example `.env1.txt` or `key.txt`). Delete such copies.
- In your Google account, set a budget alert, and restrict the key to the Gemini API.
- If the key may have leaked, delete it in [Google AI Studio](https://aistudio.google.com/apikey), create a new one and update `.env`.

## What data goes where

| Data | Where it goes |
|---|---|
| Camera images | Analysed on the Pi only, never stored or sent. Only "a person is close" or "nobody" is kept. |
| Customer's voice | Sent to Google (Gemini Live API) during the conversation, to understand and answer. |
| Transcripts of the conversation | Written to `logs/aura.log` only if `conversation.log_transcripts: true`. **Set it to `false` in production.** |
| Tickets | Number, service, counter, date and time. No personal data. Saved as PNG in `tickets/`. |

The agent is instructed never to ask for or accept a PIN, password, SMS code, full card number or account number. It has no access to any bank system or account.

## Before a real deployment

This is a prototype. Before using it with real customers:
- get the bank's approval for the knowledge base, the advice rules (`aura/prompts.py`) and the ads;
- check the data protection rules that apply: for example Law 09-08 and the CNDP in Morocco, or the GDPR in the European Union. Sending customers' voices to a cloud service, and filming a public area, usually require prior checks and a declaration;
- put up a visible notice that tells customers they are talking to a virtual agent, that a camera detects presence, and that the conversation is processed by an external AI service;
- review Google's terms for the Gemini API, including where data is processed and whether it may be used to improve their models on your plan;
- secure the Pi: change the default password, keep the system updated (`sudo apt update && sudo apt full-upgrade`), and do not expose it directly to the internet.

## Reporting a vulnerability

Please do not open a public issue for a security problem. Use **Security**, **Report a vulnerability** on the GitHub page of this repository. If that is not available, contact the maintainers privately.
