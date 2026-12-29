# ytfind

**find your next video without opening YouTube first**

Press a shortcut, start typing, and videos appear with large thumbnails, channel names and durations. Pick one with the arrow keys or mouse and it opens in your browser. Didn't find it? Press Enter without selecting anything to continue on YouTube with the same search.

Results as you type, three per row
Dark, red, video-site style with a loading spinner
Keyboard-friendly, and Esc closes it
Fits smaller and scaled screens automatically
No API key or Google sign-in needed

Built for Omarchy with GTK4 and yt-dlp. Unofficial project, not affiliated with YouTube or Google.

<img width="1419" height="913" alt="image" src="https://github.com/user-attachments/assets/ed1ac4dd-84f5-4e6f-a56d-68564a7f9c26" />


## Install

```bash
git clone https://github.com/Bashir1204/ytfind.git
cd ytfind
./install.sh
```

## Omarchy 4

`~/.config/hypr/bindings.lua`:

```lua
o.bind("SUPER + ALT + Y", "YouTube search", os.getenv("HOME") .. "/.local/bin/ytfind")
```

`~/.config/hypr/hyprland.lua`:

```lua
hl.window_rule({ match = { class = "io.bashir.ytfind" }, float = true, center = true })
```

## Omarchy 3

`~/.config/hypr/bindings.conf`:

```
bindd = SUPER ALT, Y, YouTube search, exec, ~/.local/bin/ytfind
windowrule = float, class:io.bashir.ytfind
```

## Keys

- Enter: open the selected video, or YouTube search if none is selected
- Arrows: press Down to enter the results, then move in any direction
- Ctrl+Enter: open YouTube search
- Esc: close

## Notes

Search uses `yt-dlp`, so no API key is needed. If it stops working, update with `sudo pacman -Syu`.

## Uninstall

```bash
rm ~/.local/bin/ytfind ~/.local/share/applications/io.bashir.ytfind.desktop
```

Then remove the lines you added to the Hyprland config.

## License

MIT
