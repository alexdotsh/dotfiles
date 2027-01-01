# Paths
path+=(
	"${GOPATH}/bin"
	"${HOMEBREW_PREFIX:-/opt/homebrew}/share/google-cloud-sdk/bin"
)

# AI
export AI_HOME="${HOME}/.ai"
export CODEX_HOME="${AI_HOME}/agents/codex"

if [[ ! -d "$CODEX_HOME" || ! -d "$AI_HOME/config" || ! -d "$AI_HOME/models" ]]; then
	mkdir -p "$CODEX_HOME" "$AI_HOME"/{config,models}
fi

# Aliases
command -v helm >/dev/null && alias hm='helm'

if command -v kubectl >/dev/null; then
	if command -v kubecolor >/dev/null; then
		alias k='kubecolor'
		alias kubectl='kubecolor'
	fi
	alias kg='kubectl get'
	alias kd='kubectl describe'
	if command -v kubectx >/dev/null; then
		alias kx='kubectx'
	fi
	if command -v kubens >/dev/null; then
		alias ks='kubens'
	fi
fi

if command -v terraform >/dev/null; then
	alias tf='terraform'
	alias tfp='tf plan'
	alias tfa='tf apply'
fi

# Containers
export COLIMA_HOME="${XDG_CONFIG_HOME}/colima"
export DOCKER_CONFIG="${XDG_CONFIG_HOME}/docker"

# Kubernetes
export KUBECONFIG="${XDG_CONFIG_HOME}/kube/config"
export KUBECACHEDIR="${XDG_CACHE_HOME}/kube"
