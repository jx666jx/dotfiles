#!/bin/sh
# Bootstrap the packages. Chezmoi runs this once, before
# applying files, and the individual checks make it safe to rerun
# manually if a package installation previously failed.

if [ "$(uname -s)" != "Darwin" ]; then
    exit 0
fi

if ! command -v brew >/dev/null 2>&1; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

if [ -x /opt/homebrew/bin/brew ]; then
    brew_bin=/opt/homebrew/bin/brew
elif [ -x /usr/local/bin/brew ]; then
    brew_bin=/usr/local/bin/brew
elif command -v brew >/dev/null 2>&1; then
    brew_bin=$(command -v brew)
else
    echo "Homebrew installation did not provide a brew executable." >&2
    exit 1
fi

# packages to install with Homebrew.
packages='argocd atuin bat calicoctl cloudflared coreutils curl docker fd fzf gh glab helm htop ipcalc jq k9s kubectx kustomize nmap oras ripgrep sofka talosctl tmux uv vim'

for package in $packages; do
    if "$brew_bin" list --formula "$package" >/dev/null 2>&1; then
        continue
    fi

    echo "Installing $package with Homebrew..."
    if ! "$brew_bin" install "$package"; then
        echo "Warning: could not install Homebrew formula '$package'." >&2
    fi
done
