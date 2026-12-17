# Contributing

Bug reports, fixes and improvements are welcome.

## Reporting a problem

Open an issue with:
- what you did, what you expected and what happened;
- the relevant lines of `logs/aura.log`, with personal data removed (never include your API key);
- your hardware (Raspberry Pi model, screen, camera, microphone, speaker, printer) and OS version.

## Changing the code

1. Create the environment and run the tests. They need no hardware and no API key:

   ```bash
   python -m venv .venv
   .venv/bin/pip install -r requirements.txt     # Windows: .venv\Scripts\pip
   .venv/bin/python -m pytest -q
   ```

2. Keep changes small and focused, and add a test for new behaviour.
3. Follow the existing style. Code comments, log messages and the agent instructions are in French. Keep them in French for consistency.
4. Never commit `.env`, `config.local.yaml`, logs, tickets, photos or videos. `.gitignore` excludes them.
5. Open a pull request that explains what changes and why.

By contributing, you agree that your contribution is published under the [MIT License](LICENSE).
