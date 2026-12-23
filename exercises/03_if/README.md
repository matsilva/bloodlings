# Conditions

Programs make choices. In Blood `if` is an expression: it produces a value, so it can be the last
line of a function or the right side of a `let`.

## `if` and `else`

```blood
pub fn smaller(a: u64, b: u64) -> u64 {
    if a < b { a } else { b }
}
```

Because the result must have a value in every case, an `if` that gives a value needs an `else`,
and every branch must have the same type.

## `else if` chains

Conditions are tried from top to bottom, and the first true one wins. Take care at the boundaries:
`>` is "more than", `>=` is "at least".

```blood
pub fn size(cm: u64) -> str {
    if cm >= 200 {
        "huge"
    } else if cm >= 100 {
        "big"
    } else {
        "small"
    }
}
```

## `&&`, `||` and `!`

`&&` is "and", `||` is "or", and `!` flips a `bool`. Use parentheses to make the grouping clear.

```blood
pub fn open(hour: u64, holiday: bool) -> bool {
    (hour >= 9 && hour < 17) && !holiday
}
```

## Errors you will meet

- `type_mismatch`: branches that disagree, or an `if` without an `else` used as a value.

## Further reading

- `blood guide language`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The conditions lesson on https://bloodletter.vibes.dev/
