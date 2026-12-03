# Bash always looks in $HOME for this interactive-shell file.
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export INPUTRC="$XDG_CONFIG_HOME/readline/inputrc"

# Login Bash also reaches this file through .bash_profile.
if [ -f "$HOME/.cargo/env" ] && [ -r "$HOME/.cargo/env" ]; then
  . "$HOME/.cargo/env"
fi

if [ -f "$XDG_CONFIG_HOME/bash/bashrc" ]; then
  . "$XDG_CONFIG_HOME/bash/bashrc"
fi
