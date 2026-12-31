# Migration checklist

Selected apps for the Ubuntu → Omarchy move, recorded 2026-12-31.
This is the desired app inventory, not an automatic installation script.
Installation sources on Arch still need verification.

## Required apps

- [ ] Google Chrome — currently Ubuntu package `google-chrome-stable`.
- [ ] Neovim — currently 0.11.6; config and plugin lockfile in `nvim/`.
- [ ] PyCharm — currently Snap `pycharm`.
- [ ] RustRover — currently registered through a desktop launcher.
- [ ] OpenCode — priority AI tool; install CLI/desktop as needed.
- [ ] Sonora — currently Snap `sonora`.
- [ ] Throne — priority networking tool; migrate profiles separately.
- [ ] Switchblade — currently Ubuntu package `switchblade`.
- [ ] Hex — currently desktop launcher `anomaly.hex.desktop`; confirm installer/source.
- [ ] Geary — email.
- [ ] GNOME Calendar — calendars and account connections.
- [ ] Telegram Desktop — currently Snap `telegram-desktop`.
- [ ] Endeavour — tasks; currently Ubuntu package `endeavour`.

## Installed apps not yet selected

These are reminders from the Ubuntu inventory, not required installs:

- AI/development: Codex CLI, SakooCloud CLI, ChatGPT, Cursor / Grok Build,
  Zed, Emacs, JetBrains launcher, Zig, Java, C/C++ build tools.
- Browsers: Firefox, Helium.
- Productivity/media: LibreOffice, VLC.
- Custom apps: Nimbra, Kuana, Septabee, Spotcalc, TMOP.
- Games: Minecraft Launcher, Horizon, Unturned.
- Utilities: Cheese, Mission Center, Resources, GNOME System Monitor,
  GNOME Extension Manager.

OpenCode's current MCP configuration also references Browse, Telegram MCP,
SakooCloud, a local Tezaar service, and Horizon. These need installation or
restoration even if their corresponding desktop apps are not selected.

## Shell and development

- [ ] Zsh — `zshrc` and `zsh/` in this repo.
- [ ] Zoxide
- [ ] ripgrep
- [ ] btop
- [ ] bottom
- [ ] JetBrains Mono font
- [ ] Rust via rustup: rustc, Cargo, rustfmt, Clippy, rust-analyzer as needed.
- [ ] PostgreSQL — export databases and roles separately before migration.
- [ ] Redis — check persistence and preserve needed data separately.

Observed Rust installation:

- Default toolchain: `stable-x86_64-unknown-linux-gnu`.
- Additional toolchains: `nightly-x86_64-unknown-linux-gnu`,
  `nightly-2026-08-15-x86_64-unknown-linux-gnu`.
- Stable targets: `x86_64-unknown-linux-gnu`, `wasm32-wasip1`, `wasm32-wasip2`.
- Cargo-installed tools: `amp` 0.7.1 (built from `/tmp/amp-src`;
  recover its source before moving) and `rig` 0.47.2.

## Dependencies referenced by these configs

Install the tools needed for the languages/features you use:

- Git and a C compiler for Neovim plugin setup and Treesitter parsers.
- `wl-clipboard` for the Wayland clipboard.
- `fd`, `fzf`, `bat`, `eza`, `lazygit` for configured shell/editor features.
- Optional shell aliases: `duf`, `dust`, `procs`, `yq`.
- Language servers: `clangd`, `rust-analyzer`, `pylyzer`, `ruff`,
  `lua-language-server`, `serve-d`, `marksman`, `ols`, `c3lsp`.
- Local Axo language server: `~/bench/axo/target/release/axo-lsp`;
  restore its source and rebuild it.
- Formatters: `stylua`, `rustfmt`, `ruff`, `prettier`, `odinfmt`, `c3fmt`.
- Node/NVM and Bun are referenced by the current shell config.

The copied shell config also references `~/.config/laravel-cli/env.sh`
unconditionally. Restore that file or make the source conditional before
using this config on a fresh machine. Bun completion currently uses an
absolute `/home/alee` path; adjust it if the new username differs.

## Package manifests

There is no universal package list spanning Ubuntu, Arch, Snap, and custom
installers. This checklist records intent across those systems.
Once the Arch setup works, save its explicitly installed packages:

```sh
pacman -Qqen > packages-arch.txt
pacman -Qqem > packages-foreign.txt
```

The first list contains explicitly installed repository packages; the second
contains explicitly installed foreign packages (including AUR/manual packages).
Review the lists before restoring; foreign packages need their own installation
sources. Neither list includes app settings, databases, or manually copied tools.
