if command -v bat >/dev/null; then
	alias cat='bat --paging=never'
	alias less='bat'
fi

command -v gls >/dev/null && alias ls='gls -la --color=auto --group-directories-first'
command -v grep >/dev/null && alias grep='grep --color=auto'
command -v fgrep >/dev/null && alias fgrep='fgrep --color=auto'
command -v egrep >/dev/null && alias egrep='egrep --color=auto'
alias history='fc -l -t "%d/%m/%y %T" 1'

if command -v git >/dev/null; then
	alias gco='git checkout'
	alias gf='git diff'
	alias gcm='git commit'
	alias gp='git push origin HEAD'
	alias gs='git status'
	alias gpom='git pull origin'
fi

command -v gbase64 >/dev/null && alias base64='gbase64'
command -v gsed >/dev/null && alias sed='gsed'

if command -v python3 >/dev/null; then
	alias python='python3'
	if command -v pip3 >/dev/null; then
		alias pip='pip3'
	fi
fi
