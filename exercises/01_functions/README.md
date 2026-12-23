# Functions

Functions are how you name a piece of work and reuse it. A Blood function says what it needs
(its parameters) and what it gives back (its return type), and the compiler checks both at every
call. This module covers writing, calling and returning from functions.

## The last expression is the result

The value of a function is its last expression. Leave off the semicolon and the `return`.

```blood
pub fn double(n: u64) -> u64 {
    n * 2
}
```

A `let` is a statement. It names a value but is not one, so a body that ends with a `let` returns
nothing.

## Calling functions and constants

Call a function with its name and one argument for every parameter. A `const` is a named value
that never changes.

```blood
pub const WHEEL_COUNT: u64 = 4

pub fn wheels(cars: u64) -> u64 {
    cars * WHEEL_COUNT
}
```

## Returning early

`return` ends the function straight away. Use it to handle special cases first.

```blood
pub fn discount(age: u64) -> u64 {
    if age >= 65 {
        return 20
    }
    0
}
```

## Errors you will meet

- `type_mismatch`: a value has a different type than expected, for example a body that ends in a
  `let` where a `u64` is needed.
- `argument_arity_mismatch`: a call has too many or too few arguments.
- `unbound_name`: you used a name that doesn't exist, for example a function you haven't written.

## Further reading

- `blood guide language`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The Functions lesson on https://bloodletter.vibes.dev/
