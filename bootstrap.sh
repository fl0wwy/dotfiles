
#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
PROFILE="${1:-}"

# Validate execution environment
if [[ "$EUID" -eq 0 ]]; then
    echo "Run this script as a regular user, not root."
    exit 1
fi

case "$PROFILE" in
    vm|nvidia)
        ;;
    *)
        echo "Usage: $0 {vm|nvidia}"
        exit 1
        ;;
esac

MANIFESTS=(
    base
    desktop
    development
    "$PROFILE"
)

CONFIGS=(
    gtk
    hypr
    waybar
    fuzzel
    mako
    kitty
    zsh
    starship
)

PROFILE_FILE="$ROOT/config/hypr/.config/hypr/profile.lua"

# Collect packages
PACKAGES=()

for manifest in "${MANIFESTS[@]}"; do
    file="$ROOT/packages/$manifest.txt"

    if [[ ! -f "$file" ]]; then
        echo "Missing manifest: $file"
        exit 1
    fi

    while IFS= read -r package; do
        PACKAGES+=("$package")
    done < <(awk 'NF && $1 !~ /^#/ {print $1}' "$file")
done

# Display installation plan
echo "Installation profile: $PROFILE"
echo "Repository: $ROOT"
echo "Packages: ${#PACKAGES[@]}"
echo

read -rp "Continue with installation? [y/N] " answer

if [[ "$answer" != [yY] ]]; then
    exit 0
fi

# Install packages and update system
sudo pacman -Syu --needed "${PACKAGES[@]}"

# Check configuration conflicts before creating links
stow --simulate --verbose \
    -d "$ROOT/config" \
    -t "$HOME" \
    "${CONFIGS[@]}"

# Generate machine-specific configuration
printf 'return "%s"\n' "$PROFILE" > "$PROFILE_FILE"

# Create configuration symlinks
stow --verbose \
    -d "$ROOT/config" \
    -t "$HOME" \
    "${CONFIGS[@]}"

# Create user directories
mkdir -p "$HOME/Pictures/Wallpapers"
mkdir -p "$HOME/Pictures/Screenshots"

# Enable networking
sudo systemctl enable --now NetworkManager.service

echo
echo "Bootstrap complete."
echo "Profile: $PROFILE"
echo "Log out and back in to apply session changes."
