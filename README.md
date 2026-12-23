# Bloodlings 🩸

Small exercises to get you used to reading and writing [Blood](https://github.com/anomalyco/blood),
a fast systems language with ownership checked at compile time, failures listed in function
signatures, services you can swap in tests, and structured concurrency.

Bloodlings is a [Rustlings](https://github.com/rust-lang/rustlings)-style course: **117 exercises
in 24 modules**, from "what is a function" to services, concurrency and binary data. Every
exercise is a small Blood file that doesn't compile or doesn't pass its tests yet. You fix it,
the real Blood compiler checks it, and you move on. The course runner is itself written in Blood.

It is adapted from [Bloodletter](https://bloodletter.vibes.dev/), the in-browser Blood course
([source](https://github.com/aewing/bloodletter)), and follows its rule: **no exercise reaches you
until its solution passes and its starting code fails the way it is meant to.**

> [!NOTE]
> Blood is early pre-alpha and changes often. This course is pinned to **Blood 0.0.19**.

## Getting started

### 1. Install Blood

You need macOS 15+ on Apple Silicon, or Linux on x86-64 (Haswell/Zen or newer) or arm64, with
Clang 16+ installed.

```sh
curl -fsSLO https://github.com/anomalyco/blood/raw/HEAD/tools/install/install.sh
sh install.sh --version 0.0.19
export PATH="$HOME/.blood/bin:$PATH"   # add this line to your shell profile too
blood --version                         # blood 0.0.19 (...)
```

The installer checks SHA-256 sums and puts everything under `~/.blood`. See
[Blood's README](https://github.com/anomalyco/blood#get-started) for details.

### 2. Get the course

```sh
git clone https://github.com/matsilva/bloodlings
cd bloodlings
```

### 3. Start

```sh
./bloodlings
```

The first run builds the runner, which takes a few seconds. Then **watch mode** opens on the
first exercise. Open that file in your editor, fix it and save: the runner compiles it and runs
its tests every time you save.

```text
[access] rejected use_after_move: use of moved value `letter` (moved at expr 3) ...
  --> exercises/10_ownership/ownership3.blood:21:18
   |
21 |     "posted to ${letter.to}"

✗ ownership3 doesn't compile yet (use_after_move).

  ┃ use_after_move · a value used after it was moved
  ┃ Fix: move it once, or copy before the move

Progress ▕▊░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░▏ 2/117 (1%)
Module   Ownership ●●◉○○○○○○○○○ 2/12
Current  exercises/10_ownership/ownership3.blood ✗ in 0.3s
h:hint / l:list / c:check all / x:reset / q:quit ?
```

When an exercise passes, press `n` to go to the next one. Your progress is saved in
`.bloodlings-state.txt`, so you can quit at any time and pick up where you left off.

What the screen shows:

- **Blood's report, then a field-guide card.** Every Blood error has a name, and the card under
  the report says, in Blood's own words, when that error is raised and how to fix it. The table
  comes from the toolchain's list of diagnostics.
- **Typed holes explained.** The quizzes start from a hole such as `?1: str`. When Blood stops
  there, the card shows the type it wants and every name in scope that you could use:

  ```text
    ┃ typed_hole · Blood wants a value of type str here
    ┃ In scope: item: str, unit_cents: u64, qty: u64
  ```

- **A vial that fills** as you finish exercises, drawn to an eighth of a cell, and one pip per
  exercise in the current module: `●` done, `◉` where you are, `○` still to do. Finishing a
  module's last exercise says so.
- **How long Blood took** for each run, and a `◐ Blood is checking...` note while it works.
- **The terminal's title** shows the current exercise and `✓` or `✗`, so you can see the result
  from your editor. Your old title comes back when you quit.

Colors use Blood's crimson on terminals with 256 colors (`COLORTERM` set, or a `TERM` ending in
`256color`) and plain red elsewhere. Set `NO_COLOR=1` for no colors at all. `check` draws a live
progress bar only when its output is a terminal, so logs and CI output stay clean.

## Watch mode keys

| Key | What it does |
|---|---|
| `n` | Next exercise (once the current one passes) |
| `h` | Show or hide the hint |
| `l` | List all exercises; move with `↑`/`↓` or `j`/`k`, press `Enter` to continue at one |
| `c` | Check every exercise and update your progress |
| `x` | Reset the current exercise to its starting code |
| `r` | Run the current exercise again |
| `q` | Quit |

## Commands

```text
./bloodlings               watch mode
./bloodlings list          every exercise and your progress
./bloodlings run [NAME]    run an exercise once (the current one by default)
./bloodlings hint [NAME]   show a hint
./bloodlings reset NAME    put back an exercise's starting code (uses git)
./bloodlings check         run every exercise and record which ones are done
./bloodlings help          all commands
```

## How an exercise works

```blood
// functions1.blood
//
// A function body is a block, and the last expression in the block is the value
// the function returns...

namespace exercise

/// How many seconds there are in `minutes`.
pub fn seconds(minutes: u64) -> u64 {
    let total = minutes * 60
}

// ---- Tests: don't change anything below this line. ----

test "a minute has 60 seconds" {
    assert seconds(1) == 60
    assert seconds(0) == 0
    assert seconds(90) == 5400
}
```

- The comment at the top explains the idea and the task.
- Your code goes above the marker line. The tests below it define "done"; read them, they tell
  you exactly what the code must do.
- Every Blood error has a name (`type_mismatch`, `use_after_move`, ...). The runner shows the
  compiler's report with the file, line and column, so you can jump straight to the problem.
- Each module folder has a `README.md` that teaches its ideas with short examples. Read it before
  you start the module.
- Stuck? Press `h`. Still stuck? Every exercise has a worked solution in `solutions/`, and the
  runner points you to it once you've passed, so you can compare.

Exercises run in a sandbox of sorts: each one is compiled as its own package with no
capabilities, so the compiler refuses code that uses real files, the network, processes or C, and
tests that run too long are stopped.

## What you'll learn

| # | Module | Exercises | What it covers |
|---|---|---:|---|
| 00 | Introduction | 2 | The workflow; reading a compiler report |
| 01 | Functions | 5 | Parameters, return values, `return`, constants |
| 02 | Numbers | 6 | `u8`…`u64`, `i64`, `f64`, conversions, overflow traps |
| 03 | Conditions | 4 | `if` as an expression, `else if`, `&&` `\|\|` `!` |
| 04 | Loops | 6 | Ranges, `for`, `while`, `loop` with state, `break` values, `for … else` |
| 05 | Text | 5 | Interpolation, `push`, bytes vs characters, `split`/`trim`/`join` |
| 06 | Quiz 1 | 1 | A till receipt |
| 07 | Structs | 6 | Fields, defaults, update syntax, methods, `mut` receivers, tuples |
| 08 | Enums and matching | 6 | Variants with data, exhaustive `match`, guards, `is` patterns |
| 09 | Optional values | 5 | `Option`, `??`, `if … is .Some(v)`, `let … else`, `?` |
| 10 | Ownership | 12 | Borrows, `mut`, `move`, `clone`, `Copy`, views, linear types |
| 11 | Quiz 2 | 1 | A library desk |
| 12 | Lists | 6 | `Vec`, safe indexing, in-place edits, comprehensions, sorting, slices |
| 13 | Closures | 4 | Passing closures, closure types, second-class closures, captures |
| 14 | Maps and sets | 5 | `Map`, `Set`, counting, iterating, word frequencies |
| 15 | Handling failures | 8 | `fails`, `fail`, `?`, `??`, `catch`, `try`, error enums, `defer` |
| 16 | Quiz 3 | 1 | Tallying an order sheet |
| 17 | Generics and traits | 6 | Generic functions and structs, bounds, traits, derives, default methods |
| 18 | Services | 6 | `needs`, layers, `provide`, layers with parameters, std stand-ins, layers that need services |
| 19 | Tests and contracts | 6 | Tests, `requires`, `ensures`, refined types, `@budget`, property tests |
| 20 | Concurrency | 4 | `all`, `par_map`, `fork` and joining, `race` |
| 21 | Bytes and slices | 4 | UTF-8 decoding, byte slices, binary headers, `Bytes` |
| 22 | Standard library | 6 | Parsing, JSON encode/decode, JSON documents, durations |
| 23 | Final project | 2 | A bank ledger with failures, services and layers |

## Troubleshooting

- **`Bloodlings needs the Blood compiler`**: install Blood (step 1) and make sure
  `~/.blood/bin` is on your `PATH`. You can also point Bloodlings at a compiler with
  `BLOODLINGS_BLOOD=/path/to/blood ./bloodlings`.
- **`Building the runner failed`**: Blood needs Clang 16+ to build native programs; check
  `clang --version`. Exercises themselves run in Blood's own VM and don't need Clang.
- **Watch mode needs a terminal**: run `./bloodlings` in a real terminal. In other places (CI,
  editors' output panes), use `./bloodlings run`.
- **Colors**: set `NO_COLOR=1` to turn them off.
- **Start over**: delete `.bloodlings-state.txt`. Reset one exercise with
  `./bloodlings reset NAME` (or `x` in watch mode).

## For course authors

```sh
./bloodlings verify                  # every exercise
./bloodlings verify 10_ownership     # one module
./bloodlings verify --show 10_ownership   # also print what the learner sees
```

`verify` copies every starter and solution into its own package, compiles and tests them, and
checks that each starter fails the way its `info.toml` says (a failing test, or exactly one named
compiler error), that each solution passes, and that the locked tests below the marker are
identical in both. CI runs it on every push. See [docs/AUTHORING.md](docs/AUTHORING.md) for the
exercise format and [docs/CURRICULUM.md](docs/CURRICULUM.md) for the design of every exercise.

The runner lives in [`runner/`](runner): a Blood package with its own unit tests
(`cd runner && blood test`). Its field guide of errors, `runner/src/field_guide.blood`, is
generated from the toolchain's `errors.md`: run `sh tools/gen-field-guide.sh` after upgrading
Blood.

## Credits

- [Blood](https://github.com/anomalyco/blood) by Anomaly, MIT license.
- [Bloodletter](https://github.com/aewing/bloodletter) by its contributors, MIT license. The
  curriculum's order, many of its ideas and several exercises are adapted from its lessons.
- [Rustlings](https://github.com/rust-lang/rustlings), whose format and watch mode this course
  borrows.

## License

[MIT](LICENSE)
