# Final project

Congratulations: you have reached the end of the course. You started with a function that
returns `false` and you now know enough Blood to build real programs: values and types,
ownership, failures in signatures, services and layers, tests and contracts, concurrency, bytes
and the standard library.

The two exercises here are small, but they are *yours*: instead of fixing a line, you write the
body from nothing. The starting code uses typed holes, written `?1: Type`. A hole is a promise to
fill in later. The compiler refuses it with `typed_hole`, and its report names the type the hole
needs and the local names you can use. Replace each hole with real code.

## What the project draws on

- **Structs and enums** (`07_structs`, `08_enums`): `Tx` is an enum, `Overdrawn` a struct.
- **Loops and matching** (`04_loops`, `08_enums`): go through a list and match on each item.
- **Failures** (`15_failures`): `fails { Overdrawn }` and `fail Overdrawn { ... }`.
- **Ownership and lists** (`10_ownership`, `12_vecs`): reading a `Vec` without moving things out.
- **Services and layers** (`18_services`): `Rates` is a service and `FlatFee` a layer.
- **Tests** (`19_testing`): the tests provide different layers to see different fees.

Part 1 is a function. Part 2 adds a service so the fee can change without changing `settle`.

## A typed hole, in a small example

```blood
namespace exercise

pub fn double(n: u64) -> u64 {
    n * 2
}

test "doubles" {
    assert double(21) == 42
}
```

Replace the body with `?1: u64` and `blood check` answers with `typed_hole`: a `u64` is expected
and `n` is in scope. That is your outline for the real code.

## What next?

- Read `blood guide`: it lists every topic. Start with `blood guide language` and `blood guide effects`.
- Make a project of your own: `blood new hello && cd hello && blood test && blood run`.
- Read Blood's examples and the docs: https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- Practice more with the lessons at https://bloodletter.vibes.dev/, the course Bloodlings is adapted from.
- Change an exercise. Break it in a new way, then fix it. Writing tests for your own idea is the
  best practice there is.

Thank you for learning Blood with Bloodlings.
