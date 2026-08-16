#!/usr/bin/env bash
set -eu

readonly CONFIG_DOTFILES_REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
readonly CONFIG_DOTFILES_XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
readonly CONFIG_DOTFILES_TIMESTAMP="$(date +%Y%m%d-%H%M%S)"
CONFIG_DOTFILES_ASSUME_YES=false
CONFIG_DOTFILES_DRY_RUN=false

config_dotfiles_usage() {
  cat <<'EOF'
Usage: ./deploy.sh [--yes] [--dry-run]

Create symlinks from $HOME and $XDG_CONFIG_HOME to this repository.
Existing files are preserved with a .bak.TIMESTAMP suffix.

  -y, --yes      deploy all entries without prompting
  -n, --dry-run  print the planned changes without writing
  -h, --help     show this help
EOF
}

while (($#)); do
  case "$1" in
    -y|--yes) CONFIG_DOTFILES_ASSUME_YES=true ;;
    -n|--dry-run) CONFIG_DOTFILES_DRY_RUN=true ;;
    -h|--help) config_dotfiles_usage; exit 0 ;;
    *) echo "Unknown option: $1" >&2; config_dotfiles_usage >&2; exit 2 ;;
  esac
  shift
done

readonly CONFIG_DOTFILES_REQUIRED_LOCALE="ja_JP.UTF-8"
if ! LC_ALL="$CONFIG_DOTFILES_REQUIRED_LOCALE" locale charmap >/dev/null 2>&1; then
  echo "ERROR: required locale is not available: $CONFIG_DOTFILES_REQUIRED_LOCALE" >&2
  echo "Install or generate it before deploying these dotfiles." >&2
  exit 1
fi

config_dotfiles_deploy_link() {
  local config_dotfiles_source_path="$CONFIG_DOTFILES_REPO_DIR/$1"
  local config_dotfiles_destination_path="$2"
  local config_dotfiles_answer

  if [[ ! -f "$config_dotfiles_source_path" ]]; then
    echo "SKIP: source not found: $config_dotfiles_source_path"
    return
  fi

  if [[ -L "$config_dotfiles_destination_path" ]] && \
     [[ "$(readlink "$config_dotfiles_destination_path")" == "$config_dotfiles_source_path" ]]; then
    echo "OK:   $config_dotfiles_destination_path"
    return
  fi

  echo "LINK: $config_dotfiles_destination_path -> $config_dotfiles_source_path"
  if ! $CONFIG_DOTFILES_ASSUME_YES; then
    read -r -p "Create this link? [y/N] " config_dotfiles_answer
    case "$config_dotfiles_answer" in y|Y) ;; *) echo "Skipped."; return ;; esac
  fi

  if $CONFIG_DOTFILES_DRY_RUN; then
    return
  fi

  mkdir -p "$(dirname "$config_dotfiles_destination_path")"
  if [[ -e "$config_dotfiles_destination_path" || -L "$config_dotfiles_destination_path" ]]; then
    mv "$config_dotfiles_destination_path" "${config_dotfiles_destination_path}.bak.${CONFIG_DOTFILES_TIMESTAMP}"
    echo "BACKUP: ${config_dotfiles_destination_path}.bak.${CONFIG_DOTFILES_TIMESTAMP}"
  fi
  ln -s "$config_dotfiles_source_path" "$config_dotfiles_destination_path"
}

config_dotfiles_retire_legacy() {
  local config_dotfiles_legacy_path="$1"
  local config_dotfiles_replacement_path="$2"
  local config_dotfiles_expected_source="$CONFIG_DOTFILES_REPO_DIR/$3"
  local config_dotfiles_answer

  if [[ ! -e "$config_dotfiles_legacy_path" && ! -L "$config_dotfiles_legacy_path" ]]; then
    return
  fi

  if $CONFIG_DOTFILES_DRY_RUN; then
    echo "OLD:  $config_dotfiles_legacy_path -> ${config_dotfiles_legacy_path}.bak.${CONFIG_DOTFILES_TIMESTAMP}"
    return
  fi

  # Do not disable a working legacy file unless its replacement is active.
  if [[ ! -L "$config_dotfiles_replacement_path" ]] || \
     [[ "$(readlink "$config_dotfiles_replacement_path")" != "$config_dotfiles_expected_source" ]]; then
    echo "KEEP: $config_dotfiles_legacy_path (replacement was not installed)"
    return
  fi

  echo "OLD:  $config_dotfiles_legacy_path"
  if ! $CONFIG_DOTFILES_ASSUME_YES; then
    read -r -p "Move this legacy file to a timestamped backup? [y/N] " config_dotfiles_answer
    case "$config_dotfiles_answer" in y|Y) ;; *) echo "Kept."; return ;; esac
  fi

  mv "$config_dotfiles_legacy_path" "${config_dotfiles_legacy_path}.bak.${CONFIG_DOTFILES_TIMESTAMP}"
  echo "BACKUP: ${config_dotfiles_legacy_path}.bak.${CONFIG_DOTFILES_TIMESTAMP}"
}

echo "Repository: $CONFIG_DOTFILES_REPO_DIR"
echo "XDG config: $CONFIG_DOTFILES_XDG_CONFIG_HOME"

config_dotfiles_deploy_link "home/.zshenv"                "$HOME/.zshenv"
config_dotfiles_deploy_link "home/.bash_profile"          "$HOME/.bash_profile"
config_dotfiles_deploy_link "home/.bashrc"                "$HOME/.bashrc"
config_dotfiles_deploy_link "home/.vimrc"                 "$HOME/.vimrc"
config_dotfiles_deploy_link "config/zsh/.zprofile"        "$CONFIG_DOTFILES_XDG_CONFIG_HOME/zsh/.zprofile"
config_dotfiles_deploy_link "config/zsh/.zshrc"           "$CONFIG_DOTFILES_XDG_CONFIG_HOME/zsh/.zshrc"
config_dotfiles_deploy_link "config/bash/bashrc"          "$CONFIG_DOTFILES_XDG_CONFIG_HOME/bash/bashrc"
config_dotfiles_deploy_link "config/vim/vimrc"            "$CONFIG_DOTFILES_XDG_CONFIG_HOME/vim/vimrc"
config_dotfiles_deploy_link "config/nvim/init.lua"        "$CONFIG_DOTFILES_XDG_CONFIG_HOME/nvim/init.lua"
config_dotfiles_deploy_link "config/readline/inputrc"     "$CONFIG_DOTFILES_XDG_CONFIG_HOME/readline/inputrc"
config_dotfiles_deploy_link "config/tmux/tmux.conf"       "$CONFIG_DOTFILES_XDG_CONFIG_HOME/tmux/tmux.conf"
config_dotfiles_deploy_link "config/variety/variety.conf" "$CONFIG_DOTFILES_XDG_CONFIG_HOME/variety/variety.conf"

config_dotfiles_retire_legacy "$HOME/.zprofile"  "$CONFIG_DOTFILES_XDG_CONFIG_HOME/zsh/.zprofile"    "config/zsh/.zprofile"
config_dotfiles_retire_legacy "$HOME/.zshrc"     "$CONFIG_DOTFILES_XDG_CONFIG_HOME/zsh/.zshrc"       "config/zsh/.zshrc"
config_dotfiles_retire_legacy "$HOME/.inputrc"   "$CONFIG_DOTFILES_XDG_CONFIG_HOME/readline/inputrc" "config/readline/inputrc"
config_dotfiles_retire_legacy "$HOME/.tmux.conf" "$CONFIG_DOTFILES_XDG_CONFIG_HOME/tmux/tmux.conf"   "config/tmux/tmux.conf"

echo "Done. Start a new login shell to apply Zsh or Bash changes."
