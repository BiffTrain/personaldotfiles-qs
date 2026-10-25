
#!/bin/bash

# -----------------------------------------------------
# Get selected wallpaper
# -----------------------------------------------------

cachefile="$HOME/.config/ml4w/cache/current_wallpaper"
defaultwallpaper="$HOME/wallpaper/default.jpg"

if [ -z "$1" ]; then
    if [ -f "$cachefile" ]; then
        wallpaper=$(cat "$cachefile")
    else
        wallpaper="$defaultwallpaper"
    fi
else
    wallpaper="$1"
fi

echo ":: Setting wallpaper with source image $wallpaper"

# -----------------------------------------------------
# Matugen
# -----------------------------------------------------

matugen image "$wallpaper" --source-color-index 0

# -----------------------------------------------------
# Hyprshade toggle
# -----------------------------------------------------

hyprshade toggle blue-light-filter
