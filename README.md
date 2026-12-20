# macOS dotfiles

## Install

Run `./install` from the repository root. On a new Mac, run these steps first.

```bash
softwareupdate -i -a
xcode-select --install
```

Once the command line tools are installed, download and run the installer.

```bash
installer="$(mktemp)" &&
  curl -fsSL https://raw.githubusercontent.com/alexdotsh/dotfiles/main/install -o "${installer}" &&
  bash "${installer}" &&
  rm "${installer}"
```

## Optional Brewfile

```
# optional = ENV.fetch('HOMEBREW_OPTIONAL', '0')
# Optional
#  if optional
#    cask 'numi'
#  end

# Brewfile.optional
# Optional
brew 'tmux'
cask '1password'
cask 'gcloud-cli'
brew 'croc'
```

## Uninstall

Run `./uninstall` from the repository root. This deletes the five settings paths
(even regular files) and **removes all Homebrew casks and Homebrew itself**.
