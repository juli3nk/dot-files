#!/usr/bin/env bash
set -e

CURRENT_DIR="$(dirname "${BASH_SOURCE[0]}")"

. "${CURRENT_DIR}/utils.sh"

LOCAL_BIN="${HOME}/.local/bin"
PATH="${LOCAL_BIN}:${PATH}"

mkdir -p "$LOCAL_BIN"

# FZF
if [ ! -d "${HOME}/.fzf" ]; then
  git clone --depth 1 https://github.com/junegunn/fzf.git "${HOME}/.fzf"
  "${HOME}/.fzf/install"
fi

# Mise
if [ ! -f "${LOCAL_BIN}/bin/mise" ]; then
  curl https://mise.run | sh
fi

declare -a apps=(
  "age"
  "bat"
  "bottom"
  "cosign"
  "flux2"
  "github:juli3nk/dotfiles@v2.0.0"
  "eza"
  "github-cli"
  "helm"
  "jq"
  "lefthook"
  "kind"
  "krew"
  "kubectl"
  "kubent"
  "neovim"
  "ripgrep"
  "sops"
  "yq"
)

for app in "${apps[@]}"; do
  mise use -g "$app"
done

# Install GUI related apps
if [ "$(is_gui)" -eq 0 ]; then
  exit
fi

# mybar
mybar_repo_url="github.com/juli3nk/mybar-barista"

mybar_version_latest="$(get_latest_tag "$mybar_repo_url")"
