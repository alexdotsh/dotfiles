# Less colors for man pages
export LESS_TERMCAP_mb=$'\e[01;31m'       # begin blinking
export LESS_TERMCAP_md=$'\e[01;38;5;74m'  # begin bold
export LESS_TERMCAP_me=$'\e[0m'           # end mode
export LESS_TERMCAP_se=$'\e[0m'           # end standout-mode
export LESS_TERMCAP_so=$'\e[38;5;246m'    # begin standout-mode - info box
export LESS_TERMCAP_ue=$'\e[0m'           # end underline
export LESS_TERMCAP_us=$'\e[04;38;5;146m' # begin underline

export EDITOR="vim"
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export BAT_THEME="Solarized (dark)"

export GOPATH="${HOME}/go"
export PATH="${PATH}:${GOPATH}/bin:${HOMEBREW_PREFIX}/share/google-cloud-sdk/bin"

export CODEX_HOME="${HOME}/AgentState/codex"
export CLAUDE_CONFIG_DIR="${HOME}/AgentState/claude"

mkdir -p "${CODEX_HOME}" "${CLAUDE_CONFIG_DIR}"
