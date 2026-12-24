#!/usr/bin/env bash
# Title cards for the promo: ./card.sh intro | outro
# Draws a centered card, then waits until the recorder replaces the pane.
set -u
E=$'\e'
cols=$(tput cols); rows=$(tput lines)
c() { printf '%s[%sm' "$E" "$1"; }
r() { printf '%s[0m' "$E"; }
# visible width of a string (strip SGR codes)
vw() { local s; s=$(printf '%s' "$1" | sed $'s/\e\\[[0-9;]*m//g'); printf '%s' "${#s}"; }
center() { local w; w=$(vw "$1"); local pad=$(( (cols - w) / 2 )); (( pad < 0 )) && pad=0; printf '%*s%s\n' "$pad" '' "$1"; }

logo=(
"  ▄▄▄▄  ▄     ▄▄▄▄  ▄▄▄▄  ▄▄▄   ▄     ▄  ▄   ▄  ▄▄▄▄  ▄▄▄▄"
"  █▄▄▀  █     █  █  █  █  █  █  █     █  █▀▄ █  █ ▄▄  ▀▄▄ "
"  █▄▄▀  █▄▄▄  █▄▄█  █▄▄█  █▄▄▀  █▄▄▄  █  █  ▀█  █▄▄█  ▄▄▄▀"
"     ▀        ▀            ▀           ▀       ▀          "
)
shade=("1;38;5;196" "1;38;5;160" "1;38;5;124" "1;38;5;88")

printf '%s[?25l%s[H%s[2J' "$E" "$E" "$E"
case "${1:-intro}" in
intro)
  body=12
  top=$(( (rows - body) / 2 )); for ((i=0;i<top;i++)); do echo; done
  for i in 0 1 2 3; do center "$(c "${shade[$i]}")${logo[$i]}$(r)"; done
  echo
  center "$(c 1)Learn Blood by fixing small, broken programs.$(r)"
  echo
  center "$(c 2)117 exercises · 24 modules · ownership, failures, services, concurrency$(r)"
  center "$(c 2)a Rustlings-style course for the Blood language$(r)"
  ;;
outro)
  body=14
  top=$(( (rows - body) / 2 )); for ((i=0;i<top;i++)); do echo; done
  for i in 0 1 2 3; do center "$(c "${shade[$i]}")${logo[$i]}$(r)"; done
  echo
  center "$(c 1)Save the file. Watch it turn green. Press n.$(r)"
  echo
  # Both commands share one left edge, centered as a block.
  l1="$(c '38;5;160')\$$(r) git clone https://github.com/matsilva/bloodlings"
  l2="$(c '38;5;160')\$$(r) cd bloodlings && ./bloodlings"
  pad=$(( (cols - $(vw "$l1")) / 2 ))
  printf '%*s%s\n%*s%s\n' "$pad" '' "$l1" "$pad" '' "$l2"
  echo
  center "$(c 2)github.com/matsilva/bloodlings$(r)"
  ;;
esac
exec sleep infinity
