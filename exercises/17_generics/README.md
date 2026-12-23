# Generics and traits

Some code doesn't care what type it works on: picking one of two values, counting matches, a stack
of anything. A **generic** function or struct takes a type parameter, written `<T>`, and the
compiler fills in `T` from each call. Blood checks the code once for every possible `T`, so a
generic function can only do what works for *every* type, unless you ask for more with a bound.

```blood
fn first_of_two<T>(move a: T, move b: T) -> T { a }

struct Pair<T> { left: T, right: T }

fn Pair.swap<T>(move p: Pair<T>) -> Pair<T> {
    Pair { left: p.right, right: p.left }
}
```

A **trait** is a list of functions a type can implement. A **bound** such as `T: Eq` or
`T: Area` limits a generic function to types that implement the trait, and lets the function use
what the trait offers. A trait function may have a default body that implementers get for free.

```blood
trait Area {
    fn area(s: Self) -> u64;
    fn double_area(s: Self) -> u64 { Area.area(s) * 2 }   // default body
}

struct Square { side: u64 }

impl Area for Square {
    fn area(s: Square) -> u64 { s.side * s.side }
}

fn total<T: Area>(a: T, b: T) -> u64 { a.area() + b.area() }
```

For common traits you don't write the `impl` yourself: `@derive(Eq, Ord)` above a struct or enum
writes it for you (every field's type needs the trait too). `Eq` gives `==`, `Ord` gives ordering
and `sort()`, and `Copy` makes values copy instead of move.

```blood
@derive(Eq, Ord)
struct Version { major: u64, minor: u64 }
```

## Errors you will meet

- `type_mismatch`: a value of one type where another is needed, for example a number passed to a
  function that only takes text. It is also the error for an `impl` that leaves out a required
  trait function.
- `trait_impl`: a type doesn't implement a trait that a bound, an operator like `==`, or a
  call like `sort()` needs. Add a bound, an `impl` or an `@derive`.

## Further reading

- `blood guide language`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- https://bloodletter.vibes.dev/ (lessons on generics and derived traits)
