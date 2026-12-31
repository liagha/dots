# OpenCode

Saved global configuration, CLI preferences, and working instructions.
Provider API keys are replaced with documented `{file:...}` references:

| Provider | Private file on the destination |
| --- | --- |
| Hormouz | `~/.config/opencode/secrets/hormouz` |
| HormouzCode | `~/.config/opencode/secrets/hormouz-code` |
| FreeAI | `~/.config/opencode/secrets/freeai` |

Store each key in Bitwarden. A local export of the original values is in
`~/dots/.private/opencode-secrets/`, with one file per provider. This directory
is Git-ignored and will not be present in a fresh clone.

Before installing these configs on the destination, restore the three files
from Bitwarden. Each file should contain only its key, without quotes:

```sh
mkdir -p ~/.config/opencode/secrets
chmod 700 ~/.config/opencode/secrets
# Save each key from Bitwarden into its corresponding file, then:
chmod 600 ~/.config/opencode/secrets/*
```

The config references the standard `~/.config` location. Adjust the references
if using a different XDG config directory.

`bash install.sh` installs only `opencode.json`, `cli.json`, and `AGENTS.md`,
preserving other files in the destination OpenCode directory. Review any
existing `opencode.jsonc` first: it may also contain settings that affect the
result. The live Ubuntu OpenCode configuration has not been changed.

## Other migration requirements

- Sign back into providers using OpenCode on the destination. Saved login
  credentials, OAuth tokens, sessions, and service state are not in this repo.
- `service.json` contains machine-specific service credentials and is excluded.
- The MCP commands currently reference `/home/alee`. Adjust them if the
  destination home differs.
- Restore Browse (`~/.local/bin/browse`), Telegram MCP and its Python environment
  (`~/.local/share/telegram-mcp`), and the Horizon launcher in Downloads.
- Install Node/npm for the SakooCloud MCP command; restore its login separately.
- Restore/start the local Tezaar server expected at `127.0.0.1:8000`.
- Authenticate MCP connections as needed; their account data is separate.

After confirming the keys are stored in Bitwarden, remove the private export.
Do not force-add `.private/` or copy live credentials into the tracked config.
