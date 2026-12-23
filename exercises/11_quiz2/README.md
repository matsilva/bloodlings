# Quiz 2: structs, enums, options, ownership

A check-up before the next topics. It combines four earlier modules:

- `07_structs`: reading and changing struct fields, `Library` and `Book`.
- `08_enums`: a `match` over the two kinds of `Request`.
- `09_options`: answering with `.Some(n)` or `.None`.
- `10_ownership`: `lib` is a `mut` parameter, so the function may change the books on the shelf,
  and a loop over `mut lib.books` edits each book in place.

The starting file contains a **typed hole**, `?1: Option<u64>`. A hole is Blood's way of saying
"something goes here, and it must have this type". The compiler refuses the file and prints a
`typed_hole` report with the type it expects and the local names in scope (`lib` and `req`).
Replace the hole with real code, and the report goes away.

```text
[check] rejected typed_hole: $h0 : std.Option<u64>
  mut lib : exercise.Library
  borrow req : exercise.Request
```

You can also use `?` holes on your own whenever you're unsure what to write next: they turn
"what do I need here?" into a question the compiler answers.

## Errors you may meet

| Error | Meaning |
| --- | --- |
| `typed_hole` | A `?` hole is still in the code. The report lists the expected type and what is in scope. |
| `cannot_mutate_immutable_borrow` | You changed a value through a parameter that isn't `mut`. |
| `type_mismatch` | An arm or branch returns the wrong type, such as `u64` where `Option<u64>` is wanted. |
| `non_exhaustive_match` | A `match` doesn't cover every variant of the enum. |

## Further reading

- `blood guide language`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- https://bloodletter.vibes.dev/
