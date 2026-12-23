# Quiz 1

This quiz combines everything so far:

- `01_functions`: writing a function and returning its last expression
- `02_numbers`: integer arithmetic, division and remainders
- `03_if`: choosing between values with `if`
- `04_loops`: repeating work (you may not need a loop here, but a helper may)
- `05_text`: building strings with `$name`, `${expr}` and `$$`

If a step feels shaky, go back and review that module first. Its README has short examples.

## How this one differs

The starter is not broken code. It is a **typed hole**: `?1: str` marks a gap where you write the
body. Blood refuses to build a file with a hole, and its report names the type the hole needs and
the local names you can use. Read it, then write the function.

```blood
pub fn double(n: u64) -> u64 {
    ?1: u64
}
```

You can add helper functions above the tests, and splitting a job into small functions is a good
idea.

## Errors you will meet

- `typed_hole`: a `?N: Type` is still in the code. Replace it with a real expression of that type.

## Further reading

- `blood guide language`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
