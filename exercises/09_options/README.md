# Optional values

Blood has no `null`. When a value might be missing, its type says so: `Option<T>` is either
`.Some(value)` or `.None`. You can't use the value until you have dealt with the `.None` case, so
a whole family of "forgot to check" bugs can't happen.

There are three common ways to deal with an `Option`, and one way to pass the problem on to your
caller. This module has one exercise for each.

## A fallback with `??`

`x ?? fallback` is the value inside `x`, or `fallback` if `x` is `.None`.

```blood
namespace exercise

pub fn seats(booked: Option<u64>) -> u64 {
    booked ?? 0
}

test "fallback" {
    assert seats(.Some(4)) == 4
    assert seats(.None) == 0
}
```

## `is` and `let ... else`

`if x is .Some(v) { ... }` runs only when there is a value. `let .Some(v) = x else { ... }` takes
the value out, or runs the `else` block, which must leave the function.

```blood
namespace exercise

pub fn label(seat: Option<u64>) -> str {
    if seat is .Some(n) {
        "seat $n"
    } else {
        "standing"
    }
}

pub fn double(seat: Option<u64>) -> u64 {
    let .Some(n) = seat else {
        return 0
    }
    n * 2
}

test "is and let else" {
    assert label(.Some(4)) == "seat 4"
    assert label(.None) == "standing"
    assert double(.Some(4)) == 8
    assert double(.None) == 0
}
```

## `?` passes it on

In a function that returns an `Option`, `x?` is the value inside, or an immediate `return .None`.

```blood
namespace exercise

pub fn sum(a: Option<u64>, b: Option<u64>) -> Option<u64> {
    .Some(a? + b?)
}

test "question mark" {
    assert sum(.Some(1), .Some(2)) == .Some(3)
    assert sum(.Some(1), .None) == .None
}
```

## Errors you will meet

- `type_mismatch`: often a bare value where an `Option` is expected. Wrap it with `.Some(...)`.
- `refutable_let`: `let .Some(x) = ...` can fail, so it needs an `else` block.

## Further reading

- `blood guide language`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The Optional values lesson on https://bloodletter.vibes.dev/
