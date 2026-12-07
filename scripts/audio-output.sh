#!/usr/bin/env bash
set -euo pipefail

# Select the default audio output with rofi and move all playing streams to it.

sinks="$(pactl -f json list sinks)"
default="$(pactl get-default-sink)"

mapfile -t names < <(jq -r '.[].name' <<<"$sinks")
mapfile -t labels < <(jq -r '.[] | .properties["node.nick"] // .description' <<<"$sinks")

if [ "${#names[@]}" -eq 0 ]; then
  notify-send "Audio output" "No outputs found"
  exit 1
fi

# Menu rows to sink indices. The current default is last, so the first row
# (selected when rofi opens) is always a different output.
order=()
for i in "${!names[@]}"; do
  if [ "${names[$i]}" != "$default" ]; then
    order+=("$i")
  fi
done
for i in "${!names[@]}"; do
  if [ "${names[$i]}" = "$default" ]; then
    order+=("$i")
  fi
done

menu() {
  for i in "${order[@]}"; do
    if [ "${names[$i]}" = "$default" ]; then
      printf '* %s\n' "${labels[$i]}"
    else
      printf '  %s\n' "${labels[$i]}"
    fi
  done
}

# `-format i` returns the row index, so equal labels do not matter.
choice="$(menu | rofi -dmenu -i -no-custom -format i -p "Audio output:  ")" || exit 0
[[ "$choice" =~ ^[0-9]+$ ]] || exit 0

idx="${order[$choice]}"
sink="${names[$idx]}"
pactl set-default-sink "$sink"

# Streams that were moved by hand do not follow the default, so move all of them.
pactl list short sink-inputs | cut -f1 | while read -r id; do
  pactl move-sink-input "$id" "$sink" || true
done

notify-send "Audio output" "${labels[$idx]}"
