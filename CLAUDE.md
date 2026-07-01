# Instructions for Claude — set up this terminal on a new machine

Goal: make Ghostty on this (new) macOS machine look **exactly** like the source
machine — same Ghostty appearance and same Powerlevel10k prompt.

Run these steps in order. Prefer `./setup.sh` (it does all of this idempotently);
the steps below are the manual equivalent if the script fails or the user wants to
go step by step.

## Steps

1. **Verify prerequisites.**
   - Confirm shell is zsh: `echo $SHELL` (expect `/bin/zsh` or similar). If not,
     `chsh -s /bin/zsh`.
   - Confirm Ghostty is installed: `ls /Applications/Ghostty.app` or
     `command -v ghostty`. If missing, install with `brew install --cask ghostty`
     (or point the user to https://ghostty.org/download).

2. **Install oh-my-zsh** if `~/.oh-my-zsh` is absent:
   ```sh
   sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
   ```
   The `--unattended` flag prevents it from overwriting `.zshrc` or switching the
   shell interactively.

3. **Install Powerlevel10k** if the theme dir is absent:
   ```sh
   git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
     "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
   ```

4. **Deploy the dotfiles** from `dotfiles/` in this repo to `$HOME`. Back up any
   existing file first (`cp <target> <target>.bak-<date>`). Files:
   - `dotfiles/.config/ghostty/config`  → `~/.config/ghostty/config`
   - `dotfiles/.zshrc`                   → `~/.zshrc`
   - `dotfiles/.p10k.ghostty.zsh`        → `~/.p10k.ghostty.zsh`

   Create `~/.config/ghostty/` if needed.

5. **Reload.** Tell the user to run `exec zsh` and restart Ghostty. Do not try to
   restart the user's interactive shell yourself.

## Verification

- `~/.p10k.ghostty.zsh`, `~/.zshrc`, `~/.config/ghostty/config` all exist.
- `~/.oh-my-zsh/custom/themes/powerlevel10k/powerlevel10k.zsh-theme` exists.
- In a fresh Ghostty window the prompt shows the p10k style with icons and the
  GitHub Dark theme colors.

## Things NOT to do

- Do **not** commit or copy any secrets — there are none in these files; keep it
  that way.
- Do **not** blindly overwrite an existing `~/.zshrc` without backing it up.
- The `.zshrc` sources `~/.local/bin/env` and adds `~/.console-ninja/.bin` to PATH.
  If those don't exist on the new machine, that's fine — either install the tool
  that provides them (`uv`/`rustup` for `env`; Console Ninja for the other) or
  comment those lines out. They are not required for the terminal look.
