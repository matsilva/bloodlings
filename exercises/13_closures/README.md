# Closures

A closure is a small function without a name. You write it right where you need it, usually as the
last argument of a call. In `{ w => w.len() > 5 }`, `w` is the parameter and everything after
`=>` is the result. Lists use closures to ask questions (`any`, `all`), to keep items (`filter`),
to change items (`map`) and to sort.

A closure can use the variables around it. That is called capturing.

## Calling methods with closures

```blood
test "closures in list methods" {
    let words: Vec<str> = ["tea", "coffee", "milk"]
    assert words.any { w => w.len() > 5 }
    assert !words.all { w => w.len() > 5 }
    let lengths: Vec<u64> = words.map { w => w.len() }
    assert lengths == [3, 6, 4]
}

test "a closure can use a local" {
    let limit: u64 = 3
    let prices: Vec<u64> = [2, 3, 8]
    assert prices.filter { p => p <= limit } == [2, 3]
}
```

## Taking a function as a parameter

The type `u64 -> u64` is a function from `u64` to `u64`. Call it like any function:

```blood
pub fn twice(x: u64, f: u64 -> u64) -> u64 {
    f(f(x))
}

test "passes a closure" {
    assert twice(1) { n => n + 3 } == 7
}
```

## Closures are second-class

You can pass a closure into a call. You can't keep it in a variable, a list or a struct field.
If you need the same closure twice, write it twice, or write a normal `fn`.

## Errors you will meet

- `second_class_closure`: you tried to store a closure in a variable or field. Pass it directly instead.
- `type_mismatch`: the closure's result doesn't have the type the method expects.

## Further reading

- `blood guide language` (the "Closures" section)
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The "Closures" lesson on https://bloodletter.vibes.dev/
