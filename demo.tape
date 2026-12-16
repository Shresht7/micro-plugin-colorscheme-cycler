Output demo.gif

Require micro

Set FontSize 14
Set Width 1200
Set Height 600
Set Theme "Catppuccin Mocha"
Set Padding 0
Set BorderRadius 10

# Enable 24-bit color so truecolor micro themes render accurately
Env TERM "xterm-256color"
Env COLORTERM "truecolor"

# Hide while Setup
Hide

# Launch micro off-camera so the GIF starts directly inside the editor
Type "micro colorschemecycler.lua"
Enter
Sleep 1.5s

# Rebind next/prev to VHS-friendly Ctrl chords
Ctrl+R
Sleep 200ms
Type@0ms "bind Ctrl-p command:colorscheme-cycle-next"
Enter
Sleep 200ms
# Open and cancel command mode to clear "Bound..." infobar message
Ctrl+R
Sleep 100ms
Escape
Sleep 300ms

# Setup Complete
Show

# Pause on the starting theme
Sleep 1s

# Cycle forwards through several colorschemes
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms
Ctrl+P
Sleep 250ms

# Clean exit off-camera
Hide
Ctrl+Q
Sleep 200ms
