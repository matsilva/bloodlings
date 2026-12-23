# Structs

A struct groups related values under one name. Each value is a field with a name and a type. Almost
everything you model in Blood, such as an order, a lamp or a point on a map, starts as a struct.

In this module you build structs, give fields defaults, copy a struct with a change, attach methods
to a type, and pass a struct to a function that changes it. You also meet tuples, a quick way to
return a few values without naming a type.

## Literals and defaults

A literal gives every field a value. A field with a default may be left out. `..old` copies the
remaining fields from another value (use `old.clone()` when `old` is only borrowed).

```blood
namespace exercise

pub struct Line {
    pub sku: str
    pub qty: u64 = 1
}

test "defaults and updates" {
    let line = Line { sku: "tea" }
    assert line.qty == 1
    let more = Line { qty: 6, ..line.clone() }
    assert more.sku == "tea"
    assert more.qty == 6
}
```

## Methods

A method is a function named `Type.name`. If its first parameter has that type, call it with a dot.
A function that makes a value of the type is usually called `new` (or `from_...`). A parameter
marked `mut` can be changed by the function.

```blood
namespace exercise

pub struct Counter {
    pub count: u64
}

pub fn Counter.new() -> Counter {
    Counter { count: 0 }
}

pub fn Counter.bump(mut c: Counter) {
    c.count += 1
}

test "methods" {
    let c = Counter.new()
    c.bump()
    assert c.count == 1
}
```

## Tuples

A tuple holds a few values in order. Read them with `.0` and `.1`, or take them apart with `let`.

```blood
namespace exercise

pub fn swap(pair: (u64, u64)) -> (u64, u64) {
    let (a, b) = pair
    (b, a)
}

test "tuples" {
    let p = swap((1, 2))
    assert p.0 == 2
    assert p.1 == 1
}
```

## Errors you will meet

- `missing_struct_field`: a struct literal left out a field that has no default.
- `dot_call`: you used `value.name()` but no function `Type.name` exists for that value's type.
- `cannot_mutate_immutable_borrow`: the function changes a parameter that isn't marked `mut`.

## Further reading

- `blood guide language`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The Structs and Methods lessons on https://bloodletter.vibes.dev/
