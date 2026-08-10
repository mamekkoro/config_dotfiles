# Login-shell environment.
# which contains very few settings.
# Copyright(C) mamekkoro 2024 all rights reserved

config_dotfiles_path_prepend() {
  case ":${PATH:-}:" in
    *":$1:"*) ;;
    *) PATH="$1${PATH:+:$PATH}" ;;
  esac
}

# Preserve paths supplied by the OS, package managers, and parent process.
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
export LANGUAGE="ja_JP:ja"
