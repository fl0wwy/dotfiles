hl.monitor({
    output   = "",
    mode     = "1920x1080@60",
    position = "auto",
    scale    = "1",
})

return {
    terminal = "env LIBGL_ALWAYS_SOFTWARE=1 kitty",
    wallpaper = "swaybg -i ~/Pictures/Wallpapers/pexels-bala-py-763105.jpg -m fill",
}