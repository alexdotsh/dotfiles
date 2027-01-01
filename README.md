# macOS dotfiles

## Install

Run `./scripts/install` from the repository root. On a new Mac, run these steps first.

```bash
softwareupdate -i -a
xcode-select --install
```

Once the command line tools are installed, download and run the installer.

```bash
installer="$(mktemp)" &&
  curl -fsSL https://raw.githubusercontent.com/alexdotsh/dotfiles/main/scripts/install -o "${installer}" &&
  bash "${installer}" &&
  rm "${installer}"
```

## Additional Brewfiles

After installing `brew/Brewfile`, the script installs each `brew/Brewfile.*`
in filename order, skipping `.lock.json` files.

Create `brew/Brewfile.optional` for machine-specific packages.
This file is automatically included during installation and excluded
from version control.

```ruby
brew 'tmux'
cask '1password'
cask 'gcloud-cli'
brew 'croc'
```

## Uninstall

Run `./scripts/uninstall` from the repository root. This deletes the five settings paths
(even regular files) and **removes all Homebrew casks and Homebrew itself**.
