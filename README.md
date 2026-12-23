# terminal config

Ghostty (GitHub Dark Colorblind) + Starship prompt + zsh suggestions and highlighting, for macOS.

## Before using a work laptop
Check that your company allows Ghostty, Homebrew and pulling personal repos. Use what IT provides if not.

## Install
1. Install [Homebrew](https://brew.sh) and follow its "Next steps" so `brew` is on your PATH.
2. Clone and run (keep the folder, the configs are symlinked to it):

       git clone <repo-url> ~/terminal-config
       cd ~/terminal-config
       brew bundle
       ./install.sh

3. Quit and reopen Ghostty.

## Files
| File | Goes to | What it does |
|---|---|---|
| `ghostty/config` | `~/.config/ghostty/config` | color theme |
| `starship/starship.toml` | `~/.config/starship.toml` | prompt: directory, git, venv, Java, duration, time |
| `zsh/zshrc` | sourced from `~/.zshrc` | history, completion, fzf, pyenv, JAVA_HOME, suggestions |
| `Brewfile` | `brew bundle` | tools and font |
| `install.sh` | | links the files, backing up existing ones |

## Java (optional)
The prompt and `JAVA_HOME` are ready; a JDK is not included. If your employer does not supply one:

    brew install --cask corretto@21
    brew install maven    # or gradle

## Keys
- Right arrow: accept the grey suggestion
- Tab: completion
- Ctrl-R: search history
- Ctrl-T: find a file

## Keep private
Never commit tokens, internal hostnames or work aliases. Put machine-specific settings in `~/.zshrc`, outside this repo. Set your work git email on the work machine.

## Undo
Remove the `source` line from `~/.zshrc`, delete the two symlinks and rename the `.backup-*` files back.
