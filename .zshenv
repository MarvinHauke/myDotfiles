# Read by every zsh, also by scripts and by apps that start a shell. Keep it small and silent.

# UTF-8 even when started without a locale (Hammerspoon, tmux started by `edit`); otherwise zsh
# measures prompt glyphs in bytes and the cursor lands in the wrong column
export LANG="${LANG:-en_US.UTF-8}"

# Rust tools (rustup); skipped on machines without it
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

# Completions installed by Homebrew packages (added by argcomplete)
fpath=(/opt/homebrew/share/zsh/site-functions "${fpath[@]}")
