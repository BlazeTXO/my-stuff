
hl.on("hyprland.start", function ()
hl.exec_cmd("waybar & hyprpaper")
hl.exec_cmd("hyprpolkitagent")
hl.exec_cmd("~/.config/hypr/scripts/wallpaper-cycle.sh")
hl.exec_cmd("hypridle") 
end)