return function(vars)
    hl.on("hyprland.start", function()
        hl.exec_cmd("openrgb --profile " .. vars.config_home .. "/OpenRGB/Off.orp")

        hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
        hl.exec_cmd("systemctl --user import-environment QT_QPA_PLATFORMTHEME")
        hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
        hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme prefer-dark")

        hl.exec_cmd("hyprctl setcursor Vimix-cursors 24")
        hl.exec_cmd("dunst")
        hl.exec_cmd("hyprpaper --config " .. vars.dotfiles .. "/files/hypr/hyprpaper.conf")
        hl.exec_cmd("hypridle")
        hl.exec_cmd("elephant")
        hl.exec_cmd("walker --gapplication-service")
        hl.exec_cmd("emote")

        hl.exec_cmd("nm-applet")
        hl.exec_cmd("blueman-applet")
        hl.exec_cmd("Telegram -startintray")
        -- hl.exec_cmd("slack -u")

        hl.exec_cmd("waybar")
        hl.exec_cmd([[
            for i in $(seq 1 30); do
                busctl --user --auto-start=no --timeout=1 get-property org.kde.StatusNotifierWatcher /StatusNotifierWatcher org.kde.StatusNotifierWatcher IsStatusNotifierHostRegistered 2>/dev/null | grep -qx 'b true' && break
                sleep 1
            done

            mattermost-desktop --hidden &
            teams-for-linux --minimized
        ]])
    end)
end
