export EDITOR="code --wait"
export VISUAL="${EDITOR}"
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export BAT_THEME="Solarized (dark)"

export GOPATH="${HOME}/go"
export PATH="${PATH}:${GOPATH}/bin:${HOMEBREW_PREFIX}/share/google-cloud-sdk/bin"

export CODEX_HOME="${HOME}/AgentState/codex"
export CLAUDE_CONFIG_DIR="${HOME}/AgentState/claude"

mkdir -p "${CODEX_HOME}" "${CLAUDE_CONFIG_DIR}"
