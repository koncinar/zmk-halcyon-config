#!/bin/bash
# Query Halcyon Elora peripheral battery levels from the dongle's 2nd USB CDC ACM port.
set -euo pipefail

find_battery_tty() {
  local dev
  for dev in /sys/bus/usb/devices/*; do
    [[ -f "$dev/idVendor" && -f "$dev/idProduct" ]] || continue
    [[ "$(<"$dev/idVendor")" == "1d50" && "$(<"$dev/idProduct")" == "615e" ]] || continue

    mapfile -t ttys < <(ls -d "$dev"/*/tty/ttyACM* 2>/dev/null | sort -V)
    if (( ${#ttys[@]} >= 2 )); then
      printf '/dev/%s\n' "$(basename "${ttys[0]}")"
      return 0
    fi
  done
  return 1
}

query_battery() {
  local port="$1"
  python3 - "$port" <<'PY'
import os, select, sys, termios

port = sys.argv[1]
fd = os.open(port, os.O_RDWR | os.O_NOCTTY | os.O_NONBLOCK)
try:
    attrs = termios.tcgetattr(fd)
    attrs[0] = 0
    attrs[1] = 0
    attrs[2] = (attrs[2] & ~termios.PARENB) | termios.CS8 | termios.CREAD | termios.CLOCAL
    attrs[3] = 0
    termios.tcsetattr(fd, termios.TCSANOW, attrs)
    termios.tcflush(fd, termios.TCIOFLUSH)

    os.write(fd, b"?\n")
    buf = b""
    for _ in range(10):
        r, _, _ = select.select([fd], [], [], 0.1)
        if not r:
            if buf:
                break
            continue
        chunk = os.read(fd, 64)
        if not chunk:
            break
        buf += chunk
        if b"\n" in buf:
            break
    line = buf.decode("ascii", errors="ignore").strip().splitlines()[0] if buf.strip() else ""
    print(line)
finally:
    os.close(fd)
PY
}

port=$(find_battery_tty || true)
if [[ -z $port ]]; then
  msg="Dongle battery port not found"
  if [[ ${1:-} == "--print" || ${1:-} == "-p" ]]; then
    echo "$msg"
  else
    notify-send -a "Halcyon Elora" -u low "Keyboard Battery" "$msg"
  fi
  exit 1
fi

if [[ ! -r $port || ! -w $port ]]; then
  msg="No permission to read $port (install udev rule or re-plug dongle)"
  if [[ ${1:-} == "--print" || ${1:-} == "-p" ]]; then
    echo "$msg"
  else
    notify-send -a "Halcyon Elora" -u low "Keyboard Battery" "$msg"
  fi
  exit 1
fi

raw=$(query_battery "$port" 2>/dev/null || true)
p0="--"
p1="--"
if [[ $raw =~ P0:([0-9]+|--) ]]; then p0="${BASH_REMATCH[1]}"; fi
if [[ $raw =~ P1:([0-9]+|--) ]]; then p1="${BASH_REMATCH[1]}"; fi

[[ $p0 != "--" ]] && p0="${p0}%"
[[ $p1 != "--" ]] && p1="${p1}%"

summary="Left: ${p0}   Right: ${p1}"

if [[ ${1:-} == "--print" || ${1:-} == "-p" ]]; then
  printf '%s\n' "$summary"
else
  notify-send -a "Halcyon Elora" -t 4000 "Keyboard Battery" "$summary"
fi
