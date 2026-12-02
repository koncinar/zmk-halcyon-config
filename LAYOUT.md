# Halcyon Elora Keymap Layout

Reference for [config/halcyon_elora.keymap](config/halcyon_elora.keymap).

---

## Layer 0 (Base)

```text
+-------+-------+-------+-------+-------+-------+                       +-------+-------+-------+-------+-------+-------+
|   =   |   1   |   2   |   3   |   4   |   5   |                       |   6   |   7   |   8   |   9   |   0   |   -   |
+-------+-------+-------+-------+-------+-------+                       +-------+-------+-------+-------+-------+-------+
|  TAB  |   Q   |   W   |   E   |   R   |   T   |                       |   Y   |   U   |   I   |   O   |   P   |   \   |
+-------+-------+-------+-------+-------+-------+                       +-------+-------+-------+-------+-------+-------+
|  ESC  |   A   |   S   |   D   |   F   |   G   |                       |   H   |   J   |   K   |   L   |   ;   |   '   |
+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+
| LSHFT |   Z   |   X   |   C   |   V   |   B   |CTL/CPY|ALT/CUT|ALT/CLB|CTL/PST|   N   |   M   |   ,   |   .   |   /   | RSHFT |
+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+
                        | LEFT  | RIGHT | BSPC  | LGUI  |L1 / ` |  L1   |RGUI/  | SPACE |  UP   | DOWN  |
                        |       |       |       |       |       |       | ENTER |       |       |       |
                        +-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+
```

### Hold / Tap Keys (Layer 0)

| Key | Tap | Hold |
| --- | --- | --- |
| Left inner `CTL/CPY` | Universal Copy (`Super + C`) | `LCTRL` (`&mt LCTRL LG(C)`) |
| Left inner `ALT/CUT` | Universal Cut (`Super + X`) | `LALT` (`&mt LALT LG(X)`) |
| Right inner `ALT/CLB` | Clipboard Manager (`Super + Ctrl + V`) | `RALT` (`&mt RALT LG(LC(V))`) |
| Right inner `CTL/PST` | Universal Paste (`Super + V`) | `RCTRL` (`&mt RCTRL LG(V)`) |
| Left innermost thumb (`L1 / \``) | `` ` `` (Grave) | Layer 1 (`&lt 1 GRAVE`) |
| Right innermost thumb (`L1`) | — | Layer 1 (`&mo 1`) |
| Right 2nd inner thumb (`RGUI / ENTER`) | `ENTER` | `RGUI` / Right Meta (`&mt RGUI ENTER`) |
| Left 2nd inner thumb (`LGUI`) | `LGUI` / Left Meta | `LGUI` / Left Meta |

---

## Layer 1 (Function & RGB)

Hold either innermost thumb key (`L1 / \`` on left or `L1` on right) to activate. Blank keys (`·`) pass through to Layer 0.

```text
+-------+-------+-------+-------+-------+-------+                       +-------+-------+-------+-------+-------+-------+
|  F1   |  F2   |  F3   |  F4   |  F5   |  F6   |                       |  F7   |  F8   |  F9   |  F10  |  F11  |  F12  |
+-------+-------+-------+-------+-------+-------+                       +-------+-------+-------+-------+-------+-------+
|UNLOCK |   ·   |   ·   |   ·   |   ·   |   ·   |                       |   ·   |RGB EFF|RGB HUE|RGB BR-|RGB BR+|UNLOCK |
+-------+-------+-------+-------+-------+-------+                       +-------+-------+-------+-------+-------+-------+
| CAPS  |   ·   |   ·   |   ·   |   ·   |   ·   |                       |   ·   |   ·   |   ·   |RGB TOG|   ·   |   ·   |
+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+
|   ·   |   ·   |   ·   |   ·   |   ·   |   ·   |   ·   |   ·   |   ·   |   ·   |   ·   |   ·   |   ·   |   ·   |   ·   |   ·   |
+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+
                        | HOME  |  END  |  DEL  |   ·   |   ·   |   ·   |   ·   |   ·   | PG_UP | PG_DN |
                        +-------+-------+-------+-------+-------+-------+-------+-------+-------+-------+
```

### Layer 1 Legend

| Combo | Action |
| --- | --- |
| `L1` + `=` `1`–`0` `-` | `F1` – `F12` |
| `L1` + `LEFT` / `RIGHT` | `Home` / `End` |
| `L1` + `UP` / `DOWN` | `Page Up` / `Page Down` |
| `L1` + `BACKSPACE` | `Delete` (`&kp DEL`) |
| `L1` + `ESC` | Caps Lock |
| `L1` + `TAB` or `L1` + `\` | Unlock ZMK Studio (`&studio_unlock`) |
| `L1` + `L` | Toggle RGB LEDs on / off (`&rgb_ug RGB_TOG`) |
| `L1` + `U` | Cycle RGB effect (`&rgb_ug RGB_EFF`) |
| `L1` + `I` | Cycle RGB color / hue (`&rgb_ug RGB_HUI`) |
| `L1` + `O` | RGB brightness down (`&rgb_ug RGB_BRD`) |
| `L1` + `P` | RGB brightness up (`&rgb_ug RGB_BRI`) |

---

## Left Rotary Encoder (`mod_encoder_left`)

| Action | Layer 0 | Shift + Layer 0 | Layer 1 |
| --- | --- | --- | --- |
| Rotate clockwise | Volume Up (`C_VOL_UP`) | Next Tab (`Ctrl + Tab`) | Brightness Up (`C_BRI_UP`) |
| Rotate counter-clockwise | Volume Down (`C_VOL_DN`) | Previous Tab (`Ctrl + Shift + Tab`) | Brightness Down (`C_BRI_DN`) |
| Press knob | `Ctrl + Alt + Space` (voice input) | — | Mute / unmute toggle (`C_MUTE`) |

---

## Hardware & Power Notes

- **Central**: Halcyon Dongle (`halcyon_elora_dongle`) with ZMK Studio enabled.
- **Left Half**: `halcyon_elora_left` + `mod_battery_lipo` + `mod_encoder_left`.
- **Right Half**: `halcyon_elora_right` + `mod_battery_lipo`.
- **RGB Underglow**: Turns on automatically when plugged into USB (`CONFIG_ZMK_RGB_UNDERGLOW_ON_START=y`), and automatically turns off on LiPo battery (`CONFIG_ZMK_RGB_UNDERGLOW_AUTO_OFF_USB=y`).
