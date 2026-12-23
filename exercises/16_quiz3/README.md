# Quiz 3

This quiz combines the last four modules:

- `12_vecs`: lists, `for` loops and building a result step by step
- `13_closures`: small functions and `{ x => ... }` closures (handy, though not required here)
- `14_maps`: `Map`, `insert` and reading a value back with a default
- `15_failures`: `fails { .. }`, `fail`, `try { .. } catch { .. }` and `??`

If a step feels shaky, go back and review that module first. Its README has short examples.

## How this one differs

The starter is not broken code. It is a **typed hole**: `?1: Map<str, u64>` marks a gap where you
write the body. Blood refuses to build a file with a hole, and its report names the type the hole
needs and the local names you can use (here: `sheet`). Read it, then write the function.

```blood
pub fn double(n: u64) -> u64 {
    ?1: u64
}
```

You can add helper functions above the tests, and splitting a job into small functions is a good
idea.

## Errors you will meet

- `typed_hole`: a `?N: Type` is still in the code. Replace it with a real expression of that type.
- `unhandled_failure`: you called something that can fail without `?`, `??` or a `catch`.

## Further reading

- `blood guide language`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
