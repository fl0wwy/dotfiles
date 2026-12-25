# dotfiles

A minimal, modular Arch Linux desktop built around Hyprland.

Designed from the ground up with an emphasis on simplicity, consistency, reproducibility and control over the underlying system.

## Stack

| Component | Software |
|---|---|
| Distribution | Arch Linux |
| Compositor | Hyprland |
| Status bar | Waybar |
| Application launcher | Fuzzel |
| Terminal | Kitty |
| Shell | Zsh |
| Prompt | Starship |
| File manager | Thunar |
| Notifications | Mako |
| Wallpaper | Hyprpaper |
| Lock screen | Hyprlock |
| Clipboard | Cliphist |
| Screenshots | Grim + Slurp |
| Audio | PipeWire + WirePlumber |
| Networking | NetworkManager |
| Configuration management | GNU Stow |
| Interface font | Inter |
| Terminal font | JetBrains Mono Nerd Font |

## Design

- Monochromatic color palette.
- Minimal borders and rounded corners.
- Transparent windows with background blur.
- Keyboard-driven navigation.
- Consistent typography across desktop components.
- No full desktop environment.
- No automatic idle locking or suspension.

## Installation

### Prerequisites

- An existing Arch Linux installation.
- A regular user with sudo privileges.
- An active internet connection.
- Git.

Clone this repository into `~/dotfiles`:

```sh
git clone https://github.com/fl0wwy/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

Run the bootstrap script with the appropriate hardware profile:

```sh
./bootstrap.sh nvidia
```

For VirtualBox:

```sh
./bootstrap.sh vm
```

The bootstrap script installs packages, checks for configuration conflicts, generates the machine-specific profile and deploys configuration files using GNU Stow.

Existing conflicting configuration files are not overwritten automatically.

## Hardware profiles

| Profile | Target |
|---|---|
| `nvidia` | Bare-metal NVIDIA desktop |
| `vm` | VirtualBox development and testing |

Hardware-specific monitor settings, terminal rendering and wallpaper commands are separated from the shared Hyprland configuration.

The active profile is generated locally and excluded from version control.

## Repository structure

```text
.
├── bootstrap.sh
├── config/
│   ├── fuzzel/
│   ├── gtk/
│   ├── hypr/
│   ├── kitty/
│   ├── mako/
│   ├── starship/
│   ├── waybar/
│   └── zsh/
├── packages/
│   ├── base.txt
│   ├── desktop.txt
│   ├── development.txt
│   ├── nvidia.txt
│   └── vm.txt
└── scripts/
    └── screenshot.sh
```

Each configuration directory is an independent GNU Stow package. Package manifests separate shared software from hardware-specific dependencies.

## Keybindings

`Super` refers to the Windows key.

| Shortcut | Action |
|---|---|
| Super + Q | Open terminal |
| Super + C | Close window |
| Super + E | Open file manager |
| Super + Space | Application launcher |
| Super + V | Toggle floating window |
| Super + Arrow | Move focus |
| Super + 0–9 | Switch workspace |
| Super + Shift + 0–9 | Move window to workspace |
| Super + S | Toggle special workspace |
| Super + Shift + V | Clipboard history |
| Super + Shift + S | Copy selected region |
| Super + Ctrl + S | Copy entire desktop |
| Super + Ctrl + Shift + S | Save selected region |
| Super + L | Lock session |
| Super + M | Exit Hyprland |

## Wallpapers

Wallpaper images are not included in this repository.

Place your own images in:

```text
~/Pictures/Wallpapers/
```

The VirtualBox profile uses Swaybg as a temporary workaround for virtual GPU rendering limitations.

## Project status

The desktop configuration and bootstrap script have been tested on an existing Arch Linux VirtualBox installation, including repeated bootstrap execution.

Fresh installation deployment and bare-metal NVIDIA compatibility remain to be verified.

This repository is an evolving personal configuration rather than a general-purpose Arch Linux distribution.