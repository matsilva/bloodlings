# Promo recording

A ~50-second terminal demo of Bloodlings, recorded with [asciinema](https://asciinema.org/)
and rendered to GIF ([agg](https://github.com/asciinema/agg)) and MP4 (ffmpeg).

```sh
./promo/record.sh      # writes promo/out/bloodlings-promo.{cast,gif,mp4} (about 1 minute)
```

Needs Blood 0.0.19, tmux, nvim, asciinema 3, agg and ffmpeg. Nothing is faked: the runner is
built from this repo, Blood compiles every save, and the edits are typed into nvim one key at a
time through `tmux send-keys`. It runs on a throwaway copy of the course in `/tmp`, so your own
exercises and `.bloodlings-state.txt` are never touched.

What it shows:

1. Title card.
2. `./bloodlings` opens watch mode on `ownership3`: a `use_after_move` error with its field-guide card.
3. nvim opens beside it. `h` shows the hint. The fix (build the receipt *before* moving the
   letter) is typed and saved, and the runner turns green.
4. `n` goes to `ownership4` (`cannot_mutate_immutable_borrow`). The fix (sort a `.clone()`) is
   typed and saved, and it turns green.
5. `l` scrolls the list through all 117 exercises, to the services, concurrency and final modules.
6. Closing card with the clone command.

Files:

- `record.sh`: the driver (stage, record, trim, render)
- `card.sh`: the title and closing cards
- `tmux.conf`, `demo.vim`: styling used only for the recording
- `poster.png`: the README's preview image, linked to the player. GitHub won't show
  asciinema.org's SVG preview (its image proxy rejects that response), so the poster is kept
  here. `record.sh` writes a fresh one to `out/poster.png`: check it, then copy it here
  (`POSTER_AT=<seconds>` picks the frame)
- `out/`: the outputs (gitignored; the GIF and MP4 are a few MB)

Tweak `COLS`, `ROWS` and `EDITOR_COLS` in the environment to change the frame size. To view the
cast locally: `asciinema play promo/out/bloodlings-promo.cast`. The published recording is at
https://asciinema.org/a/3HQGaMfA6K0ZYjsr; upload a new take with
`asciinema upload promo/out/bloodlings-promo.cast`.
