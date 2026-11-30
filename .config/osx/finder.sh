#!/bin/bash

finder_plist="$HOME/Library/Preferences/com.apple.finder.plist"
plist_upsert() {
    local plist="$1" key="$2" type="$3" value="$4"
    /usr/libexec/PlistBuddy -c "Set $key $value" "$plist" 2>/dev/null ||
        /usr/libexec/PlistBuddy -c "Add $key $type $value" "$plist"
}

# Enable quit the Finder
defaults write com.apple.finder QuitMenuItem -bool true

# Disable instant spring loading for directories when hovering files over them
# Note: this affects apps in Dock as well
defaults write NSGlobalDomain com.apple.springing.enabled -bool false
defaults write NSGlobalDomain com.apple.springing.delay -float 0.0

# ========================================
# Bin
# ========================================
# Disable the warning before emptying the Bin
defaults write com.apple.finder WarnOnEmptyTrash -bool false
# Remove items after 30 days
defaults write com.apple.finder FXRemoveOldTrashItems -bool true
# Enable snap-to-grid & show icon previews
plist_upsert "$finder_plist" ":TrashViewSettings:IconViewSettings:arrangeBy" string grid
plist_upsert "$finder_plist" ":TrashViewSettings:IconViewSettings:showIconPreview" bool true
plist_upsert "$finder_plist" ":TrashViewSettings:GroupBy" string "Date Added"

# ========================================
# Browsing
# ========================================
# Set Desktop as the default location for any new window
# PfCm = Computer | PfVo = Volume | PfHm = $HOME | PfDe = Desktop | PfDo = Documents | PfAF = All My Files | PfLo = Any other path
# The path for `PfLo` is set using `NewWindowTargetPath "file://<path>/"`
defaults write com.apple.finder NewWindowTarget -string "PfHm"

# When performing a search, search the current folder by default
# `SCcf` = current folder | `SCev` = this mac | `SCsp` = previous search scope
defaults write com.apple.finder FXDefaultSearchScope -string SCcf

# ========== Files ==========
# Show hidden files
defaults write com.apple.finder AppleShowAllFiles -bool true
# Show filename extensions
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
# Disable the warning when changing a file extension
defaults write com.apple.finder FXEnableExtensionChangeWarning -bool false

# ========== Folders ==========
# Show folders at the top when sorting by name
defaults write com.apple.finder _FXSortFoldersFirst -bool true
# Show the ~/Library folder
chflags nohidden ~/Library

# ========== Layout ==========
# Always open in icon view
# `icnv` = Icon | `Nlsv` = List | `clmv` = Column | `glyv` = Gallery
defaults write com.apple.Finder FXPreferredViewStyle -string icnv
# Enable snap-to-grid & show icon previews
plist_upsert "$finder_plist" ":StandardViewSettings:IconViewSettings:arrangeBy" string grid
plist_upsert "$finder_plist" ":StandardViewSettings:IconViewSettings:showIconPreview" bool true
# Delete layout settings from common folders so they inherit default settings
rm -f "$HOME/.DS_Store"
find "$HOME"/{Applications,Desktop,Downloads,.config} -name ".DS_Store" -type f -delete

# ========================================
# Window appearance
# ========================================
# ========== Toolbar ==========
# Show full POSIX path as window title
defaults write com.apple.finder _FXShowPosixPathInTitle -bool true
# Disable delay when showing the window title icon
defaults write NSGlobalDomain NSToolbarTitleViewRolloverDelay -float 0

# ========== Sidebar ==========
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowRecentTags -bool false

# ========== Panes ==========
defaults write com.apple.finder FXInfoPanesExpanded -dict \
    General -bool true \
    MetaData -bool true \
    OpenWith -bool true \
    Preview -bool false \
    Privileges -bool false
