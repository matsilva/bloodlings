# Text

Blood's text type is `str`. Text is UTF-8: every character is stored as one or more bytes. This
module covers the everyday jobs: building text, counting it and cleaning it up.

## Interpolation

Inside double quotes, `$name` inserts a variable and `${expr}` inserts the value of any expression.
Write `$$` for a literal dollar sign. There is no `+` for strings.

```blood
pub fn label(item: str, qty: u64) -> str {
    "${qty + 1} x $item costs $$5"
}
```

## Building with `push`

A text held in a `let` can grow: `line.push("more")` adds to the end.

```blood
pub fn stars(n: u64) -> str {
    let line = ""
    for i in 0..n {
        line.push("*")
    }
    line
}
```

## Bytes and characters

`s.len()` is the number of bytes. `s.chars()` goes through the characters one by one, so counting
them gives what a person sees.

```blood
pub fn letters(s: str) -> u64 {
    let n: u64 = 0
    for c in s.chars() {
        n += 1
    }
    n
}
```

## Splitting, trimming and joining

`s.split(",")` returns a list of pieces, `piece.trim()` cuts off spaces at both ends,
`piece.is_empty()` tells you if nothing is left, and `std.text.join(list, ", ")` glues a list of
strings together.

```blood
pub fn words(line: str) -> str {
    let kept: Vec<str> = []
    for w in line.split(" ") {
        if !w.is_empty() {
            kept.push(w.clone())
        }
    }
    std.text.join(kept, "-")
}
```

## Errors you will meet

- `invalid_operator`: you used an operator on a type that doesn't have it, such as `+` on two `str`.

## Further reading

- `blood guide std` and `blood guide language`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The "Building text" lesson on https://bloodletter.vibes.dev/
