#!/usr/bin/env bash

iswrk() {
    if type -P iswrk >/dev/null 2>&1; then
        command iswrk
    else
        profiles status -type enrollment 2>/dev/null | grep -q '^Enrolled via DEP: Yes'
    fi
}

mkbrewfile() {
    local configpath="$DOTFILES_ROOT/.config/homebrew"
    if iswrk; then
        cat "$configpath/Brewfile.p" "$configpath/Brewfile.w" | \
            grep -v '^[[:space:]]*$' | \
            grep -v '^[[:space:]]*#' | \
            sort | \
            uniq -u \
            > "$HOMEBREW_BUNDLE_FILE"
    else
        mkdir -p "$(dirname "$HOMEBREW_BUNDLE_FILE")"
        cp "$configpath/Brewfile.p" "$HOMEBREW_BUNDLE_FILE"
    fi
}

if ! command -v brew >/dev/null 2>&1; then
    echo "Installing Homebrew..."
    if [ "$HOMEBREW_PREFIX" = /opt/homebrew ]; then
        NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)" || exit $?
    else
        git clone --depth=1 https://github.com/Homebrew/brew "$HOMEBREW_PREFIX" >/dev/null || exit $?
    fi
fi

echo "Installing Homebrew formulae listed in the $HOMEBREW_BUNDLE_FILE"
mkbrewfile
brew bundle --verbose
echo "Homebrew installation completed."

dotbot -c "$DOTFILES_ROOT/install.json"
