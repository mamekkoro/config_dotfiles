# config_dotfiles

Personal shell and editor settings arranged around the
[XDG Base Directory Specification](https://specifications.freedesktop.org/basedir-spec/latest/).

## Layout

- `config/` mirrors `$XDG_CONFIG_HOME` (normally `~/.config`).
- `home/` contains the few bootstrap files that applications still look for
  directly in `$HOME`.
- Runtime data is kept out of Git. Zsh history lives in `$XDG_STATE_HOME`, and
  its completion dump lives in `$XDG_CACHE_HOME`.

Zsh needs `~/.zshenv` to set `ZDOTDIR` before it can find
`$XDG_CONFIG_HOME/zsh/.zprofile` and `.zshrc`. Bash and Vim do not natively use
the XDG config directory, so their small files in `home/` source the real
configuration. Neovim uses its native Lua configuration at
`$XDG_CONFIG_HOME/nvim/init.lua`.

## Install

Preview every destination first:

```sh
./deploy.sh --dry-run --yes
```

Then install interactively:

```sh
./deploy.sh
```

Or install all entries without prompts:

```sh
./deploy.sh --yes
```

The installer creates symbolic links, so repository edits take effect without
redeploying. An existing file or link is moved to
`<original>.bak.<timestamp>` before replacement. Running the installer again is
safe; links that already point to the correct source are left untouched.

After their XDG replacements have been installed, legacy `~/.zprofile`,
`~/.zshrc`, `~/.inputrc`, and `~/.tmux.conf` files are moved without
modification to `<original>.bak.<timestamp>`. A legacy file is kept if its
replacement was skipped or could not be installed. Bash still requires
`~/.bashrc`, so that path becomes a small managed bootstrap link instead.

After installation, start a new login shell. Existing `~/.zsh_history` and
other runtime files are intentionally left untouched.
