#!/usr/bin/env bash

dir="$(mktemp -d)"
trap 'rm -rf "$dir"' EXIT

if ! gh release download --repo saltanovas/vscode-jetcode --pattern '*.vsix' --dir "$dir"; then
    exit 0
fi

for vsix in "$dir"/*.vsix; do
    code --install-extension "$vsix" --force
done
