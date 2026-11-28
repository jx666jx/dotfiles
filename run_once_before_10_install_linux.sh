#!/bin/sh
# Bootstrap the packages. Chezmoi runs this once, before
# applying files, and the individual checks make it safe to rerun
# manually if a package installation previously failed.

if [ "$(uname -s)" != "Linux" ]; then
    exit 0
fi

if ! command -v apt-get >/dev/null 2>&1; then
    echo "Skipping Linux bootstrap: apt-get is not available on this distribution." >&2
    exit 0
fi

if [ "$(id -u)" -eq 0 ]; then
    apt_cmd=apt-get
elif command -v sudo >/dev/null 2>&1; then
    apt_cmd='sudo apt-get'
else
    echo "Installing packages requires root privileges or sudo." >&2
    exit 1
fi

$apt_cmd update

# packages to install with apt.
packages='curl dnsutils fonts-powerline git htop ipcalc jq netcat-traditional nmap procps wget zsh'

# shellcheck disable=SC2086 # This is a deliberate, whitespace-separated package list.
$apt_cmd install -y $packages
