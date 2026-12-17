# dotfiles

This repo is managed using a git bare repository.

To setup the workflow and restore settings to a new system,

First, setup [SSH key](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent) and Git:

```sh
ssh-keygen -t ed25519 -C "satyajit.happy@gmail.com"
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519 # or ssh-add --apple-use-keychain ~/.ssh/id_ed25519
cat <<EOF >> ~/.ssh/config
Host github.com
  AddKeysToAgent yes
  UseKeychain yes
  IdentityFile ~/.ssh/id_ed25519
EOF
git config --global user.name "Satyajit Sahoo"
git config --global user.email "satyajit.happy@gmail.com"
```

[Add the SSH key to GitHub account](https://github.com/settings/keys) for Authentication and Signing:

```sh
cat ~/.ssh/id_ed25519.pub
```

Then clone the bare repository:

```sh
echo ".dot.git" >> .gitignore
git clone --bare git@github.com:satya164/dotfiles.git $HOME/.dot.git
```

Setup the alias:

```sh
alias dot="git --git-dir=$HOME/.dot.git/ --work-tree=$HOME"
```

Configure git:

```sh
dot config --local status.showUntrackedFiles no
```

Then sync the files with:

```sh
dot checkout
```

If there are conflicts with existing files, backup them and delete them.

To setup this workflow from scratch:

```sh
git init --bare $HOME/.dot.git
echo 'alias dot="git --git-dir=$HOME/.dot.git/ --work-tree=$HOME"' >> $HOME/.zshrc
source $HOME/.zshrc
dot config --local status.showUntrackedFiles no
```

For MacOS,

Setup Homebrew:

```sh
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

[Install Nix](https://lix.systems/install/#on-any-other-linuxmacos-system):

```sh
curl -sSf -L https://install.lix.systems/lix | sh -s -- install
```

Configure Nix Darwin:

```sh
sudo nix run nix-darwin/master#darwin-rebuild -- switch --flake $HOME/.nix#default
```
