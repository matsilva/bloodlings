# Tests and contracts

Blood lets you say what your code should do in several ways, and checks every one of them. A
`test` block runs your code and asserts what comes out. A **contract** (`requires`, `ensures`)
is part of a function's signature, so every caller is checked against it. A **refined type**
limits the values a type can hold. A **budget** limits what a function may cost. And a
**property test** tries many random inputs and shrinks a failure to the smallest one.

Together they let you move mistakes from "found by a user" to "refused by the compiler" or
"found by a test, with a small example".

## Tests

```blood
test "a minute has 60 seconds" {
    assert seconds(1) == 60
}
```

A failed `assert` shows both sides of the comparison, like `20 != 30`.

## Contracts

`requires` is a rule for the caller. `ensures { r => ... }` is a promise about the result `r`.

```blood
pub fn share(total: u64, people: u64) -> u64 requires people > 0 {
    total / people
}

pub fn percent(part: u64, whole: u64) -> u64 ensures { r => r <= 100 } {
    if whole == 0 { return 0 }
    if part > whole { return 100 }
    part * 100 / whole
}
```

## Refined types

```blood
pub type Volume = u64 where self <= 11

pub fn quiet(wanted: u64) -> Volume {
    Volume.check(wanted) ?? 0
}
```

`Volume.check(x)` gives an `Option`, so `??` can pick a fallback.

## Budgets

```blood
@budget(max_heap_allocs: 0)
pub fn double(n: u64) -> u64 { n * 2 }
```

A function under this budget may not ask for memory. If it does, the VM stops with `trap 10`.

## Property tests

A test with parameters runs many times. `random.pick(n)` picks a number below `n`.

```blood
test "double is even" (seed: u64, mut random: std.Tape) {
    let n = random.pick(1000)
    assert double(n) % 2 == 0
}
```

## Errors you will meet

- `contract_violation_static`: the compiler proved a call breaks a `requires`, or a body breaks an `ensures`.
- `type_mismatch`: a plain value was used where a refined type is needed.
- A failed test with `ensures_violation`: a promise was broken at run time.

## Further reading

- `blood guide testing`
- `blood guide types`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The "Checking" lessons on https://bloodletter.vibes.dev/
