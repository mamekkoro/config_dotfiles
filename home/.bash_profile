# ~/.bash_profile: executed by bash for login shells.

umask 022

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
export INPUTRC="$XDG_CONFIG_HOME/readline/inputrc"

if [ -f "$HOME/.bashrc" ]; then
  . "$HOME/.bashrc"
fi

config_dotfiles_path_prepend() {
  case ":${PATH:-}:" in
    *":$1:"*) ;;
    *) PATH="$1${PATH:+:$PATH}" ;;
  esac
}

: "${PATH:=/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin}"
case "${OSTYPE:-}" in
  darwin*)
    config_dotfiles_path_prepend "/opt/homebrew/sbin"
    config_dotfiles_path_prepend "/opt/homebrew/bin"
    ;;
esac
config_dotfiles_path_prepend "$HOME/.local/bin"
config_dotfiles_path_prepend "$HOME/bin"
export PATH
unset -f config_dotfiles_path_prepend
export LANG=ja_JP.UTF-8
. "$HOME/.cargo/env"
