# Bash always looks in $HOME for this interactive-shell file.
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export INPUTRC="$XDG_CONFIG_HOME/readline/inputrc"

if [ -f "$XDG_CONFIG_HOME/bash/bashrc" ]; then
  . "$XDG_CONFIG_HOME/bash/bashrc"
fi
export PATH="$HOME/.cargo/bin:$PATH"
. "$HOME/.cargo/env"
export PATH="$HOME/.cargo/bin:$PATH"
