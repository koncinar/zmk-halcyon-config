#!/bin/bash
# Display the Halcyon Elora split keyboard layout in a floating Omarchy terminal.

render_layout() {
  local R=$'\e[0m'
  local B=$'\e[1m'
  local D=$'\e[2m'
  local C=$'\e[36m'
  local Y=$'\e[33m'
  local M=$'\e[35m'
  local G=$'\e[32m'

  local batt=""
  if [[ -x /home/rok/Projects/zmk-halcyon-config/scripts/show_battery.sh ]]; then
    local b
    b=$(/home/rok/Projects/zmk-halcyon-config/scripts/show_battery.sh --print 2>/dev/null || true)
    [[ $b == Left:* ]] && batt="   ${G}${b}${R}"
  fi

  cat <<EOF

 ${B}${C}HALCYON ELORA${R}  ${D}Layer 0 (Base)${R}${batt}
 ${D}┌────┬────┬────┬────┬────┬────┐                     ┌────┬────┬────┬────┬────┬────┐${R}
 ${D}│${R} =  ${D}│${R} 1  ${D}│${R} 2  ${D}│${R} 3  ${D}│${R} 4  ${D}│${R} 5  ${D}│                     │${R} 6  ${D}│${R} 7  ${D}│${R} 8  ${D}│${R} 9  ${D}│${R} 0  ${D}│${R} -  ${D}│${R}
 ${D}├────┼────┼────┼────┼────┼────┤                     ├────┼────┼────┼────┼────┼────┤${R}
 ${D}│${R}TAB ${D}│${R} Q  ${D}│${R} W  ${D}│${R} E  ${D}│${R} R  ${D}│${R} T  ${D}│                     │${R} Y  ${D}│${R} U  ${D}│${R} I  ${D}│${R} O  ${D}│${R} P  ${D}│${R} \  ${D}│${R}
 ${D}├────┼────┼────┼────┼────┼────┤                     ├────┼────┼────┼────┼────┼────┤${R}
 ${D}│${R}ESC ${D}│${R} A  ${D}│${R} S  ${D}│${R} D  ${D}│${R} F  ${D}│${R} G  ${D}│                     │${R} H  ${D}│${R} J  ${D}│${R} K  ${D}│${R} L  ${D}│${R} ;  ${D}│${R} '  ${D}│${R}
 ${D}├────┼────┼────┼────┼────┼────┼────┬────┐ ┌────┬────┼────┼────┼────┼────┼────┼────┤${R}
 ${D}│${R}SHFT${D}│${R} Z  ${D}│${R} X  ${D}│${R} C  ${D}│${R} V  ${D}│${R} B  ${D}│${Y}COPY${D}│${Y}CUT ${D}│ │${Y}CLIP${D}│${Y}PSTE${D}│${R} N  ${D}│${R} M  ${D}│${R} ,  ${D}│${R} .  ${D}│${R} /  ${D}│${R}SHFT${D}│${R}
 ${D}│    │    │    │    │    │    │CTRL│ALT │ │ALT │CTRL│    │    │    │    │    │    │${R}
 ${D}└────┴────┴────┼────┼────┼────┼────┼────┤ ├────┼────┼────┼────┼────┼────┴────┴────┘${R}
                ${D}│${R} ←  ${D}│${R} →  ${D}│${R}BSPC${D}│${Y}LGUI${D}│${R} \`  ${D}│ │${B}${C} L1 ${R}${D}│${R} ↵  ${D}│${R}SPC ${D}│${R} ↑  ${D}│${R} ↓  ${D}│${R}
                ${D}│    │    │    │    │${C} L1 ${D}│ │    │${Y}RGUI${D}│    │    │    │${R}
                ${D}└────┴────┴────┴────┴────┘ └────┴────┴────┴────┴────┘${R}

 ${B}${M}LAYER 1${R}  ${D}(Hold either inner thumb: L1/\` or L1)${R}
 ${D}┌────┬────┬────┬────┬────┬────┐                     ┌────┬────┬────┬────┬────┬────┐${R}
 ${D}│${C} F1 ${D}│${C} F2 ${D}│${C} F3 ${D}│${C} F4 ${D}│${C} F5 ${D}│${C} F6 ${D}│                     │${C} F7 ${D}│${C} F8 ${D}│${C} F9 ${D}│${C}F10 ${D}│${C}F11 ${D}│${C}F12 ${D}│${R}
 ${D}├────┼────┼────┼────┼────┼────┤                     ├────┼────┼────┼────┼────┼────┤${R}
 ${D}│${Y}UNLK${D}│ ·  │ ·  │ ·  │ ·  │ ·  │                     │ ·  │${M}EFF ${D}│${M}HUE ${D}│${M}BR- ${D}│${M}BR+ ${D}│${Y}UNLK${D}│${R}
 ${D}├────┼────┼────┼────┼────┼────┤                     ├────┼────┼────┼────┼────┼────┤${R}
 ${D}│${G}CAPS${D}│ ·  │ ·  │ ·  │ ·  │ ·  │                     │ ·  │ ·  │ ·  │${M}TOG ${D}│ ·  │ ·  │${R}
 ${D}├────┼────┼────┼────┼────┼────┼────┬────┐ ┌────┬────┼────┼────┼────┼────┼────┼────┤${R}
 ${D}│ ·  │ ·  │ ·  │ ·  │ ·  │ ·  │ ·  │ ·  │ │ ·  │ ·  │ ·  │ ·  │ ·  │ ·  │ ·  │ ·  │${R}
 ${D}└────┴────┴────┼────┼────┼────┼────┼────┤ ├────┼────┼────┼────┼────┼────┴────┴────┘${R}
                ${D}│${G}HOME${D}│${G}END ${D}│${G}DEL ${D}│ ·  │ ·  │ │ ·  │ ·  │ ·  │${G}PGUP${D}│${G}PGDN${D}│${R}
                ${D}└────┴────┴────┴────┴────┘ └────┴────┴────┴────┴────┘${R}

 ${B}Knob:${R} Turn = Vol  ${D}│${R} ${Y}Shift${R}+Turn = Tabs  ${D}│${R} ${C}L1${R}+Turn = Bright  ${D}│${R} Press = ${G}Voice${R} (${C}L1${R}: ${Y}Mute${R})
 ${B}Boxes:${R} Top = Tap, ${D}Bottom = Hold${R}  ${D}│${R}  ${M}RGB${R} = USB-only  ${D}│${R}  ${D}Press any key to close...${R}
EOF
}

case "${1:-}" in
  --print|-p)
    render_layout
    exit 0
    ;;
  --render)
    printf '\e[?25l'
    clear
    render_layout
    read -n 1 -s -r
    exit 0
    ;;
esac

# Toggle closed if already open
existing=$(hyprctl clients -j 2>/dev/null | jq -r '.[] | select(.title == "Halcyon Elora Layout") | .address' | head -n 1)
if [[ -n $existing ]]; then
  hyprctl dispatch closewindow "address:$existing" >/dev/null 2>&1
  exit 0
fi

exec setsid uwsm-app -- xdg-terminal-exec \
  --app-id=org.omarchy.terminal \
  --title="Halcyon Elora Layout" \
  -e "$0" --render
