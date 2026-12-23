# Loops

Programs repeat things: add up a till roll, search a list, count digits. Blood has four ways to
repeat, and each one fits a different shape of problem. Use `for` when you know what you are going
through, `while` when you repeat until a condition changes, and `loop` when you keep going until you
find something.

## `for` and ranges

`for i in 1..4` visits 1, 2 and 3: the end of `a..b` is left out. Write `a..=b` to include `b`.
`for x in list` visits each item of a list. Local variables are mutable, so `total += x` works
without any `mut` keyword (a function's *parameters* are read-only; copy one into a `let` first).

```blood
pub fn double_all(xs: Vec<u64>) -> u64 {
    let total: u64 = 0
    for x in xs {
        total += x * 2
    }
    total
}
```

## `while`

`while cond { ... }` repeats while the condition is true. `return` leaves the whole function early.

```blood
pub fn halvings(n: u64) -> u64 {
    let rest = n
    let steps: u64 = 0
    while rest > 1 {
        rest = rest / 2
        steps += 1
    }
    steps
}
```

## `loop`, `break` and state

`loop { ... }` runs until a `break`. A `loop` can also hold typed state. `continue(...)` starts the
next round with new values (one for each state, in order), and `break value` ends the loop with a
result.

```blood
pub fn power_of_two(k: u64) -> u64 {
    loop (i: u64 = 0, acc: u64 = 1) {
        if i == k {
            break acc
        }
        continue(i + 1, acc * 2)
    }
}
```

## `for` as a value

A `for` loop can give back a value with `break value`. Because the loop might end without a
`break`, such a loop needs an `else { ... }` that provides the value for that case.

```blood
pub fn first_big(xs: Vec<u64>) -> u64 {
    for x in xs {
        if x > 100 {
            break x
        }
    } else {
        0
    }
}
```

## Errors you will meet

- `loop_arity_mismatch`: a `continue(...)` passes a different number of values than the loop's state.
- `for_break_value_without_else`: a `for` gives a value with `break`, but has no `else` for the case where nothing breaks.

## Further reading

- `blood guide language`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The "Loops and ranges" lesson on https://bloodletter.vibes.dev/
