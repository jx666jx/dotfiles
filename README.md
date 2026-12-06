# dotfiles setup

- Install chezmoi and apply dotfiles:

  ```sh
  sh -c "$(curl -fsLS get.chezmoi.io)" -- init --apply https://github.com/jx666jx/dotfiles
  ```

- Apply dotfiles once, then remove chezmoi:

  ```sh
  sh -c "$(curl -fsLS get.chezmoi.io)" -- init --one-shot https://github.com/jx666jx/dotfiles
  ```

Both bootstrap commands run this repository's `run_once_before_` scripts before
the dotfiles are applied. On macOS they install Homebrew and the listed
formulae; on Debian/Ubuntu they update APT and install packages available from
the configured repositories. These scripts run once per machine.

## Tools

The following are installed by the bootstrap scripts.

### macOS bootstrap

Homebrew, plus: `argocd`, `atuin`, `bat`, `calicoctl`,
`coreutils`, `cloudflared`, `curl`, `docker`, `fd`, `fzf`, `gh`, `glab`, `helm`, `htop`,
`ipcalc`, `jq`, `k9s`, `kubectx`, `kustomize`, `nmap`, `oras`, `ripgrep`,
`sofka`, `talosctl`, `tmux`, `uv`, and `vim`.

### Debian/Ubuntu bootstrap

`curl`, `dnsutils`, `fonts-powerline`, `git`, `htop`, `ipcalc`, `jq`,
`netcat-traditional`, `nmap`, `procps`, `wget`, and `zsh`.

## Additional setup

### Oh My Zsh

Install Oh My Zsh:

```sh
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

Install the zsh-autosuggestions plugin:

```sh
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
```

Install the Powerlevel10k theme:

```sh
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"
```

### VS Code

- [Linux ARM64](https://code.visualstudio.com/docs/?dv=linuxarm64_deb)
- [Linux x64](https://code.visualstudio.com/docs/?dv=linux64_deb)
- [macOS](https://code.visualstudio.com/docs?dv=osx)

### Linux tool repositories

These are the upstream sources for tools not installed by the base APT bootstrap.

- [argocd](https://github.com/argoproj/argo-cd)
- [bat](https://github.com/sharkdp/bat)
- [calicoctl](https://github.com/projectcalico/calico)
- [cloudflared](https://github.com/cloudflare/cloudflared)
- [Docker Engine](https://docs.docker.com/engine/install)
- [fd](https://github.com/sharkdp/fd)
- [flux](https://github.com/fluxcd/flux2)
- [fzf](https://github.com/junegunn/fzf)
- [ghub](https://github.com/cli/cli)
- [glab](https://gitlab.com/gitlab-org/cli)
- [helm](https://github.com/helm/helm)
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [kubectx / kubens](https://github.com/ahmetb/kubectx)
- [k9s](https://github.com/derailed/k9s)
- [kustomize](https://github.com/kubernetes-sigs/kustomize)
- [opentofu](https://github.com/opentofu/opentofu)
- [oras](https://github.com/oras-project/oras)
- [ripgrep](https://github.com/BurntSushi/ripgrep)
- [sofka](https://github.com/nklmilojevic/sofka)
- [talosctl](https://github.com/siderolabs/talos)
- [uv](https://github.com/astral-sh/uv)
