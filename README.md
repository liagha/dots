# dots

Personal configs and [app migration checklist](APPS.md).

## Saved configs

- `nvim/` → `~/.config/nvim` (including `lazy-lock.json` for plugin versions).
- `zsh/` → `~/.config/zsh`.
- `zshrc` → `~/.zshrc`.
- `opencode/` → selected files under `~/.config/opencode`; see
  [OpenCode restore notes](opencode/README.md).
- Existing Sway, i3status-rust, and Fuzzel configs are also included.

Neovim and Zsh were copied from the live Ubuntu configs on 2026-12-31.
Shell history and generated completion caches are excluded.

## Restore

Install the required apps, then review `APPS.md` for dependencies and
machine-specific paths before running:

```sh
bash install.sh
```

The installer copies configs for apps it finds, backs up replaced files under
`~/.config/dots-backup-*`, and keeps the three newest backup directories.
It can replace Omarchy's Neovim configuration, so choose this personal setup
deliberately. The Sway configs are not a Hyprland configuration.

The installer copies files rather than linking them: edits under `~/.config`
must be copied back here before committing. Neovim uses lazy.nvim; use
`:Lazy restore` to restore the saved plugin versions.

App accounts, credentials, database contents, and personal files require
separate migration.
