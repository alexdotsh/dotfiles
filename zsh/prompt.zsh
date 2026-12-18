if command -v gdircolors >/dev/null && [[ -r "${dotfiles_zsh_dir}/dircolors.256dark" ]]; then
	eval "$(gdircolors "${dotfiles_zsh_dir}/dircolors.256dark")"
fi

# Pure prompt
autoload -U promptinit
promptinit

zstyle :prompt:pure:path color cyan

prompt pure
