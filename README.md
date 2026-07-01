# ghostty-config

My terminal setup: **Ghostty** + **zsh** + **oh-my-zsh** + **Powerlevel10k**.

This repo reproduces the *exact* look of my terminal on a new machine (macOS).

## What's in here

```
dotfiles/
├── .config/ghostty/config   # Ghostty appearance (theme, font size, splits)
├── .zshrc                    # zsh + oh-my-zsh + p10k loader
└── .p10k.ghostty.zsh         # Powerlevel10k prompt styling (note: non-standard filename)
setup.sh                      # One-shot installer for the above
```

> **Why it looks the way it does:** Ghostty draws the window (colors/font via
> `.config/ghostty/config`), while the fancy prompt comes from **Powerlevel10k**,
> loaded by `.zshrc` from `~/.p10k.ghostty.zsh`. Both pieces are needed.

## Quick start

```sh
git clone https://github.com/franciscovilchezv/ghostty-config.git
cd ghostty-config
./setup.sh
```

Then **restart Ghostty** (or reload config in it). Your prompt and terminal
should match the old machine.

## Manual steps (what setup.sh does)

1. **Install Ghostty** — https://ghostty.org/download (or `brew install --cask ghostty`).
2. **Install oh-my-zsh** (if missing):
   ```sh
   sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
   ```
3. **Install Powerlevel10k** into oh-my-zsh custom themes:
   ```sh
   git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
     "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
   ```
4. **Copy the dotfiles** into `$HOME` (backing up any existing ones):
   - `dotfiles/.config/ghostty/config` → `~/.config/ghostty/config`
   - `dotfiles/.zshrc` → `~/.zshrc`
   - `dotfiles/.p10k.ghostty.zsh` → `~/.p10k.ghostty.zsh`
5. **Restart your shell**: `exec zsh` (and restart Ghostty).

## Fonts / icons

The p10k config uses `nerdfont-v3` icons. **Ghostty ships built-in Nerd Font
symbol glyphs**, so the icons render correctly in Ghostty with **no font install
needed**. (If you ever use this same zsh in a different terminal, install a
"MesloLGS NF" / Nerd Font there.)

## Notes / caveats

- The Ghostty theme `GitHub Dark Default` is a **built-in** theme — nothing to install.
- `.zshrc` has **Warp-specific** branches (`IN_WARP`) so the same file also works
  under Warp; harmless under Ghostty.
- `.zshrc` references two machine-local paths that may not exist on a fresh box:
  - `~/.console-ninja/.bin` (line ~121) — only present if the Console Ninja VS Code
    extension is installed; harmless if missing.
  - `~/.local/bin/env` (line ~123) — created by tools like `uv`/`rustup`. If zsh
    complains it can't source it, install the relevant tool or comment that line.
- oh-my-zsh plugins used: `git pass kubectl aws gh`. These are bundled with
  oh-my-zsh; the underlying CLIs (`kubectl`, `aws`, `gh`, `pass`) are optional and
  only affect completions.
