# dotfiles

Personal dotfiles for my Arch Linux + Hyprland setup, managed with [GNU Stow](https://www.gnu.org/software/stow/).

## System

| | |
|---|---|
| OS | Arch Linux ([Omarchy](https://github.com/basecamp/omarchy) base, heavily customized) |
| WM | Hyprland 0.54+ |
| Shell | fish |
| Terminal | Kitty |
| Bar | Waybar |
| Launcher | Walker |
| Prompt | Starship (pastel-powerline) |
| Display | 2560x1600 @ 240Hz (eDP-1) + 1920x1080 @ 120Hz (HDMI) |
| GPU | NVIDIA RTX 4070 Mobile |

## Structure

```
dotfiles/
├── .config/
│   ├── fastfetch/       # Fastfetch system info config
│   ├── fish/            # Fish shell config and functions
│   ├── hypr/            # Hyprland WM configs (split by concern)
│   │   ├── hyprland.lua     # Entry point, requires the modules below
│   │   ├── apps.lua         # Per-app window rules
│   │   ├── autostart.lua    # Autostart services
│   │   ├── bindings.lua     # Application keybindings
│   │   ├── clipboard.lua    # Clipboard manager bindings
│   │   ├── colors.lua       # Border colors, parsed from the matugen theme
│   │   ├── envs.lua         # Environment variables
│   │   ├── input.lua        # Keyboard/mouse/touchpad
│   │   ├── looknfeel.lua    # Visuals, animations, blur
│   │   ├── media.lua        # Media key bindings
│   │   ├── monitors.lua     # Monitor layout
│   │   ├── tiling.lua       # Tiling/layout bindings
│   │   ├── utilities.lua    # Utility keybindings
│   │   ├── windows.lua      # Global window rules
│   │   ├── hypridle.conf    # hypridle (idle timeouts)
│   │   ├── hyprlock.conf    # hyprlock (lock screen)
│   │   ├── hyprsunset.conf  # hyprsunset (night light)
│   │   └── xdph.conf        # xdg-desktop-portal-hyprland settings
│   ├── matugen/         # Dynamic theming source (see Theming below)
│   │   ├── config.toml      # Which templates render, and where they land
│   │   └── templates/       # One per themed app; the generated output is ignored
│   ├── starship/        # Starship prompt config
│   ├── uwsm/            # UWSM session manager (env, defaults)
│   ├── walker/          # Walker app launcher config
│   └── waybar/          # Waybar status bar config and styles
└── .local/
    └── bin/             # ~50 custom scripts
```

Hyprland is configured entirely in Lua (0.55+), with `hyprland.lua` as the entry point. The remaining `.conf` files are not read by Hyprland at all — `hypridle`, `hyprlock`, `hyprsunset` and `xdg-desktop-portal-hyprland` each read their own.

## Scripts (`~/.local/bin/`)

### App launchers
| Script | Purpose |
|---|---|
| `launch-audio` | Wiremix audio mixer (floating terminal) |
| `launch-bluetooth` | bluetui Bluetooth manager |
| `launch-btop` | btop resource monitor |
| `launch-editor` | micro text editor |
| `launch-lazydocker` | lazydocker container manager |
| `launch-obsidian` | Obsidian notes |
| `launch-spotify` | spotify_player, with Soloist for sound while it is open |
| `launch-wifi` | impala WiFi manager |

### System controls
| Script | Purpose |
|---|---|
| `app-menu` | Central menu system (Learn, Trigger, Update, System) |
| `brightness-display` | Display brightness via `brightnessctl` |
| `brightness-keyboard` | Keyboard backlight brightness |
| `brightness-osd` | Display brightness with OSD feedback |
| `kbd-brightness-osd` | Keyboard brightness with OSD feedback |
| `audio-switch` | Cycle audio output devices |
| `battery-status` | Battery notification (%, rate, time remaining) |
| `battery-monitor` | Background battery level notifier |
| `capture-text` | OCR text capture — select area, copy text to clipboard |
| `lock-screen` | Lock screen via hyprlock |
| `power-profile-menu` | Switch power profiles via Walker |
| `screenshot` | Screenshot tool |
| `screenrecord` | Screen recording |
| `screenrecord-status` | Check if recording is active |
| `share` | File sharing menu |
| `system-update` | System update (pacman + paru AUR + orphan cleanup) |
| `update-count` | Pending update count, cached for an hour (used by fastfetch) |
| `terminal-cwd` | Get CWD of focused terminal (for new window spawning) |

### Toggles
| Script | Purpose |
|---|---|
| `toggle-gaps` | Toggle window gaps on/off |
| `toggle-idle` | Toggle idle/screensaver lock |
| `toggle-nightlight` | Toggle hyprsunset night colour temperature |
| `toggle-notifications` | Toggle mako notification silencing |
| `toggle-window-aspect` | Toggle single-window square aspect ratio |
| `toggle-workspace-layout` | Toggle dwindle/master layout |

### Window management
| Script | Purpose |
|---|---|
| `cycle-display-scale` | Cycle monitor scale factors |
| `restore-hypr-toggles` | Restore toggle states (gaps, aspect ratio) on session start |
| `window-close-all` | Close all windows on current workspace |
| `window-pop` | Pop focused window to/from scratchpad |

### Status indicators (used by Waybar)
| Script | Purpose |
|---|---|
| `idle-status` | Output idle inhibit state for Waybar |
| `notification-status` | Output notification silence state for Waybar |
| `dot-status` | DoT (DNS-over-TLS) status indicator |
| `dot-toggle` | Toggle DNS-over-TLS strict/opportunistic |

### Theming
| Script | Purpose |
|---|---|
| `matugen-theme` | Apply a matugen dynamic theme from image or color |
| `matugen-next` | Cycle to next wallpaper and regenerate palette |

### Other
| Script | Purpose |
|---|---|
| `keybindings-viewer` | Browse all Hyprland keybindings in Walker |
| `manga` | Mirror Android phone screen via scrcpy over SSH |
| `screensaver` | Screensaver runner |
| `launch-screensaver` | Launch screensaver window |
| `restart-walker` | Restart Walker launcher |
| `virt-manager` | Python shim for virt-manager (launch fix) |

## Setup

### Requirements

```bash
paru -S hyprland waybar walker ghostty fish starship stow \
        mako hypridle hyprlock hyprsunset swayosd swaybg \
        brightnessctl matugen
```

### Install

```bash
git clone git@github.com:lcokun/dotfiles.git ~/dotfiles
cd ~/dotfiles
stow --adopt -t ~ .
```

`--adopt` moves any existing files at the target locations into the repo (making the repo authoritative) and creates symlinks. If you want a preview first without making changes:

```bash
stow --simulate -t ~ .
```

### Adding new files

To track a new config file:

```bash
# Copy it into the repo at the correct path
cp ~/.config/foo/bar.conf ~/dotfiles/.config/foo/bar.conf

# Re-run stow to create the symlink
cd ~/dotfiles && stow --adopt -t ~ .

# Commit
git add .config/foo/bar.conf && git commit -m "add foo config"
```

Since the live file is now a symlink to the repo, any future edits to `~/.config/foo/bar.conf` are automatically reflected in the repo — just `git add` and commit when ready.

### Removing files from stow management

```bash
cd ~/dotfiles
stow -D -t ~ .          # Remove all symlinks
# or selectively delete the file from the repo and re-stow
```

## Theming

Dynamic theming via [matugen](https://github.com/InioX/matugen) — generates a full palette from a wallpaper image or hex color and applies it across all apps.

Switch themes:
```bash
matugen-theme image ~/Pictures/walls/dark/001.jpg
matugen-theme color "#8673d4"
matugen-next   # cycle wallpapers and regenerate palette
```

Static themes (NieR: Automata, synthwave, etc.) live in `~/.config/omarchy/themes/<name>/`.

## Notes

- `~/.config/hypr/shaders/` is not tracked — it held symlinks into `/usr/share/aether/shaders/`, which the `aether` package no longer ships
- `~/.config/mako/config` is not tracked — it's a symlink to the active theme
- `~/.config/alacritty/` and `~/.config/ghostty/` are not tracked — Kitty is the primary terminal
- Binaries (`uv`, `uvx`, `claude`, `python3.13`) are gitignored even if present in `~/.local/bin/`
