" Vim does not use XDG_CONFIG_HOME by default.
let s:xdg_config_home = empty($XDG_CONFIG_HOME) ? expand('~/.config') : $XDG_CONFIG_HOME
execute 'source' fnameescape(s:xdg_config_home . '/vim/vimrc')
