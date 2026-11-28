#!/usr/bin/env bash

SSH_KEY_PATH="$HOME/.ssh/id_ed25519"
SSH_KEY_TITLE="$(
    username=$(id -un)
    serial=$(system_profiler SPHardwareDataType 2>/dev/null | grep "Serial Number" | awk '{print $NF}')
    [[ -n "$serial" ]] || exit 1
    printf "%s@%s" "$username" "$serial"
)"

[[ -n "$SSH_KEY_TITLE" ]] || { echo "Serial number not found" >&2; exit 1; }

[[ -e "$SSH_KEY_PATH" || -e "$SSH_KEY_PATH.pub" ]] || ssh-keygen -t ed25519 -f "$SSH_KEY_PATH" || exit 1

echo "Adding public key to your GitHub account..."
gh ssh-key add "$SSH_KEY_PATH.pub" --title "$SSH_KEY_TITLE"
