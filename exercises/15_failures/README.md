# Handling failures

Blood has no exceptions. A function that can fail says so in its signature, so the compiler
can check that every caller deals with every failure. A failure is a type of your own, usually
a struct or enum with details about the problem.

You declare, raise, pass on and handle failures:

```blood
struct TooBig { n: u64 }

fn checked(n: u64) -> u64 fails { TooBig } {
    if n > 100 { fail TooBig { n } }
    n
}

fn double(n: u64) -> u64 fails { TooBig } {
    checked(n)? * 2          // `?` passes a failure on to the caller
}

fn safe(n: u64) -> u64 {
    checked(n) ?? 100        // `??` falls back to a default
}

fn describe(n: u64) -> str {
    try { checked(n)?; "fine" } catch {
        TooBig { n } => "too big: $n"   // one branch per failure
    }
}
```

`try call()` turns a call with one failure into a `Result`, and `defer` runs a statement when
the block ends, even if a `?` ends it early:

```blood
fn first_ok(a: str) -> bool {
    let r = try checked(a.len())
    r.is_ok()
}
```

Inside a `test` block no `fails` row is needed: a `?` that sees a failure just fails the test.

## Errors you will meet

- `unhandled_failure`: a call or `fail` raises a failure that isn't in your `fails` row and isn't
  caught. Add it to the row, use `?`, or handle it.
- `non_exhaustive_match`: a `catch` doesn't cover every failure. Add the missing branch.
- `unreachable_catch_arm`: a `catch` branch names a failure the body can't raise.
- `type_mismatch`: for instance `?` on a call that can't fail.

## Further reading

- `blood guide language` and `blood guide effects`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- https://bloodletter.vibes.dev/ (lessons on failures)
