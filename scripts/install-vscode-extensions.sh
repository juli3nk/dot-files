#!/usr/bin/env bash

declare -a extensions=(
    "aaron-bond.better-comments"
    "Catppuccin.catppuccin-vsc"
    "DavidAnson.vscode-markdownlint"
    "donjayamanne.githistory"
    "editorconfig.editorconfig"
    "esbenp.prettier-vscode"
    "formulahendry.auto-close-tag"
    "jeremyljackson.vs-docblock"
    "ms-vscode-remote.remote-containers"
    "oderwat.indent-rainbow"
    "vscode-icons-team.vscode-icons"
    "chouzz.vscode-better-align"
    "yzhang.markdown-all-in-one"
    "eamodio.gitlens"
    "usernamehw.errorlens"
    "ms-azuretools.vscode-docker"
)


for extension in "${extensions[@]}"; do
    echo -e "https://marketplace.visualstudio.com/items?itemName=${extension}"

    code --install-extension "$extension"
done
