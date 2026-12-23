# Writing Bloodlings exercises

This is the contract every exercise follows. `./bloodlings verify` enforces the mechanical parts;
the rest is taste, and it matters just as much.

## Layout

```text
exercises/NN_topic/
  README.md        what the module teaches, with short examples and links
  info.toml        the exercises in order, how each starter fails, and hints
  name.blood       one file per exercise: what the learner edits
solutions/NN_topic/
  name.blood       the same file, fixed
```

`info.toml` is a small subset of TOML that the runner reads itself:

```toml
title = "Functions"

[[exercises]]
name = "functions1"
expect = "type_mismatch"
hint = '''
The last expression in a body is its value...
'''
```

- `name`: lowercase letters, digits and `_`, unique in the whole course. Rustlings style:
  `topic1`, `topic2`, ... (`functions1`, `functions2`).
- `expect`: how the **starting** file must fail.
  - `"test"`: it compiles, and at least one test fails (a failed `assert`, a trap such as
    `integer_overflow` or `bounds_check`, a broken contract).
  - an error name such as `"type_mismatch"`: `blood check` refuses it with **exactly one** distinct
    error name, and it's this one. See `blood guide` and
    `~/.blood/toolchains/v0.0.19/share/skill/references/errors.md` for every name.
- `hint`: a `'''` literal string (no escapes, can't contain `'''`). 2–6 lines. Nudge first: say
  where to look and which idea applies; show at most a fragment of syntax, never the full answer.

## An exercise file

```blood
// functions1.blood
//
// <2–8 lines: the idea in plain words, the task, and anything the learner needs
// that the module README doesn't say. Name the concept; point at the line to fix.>

namespace exercise

/// Doc comment saying what the function is for.
pub fn seconds(minutes: u64) -> u64 {
    let total = minutes * 60
}

// ---- Tests: don't change anything below this line. ----

test "a minute has 60 seconds" {
    assert seconds(1) == 60
    assert seconds(90) == 5400
}
```

Rules:

1. First line is `// NAME.blood`, then a comment block explaining the task.
2. `namespace exercise` (always that name; each exercise is compiled alone).
3. Learner code goes above the marker line, which must be **exactly**
   `// ---- Tests: don't change anything below this line. ----`
4. Below the marker: at least one `test "..." { }`. Everything from the marker to the end of the
   file must be **byte-identical** in the exercise and its solution (verify checks this). Put any
   helper the learner must not change below the marker too.
5. The solution file is the exercise file with the fix applied, **nothing else changed**: same
   comments, same tests. Keep the diff minimal and obvious.
6. Each exercise teaches **one** idea. The starting code should fail *because of* that idea, and it
   should be hard to pass without using it. Tests should cover edge cases so a hack doesn't pass
   (e.g. test `0`, boundaries, more than one input).
7. Starters that fail at run time must not loop forever or allocate without bound. Each test runs
   in Blood's VM engine with a 10 second limit.
8. Exercises run with `caps: []`: no real files, network, processes, environment or C. Services in
   tests use stand-in layers that the VM can run: your own layers, `std.sys.Fs.Empty`,
   `std.sys.Clock.Fixed` and `std.tasks.Tasks.Deterministic`. (`std.sys.MemFs` needs native
   execution in 0.0.19, so the VM refuses it.)
9. Tests run in the VM (`blood test --engine vm`). A few std functions need native execution and
   are refused there with `host effects require native execution` (for example `std.path.join`
   and `std.sys.MemFs`). Avoid them.
10. Write idiomatic Blood (see `share/skill/SKILL.md` "Write this" table): `pub` on items, no
    `let mut`, `.Some(x)`/`.None`, `x.to_u64()`, `"$name ${expr}"`, closures `{ x => ... }`, no
    semicolons, one statement per line.
11. Plain, friendly English. Short sentences. Use concrete, everyday scenarios (shops, games,
    trains, recipes), not `foo`/`bar`. Don't use the words "simply", "just", or "obviously".
12. Use `.blood` code fences labelled `blood` in READMEs.

## Module README

`# Title`, then: what the module teaches and why it matters in Blood (2–4 short paragraphs), short
code examples for each idea (each one should compile), the compiler errors the learner will meet
in this module with one line each on what they mean, and "Further reading" links:

- `blood guide` topics (`blood guide language`, `blood guide effects`, `blood guide testing`, ...)
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The matching lesson on https://bloodletter.vibes.dev/

## Checking your work

```sh
./bloodlings verify 01_functions          # one module
./bloodlings verify functions3 --show     # one exercise, and print what the learner sees
./bloodlings verify                       # everything
```

`verify` copies each starter and each solution into its own package under `.bloodlings/verify/`,
runs `blood check` and `blood test --engine vm`, and checks the outcome against `expect`. It also
checks that the README exists, both files have the marker, the locked tests are identical and the
solution differs from the starter.

To look at an exercise by hand:

```sh
mkdir -p /tmp/try && cd /tmp/try
printf 'Package { name: "exercise", caps: [], test_caps: [] }\n' > package.blood
cp ~/path/to/bloodlings/exercises/01_functions/functions1.blood .
blood check && blood test --engine vm
```

## References

- `blood guide`, `blood guide list`, `blood guide std`, `blood guide <topic>`
- `~/.blood/toolchains/v0.0.19/share/skill/` — `SKILL.md`, `references/language.md`,
  `references/errors.md`, `references/traps.md`, `std.sig` (every std signature; grep it)
- Bloodletter's lessons (MIT), the course this one is adapted from:
  https://github.com/aewing/bloodletter/tree/main/pkg/lessons/src
