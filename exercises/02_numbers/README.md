# Numbers

Blood has integers of several sizes (`u8`, `u16`, `u32`, `u64`, and signed `i8` to `i64`) and
floats (`f64`). The compiler is strict about them: it never changes a number's type unless you ask,
and it never lets a calculation silently wrap around.

## Converting

Use conversion methods to change type.

```blood
pub fn widen(small: u8) -> u64 {
    small.to_u64()
}
```

## Ranges and overflow

Each type has a range: `u8` is 0 to 255, `u16` is 0 to 65535. A literal outside the range is
refused when you compile. A calculation that leaves the range at run time **traps** with
`integer_overflow`. Subtracting below zero from a `u64` is an overflow too, so check first, or use
a signed type.

```blood
pub fn safe_minus(a: u64, b: u64) -> u64 {
    if a >= b { a - b } else { 0 }
}
```

## Signed numbers and floats

`i64` can be negative. `f64` has a fraction, and its literals need a decimal point.

```blood
pub fn half(x: f64) -> f64 {
    x / 2.0
}
```

Floats are rarely exactly equal after a calculation, so tests compare them within a small
difference.

## Errors you will meet

- `type_mismatch`: two number types were mixed, such as `u64 + u8`.
- `literal_out_of_range`: the literal doesn't fit its type, such as `300` in a `u8`.
- `integer_overflow` (a failed test, not a compiler error): arithmetic left the type's range.

## Further reading

- `blood guide language`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The numbers lessons on https://bloodletter.vibes.dev/
