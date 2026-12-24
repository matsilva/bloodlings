#!/usr/bin/env bash
# Records the Bloodlings promo with asciinema, then renders a GIF (agg) and an MP4 (ffmpeg).
#
#   ./promo/record.sh            # writes promo/out/bloodlings-promo.{cast,gif,mp4}
#
# Needs: blood 0.0.19, tmux, nvim, asciinema 3, agg, ffmpeg.
# Everything is real: the runner is built from this repo, Blood compiles each save, and the
# edits are typed into nvim keystroke by keystroke. It works on a throwaway copy of the course
# in a temp dir, so your own exercises and progress are never touched.
set -euo pipefail

here=$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd)
repo=$(dirname "$here")
out="$here/out"
COLS=${COLS:-156}
ROWS=${ROWS:-42}
EDITOR_COLS=${EDITOR_COLS:-70}
SOCK=blpromo
export PATH="$HOME/.blood/bin:$PATH"
for t in blood tmux nvim asciinema agg ffmpeg; do
  command -v "$t" >/dev/null || { echo "missing: $t" >&2; exit 1; }
done

# ---- a throwaway copy of the course, with the first 50 exercises done -------------------
demo=$(mktemp -d /tmp/bloodlings-promo.XXXXXX)
git -C "$repo" archive HEAD | tar -x -C "$demo"
# Use the working tree's runner so an uncommitted runner change shows up too.
cp -r "$repo/runner/." "$demo/runner/"
(cd "$demo" && ./bloodlings list >/dev/null 2>&1 || true)   # builds the runner
order=$(cd "$demo" && ./bloodlings list 2>/dev/null |
  awk '/^ *(▶ )?[a-z]+[0-9]+ +exercises\//{print ($1=="▶")?$2:$1}')
{
  echo "# Your progress through Bloodlings. Delete this file to start over."
  echo "current=ownership3"
  for n in $order; do
    [ "$n" = ownership3 ] && break
    echo "done=$n"
  done
} > "$demo/.bloodlings-state.txt"
# Finished exercises hold their solutions, as they would for a real learner.
for n in $(grep '^done=' "$demo/.bloodlings-state.txt" | cut -d= -f2); do
  f=$(cd "$demo" && ls solutions/*/"$n.blood")
  cp "$demo/$f" "$demo/exercises/${f#solutions/}"
done

# ---- helpers ------------------------------------------------------------------------------
tm() { tmux -L "$SOCK" "$@"; }
pause() { sleep "$1"; }
# Type text into a pane like a person: steady with a little jitter.
type_in() {
  local pane=$1 text=$2 i ch
  for ((i = 0; i < ${#text}; i++)); do
    ch=${text:i:1}
    if [ "$ch" = ";" ]; then tm send-keys -t "$pane" '\;'; else tm send-keys -t "$pane" -l -- "$ch"; fi
    sleep "0.0$((RANDOM % 5 + 4))"
  done
}
keys() { local pane=$1; shift; for k in "$@"; do tm send-keys -t "$pane" "$k"; sleep 0.18; done; }
# Wait (up to 30s) until a pane shows a line matching a regex.
wait_for() {
  local pane=$1 re=$2 i
  for ((i = 0; i < 300; i++)); do
    tm capture-pane -p -t "$pane" | grep -qE -- "$re" && return 0
    sleep 0.1
  done
  echo "timed out waiting for /$re/ in $pane" >&2
  tm capture-pane -p -t "$pane" >&2
  return 1
}

# ---- stage ----------------------------------------------------------------------------------
tm kill-server 2>/dev/null || true
cleanup() { tm kill-server 2>/dev/null || true; rm -rf "$demo"; }
trap cleanup EXIT

mkdir -p "$out"
cast="$out/bloodlings-promo.cast"
rm -f "$cast"

env -u NO_COLOR -u FORCE_COLOR tmux -L "$SOCK" -f "$here/tmux.conf" new-session -d -s promo -x "$COLS" -y "$ROWS" -c "$demo" \
  -e "PATH=$PATH" -e "COLORTERM=truecolor" -e "TERM=tmux-256color" "$here/card.sh intro"
tm select-pane -t promo:0.0 -T " "
watch=$(tm display -p -t promo:0.0 '#{pane_id}')

TERM=xterm-256color asciinema rec --headless --quiet --overwrite \
  --window-size "${COLS}x${ROWS}" --idle-time-limit 3 \
  --title "Bloodlings: learn Blood by fixing small, broken programs" \
  -c "tmux -L $SOCK attach -t promo" "$cast" &
rec=$!
pause 4.5                                                      # intro card

# 1. Start the course.
cat > "$demo/.promo-bashrc" <<'RC'
PS1='\[\e[38;5;160m\]~/bloodlings\[\e[0m\] \[\e[1m\]❯\[\e[0m\] '
RC
tm respawn-pane -k -t "$watch" "bash --noprofile --rcfile $demo/.promo-bashrc -i"
pause 0.8
type_in "$watch" "./bloodlings"
pause 0.4
keys "$watch" Enter
wait_for "$watch" "doesn't compile yet"
pause 2.5                                                      # the red card, full width

# 2. Open the exercise in an editor beside the runner.
ed=$(tm split-window -h -b -l "$EDITOR_COLS" -t "$watch" -c "$demo" -P -F '#{pane_id}' \
  "nvim --clean -u $here/demo.vim +21 exercises/10_ownership/ownership3.blood")
tm select-pane -t "$ed" -T "nvim"
tm set -g pane-border-status top
pause 3.5                                                      # read the code vs. the error

# Ask for the hint.
type_in "$watch" "h"
pause 4

# Fix: take the receipt text before the letter is moved away.
tm select-pane -t "$ed"
type_in "$ed" "21G"
pause 0.6
type_in "$ed" "dd"
pause 0.3
type_in "$ed" "kP"
pause 0.6
type_in "$ed" "^i"
type_in "$ed" "let receipt = "
keys "$ed" Escape; type_in "$ed" "jo"
type_in "$ed" "    receipt"
keys "$ed" Escape
pause 0.8
type_in "$ed" ":w"
keys "$ed" Enter
wait_for "$watch" "Press n for the next exercise"
pause 3.5                                                      # green

# 3. Next exercise.
type_in "$watch" "n"
wait_for "$watch" "ownership4 doesn't compile yet"
pause 0.6
type_in "$ed" ":e exercises/10_ownership/ownership4.blood"
keys "$ed" Enter
pause 3

# Fix: sort a clone, not the borrowed list.
type_in "$ed" "13G"
pause 0.4
type_in "$ed" "O"
type_in "$ed" "    let copy = names.clone()"
keys "$ed" Escape; type_in "$ed" "j^cw"
type_in "$ed" "copy"
keys "$ed" Escape; type_in "$ed" "j^cw"
type_in "$ed" "copy"
keys "$ed" Escape
pause 0.6
type_in "$ed" ":w"
keys "$ed" Enter
wait_for "$watch" "Press n for the next exercise"
pause 3.5

# 4. A look at the whole course.
tm select-pane -t "$watch"
type_in "$watch" "l"
pause 1.5
for _ in $(seq 8); do type_in "$watch" "j"; sleep 0.12; done
pause 0.8
for _ in $(seq 58); do tm send-keys -t "$watch" -l j; sleep 0.045; done   # sweep to the last modules
pause 2
type_in "$watch" "q"
pause 0.6

# 5. Outro.
tm kill-pane -t "$ed"
tm set -g pane-border-status off
tm respawn-pane -k -t "$watch" "$here/card.sh outro"
tm select-pane -t "$watch" -T " "
pause 6

tm kill-server
wait "$rec" || true

# Cut tmux's exit (alt-screen restore, "[server exited]") off the end and hold on the outro.
python3 - "$cast" <<'PY'
import json, sys
path = sys.argv[1]
lines = open(path).read().splitlines()
header, events = lines[0], [json.loads(l) for l in lines[1:] if l.strip()]
t, times = 0.0, []
for e in events:
    t += e[0]; times.append(t)
end = next(i for i, e in enumerate(events) if e[1] == "o" and "\x1b[?1049l" in e[2])
cut = times[end] - 0.05
kept = [e for e, tt in zip(events, times) if tt < cut]
kept.append([3.0, "o", ""])
with open(path, "w") as f:
    f.write(header + "\n")
    for e in kept: f.write(json.dumps(e, ensure_ascii=False) + "\n")
PY

# ---- render ---------------------------------------------------------------------------------
gif="$out/bloodlings-promo.gif"
mp4="$out/bloodlings-promo.mp4"
agg -q --theme github-dark --font-family "JetBrainsMono Nerd Font Mono,Noto Color Emoji" \
  --font-size 18 --line-height 1.3 --idle-time-limit 3 --fps-cap 30 --last-frame-duration 3 \
  "$cast" "$gif" 2>/dev/null
# MP4 for X / social: H.264, yuv420p, even dimensions, a little padding around the terminal.
ffmpeg -y -loglevel error -i "$gif" \
  -vf "fps=30,pad=ceil((iw+64)/2)*2:ceil((ih+64)/2)*2:(ow-iw)/2:(oh-ih)/2:color=0x0d1117,format=yuv420p" \
  -c:v libx264 -preset slow -crf 20 -movflags +faststart "$mp4"

# README poster: the error card and hint before the fix, with a play badge in the empty corner.
# Check it, then copy it over promo/poster.png (the committed one). POSTER_AT picks the frame.
poster="$out/poster.png"
if command -v magick >/dev/null; then
  font=$(fc-match -f '%{file}' 'JetBrainsMono Nerd Font Mono:bold')
  ffmpeg -y -loglevel error -i "$mp4" -ss "${POSTER_AT:-11}" -frames:v 1 \
    -vf "crop=iw-64:ih-64:32:32" "$out/frame.png"   # the MP4's frames, minus its padding
  magick "$out/frame.png" \
    -fill '#c40000' -draw 'circle 1240,790 1240,730' \
    -fill white -draw 'polygon 1222,762 1222,818 1270,790' \
    -font "$font" -pointsize 24 -fill '#e6e6e6' -gravity NorthWest \
    -annotate +1083+868 'Watch the 50-second demo' \
    -strip -dither None -colors 256 -define png:compression-level=9 "PNG8:$poster"
  rm -f "$out/frame.png"
fi

ls -lh "$cast" "$gif" "$mp4" "$poster"
