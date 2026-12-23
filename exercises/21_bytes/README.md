# Bytes and slices

Below text and numbers there are bytes. Files, networks and binary formats all hand you a
sequence of `u8` values, and you have to make sense of them. Blood has a type for a read-only view
of bytes, `[u8]`, a growing buffer, `std.bytes.Bytes`, and a `Reader` that decodes numbers.

These tools are safe: reading past the end of data gives `.None`, and invalid text gives a failure
instead of garbage. But slicing past the end stops the program, so you check lengths yourself.

## Bytes and text

A `str` is valid UTF-8. Turning bytes into a `str` can fail, so you handle `std.Malformed`.
Going the other way always works.

```blood
namespace exercise

pub fn show(data: [u8]) -> str {
    std.bytes.to_str(data) ?? "(not text)"
}

test "bytes and text" {
    assert show(b"tea") == "tea"
    assert std.bytes.of_str("tea").len() == 3
    let broken: Vec<u8> = [104, 255]
    assert show(broken) == "(not text)"
}
```

## Slices

`data[2..5]` is a view of positions 2, 3 and 4. `data[1..]` is everything after the first item.
A parameter of type `[u8]` accepts a slice (or a whole `Vec<u8>`).

```blood
namespace exercise

pub fn sum(data: [u8]) -> u64 {
    let total: u64 = 0
    for b in data {
        total += b.to_u64()
    }
    total
}

test "sums the middle two" {
    let data: Vec<u8> = [9, 1, 2, 9]
    assert sum(data[1..3]) == 3
}
```

## Reading binary data

`std.bytes.Reader` reads numbers one after another and remembers its position. `u8()` reads one
byte. `u16_be()` reads two bytes, high byte first (big-endian), and `u16_le()` low byte first
(little-endian). Each returns an `Option`.

```blood
namespace exercise

pub fn first_number(data: [u8]) -> u64 {
    let r = std.bytes.Reader.new(data)
    let .Some(n) = r.u16_be() else {
        return 0
    }
    n.to_u64()
}

test "high byte first" {
    let data: Vec<u8> = [1, 0]
    assert first_number(data) == 256
}
```

## Building bytes

`std.bytes.Bytes` is a buffer you push into. `into_vec` gives you the bytes when you are done.

```blood
namespace exercise

pub fn pair(a: u8, b: u8) -> Vec<u8> {
    let out = std.bytes.Bytes.new()
    out.push_byte(a)
    out.push_byte(b)
    out.into_vec()
}

test "builds bytes" {
    let p = pair(1, 2)
    assert p.len() == 2
    assert p[1] == 2
}
```

## Errors you will meet

- `unhandled_failure`: a call can fail (for example with `std.Malformed`) and you neither handled it
  nor listed it in `fails`.
- `bounds_check` (at run time): a slice or index went past the end of the data.

## Further reading

- `blood guide bytes`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The Bytes lesson on https://bloodletter.vibes.dev/
