# XDG
export XDG_CONFIG_HOME="${HOME}/.config"
export XDG_CACHE_HOME="${HOME}/.cache"
export XDG_DATA_HOME="${HOME}/.local/share"
export XDG_STATE_HOME="${HOME}/.local/state"

# Editor
export EDITOR="code --wait"
export VISUAL="${EDITOR}"

# Pager
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export BAT_THEME="Solarized (dark)"
export LESSHISTFILE="${XDG_STATE_HOME}/less/history"

typeset -U PATH path FPATH fpath
export GOPATH="${HOME}/go"

if [[ -r "${dotfiles_zsh_dir}/local.zsh" ]]; then
	source "${dotfiles_zsh_dir}/local.zsh"
fi
