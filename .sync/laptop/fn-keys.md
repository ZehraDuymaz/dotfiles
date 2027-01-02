# Laptop function keys (Huawei RLEF-XX, recorded with wev on 2027-01-02)

| Key | Alone | With Fn | Action in hyprland.lua |
|---|---|---|---|
| F1 | XF86MonBrightnessDown | F1 | brightness down |
| F2 | XF86MonBrightnessUp | F2 | brightness up |
| F3 | nothing recorded | F3 | keyboard light, built in |
| F4 | XF86AudioMute, then F4 about 0.25 s later (see note) | F4 | mute speakers |
| F5 | XF86AudioLowerVolume | F5 | volume down |
| F6 | XF86AudioRaiseVolume | F6 | volume up |
| F7 | XF86AudioMicMute | F7 | mute microphone |
| F8 | Super+P | F8 | alone: empty (SUPER+P is unbound), with Fn: previous track |
| F9 | XF86WLAN | F9 | next track |
| F10 | XF86Tools | F10 | play / pause |
| F11 | Print | F11 | alone: region screenshot, with Fn: left to apps (fullscreen) |
| F12 | Insert | F12 | none |

Notes
- "Alone" was matched to keys by press order, as no separator was typed between presses.
- F4 alone logged both keysyms. That may be one press sending two, or an extra press.
- Holding F1, F2, F9 or F10 logs repeated presses (first after ~250 ms, then every ~30 ms), so toggles use a once-per-press guard.
