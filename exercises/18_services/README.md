# Services

Real programs talk to the outside world: they read the clock, roll dice, open files. In Blood
each of these things is a **service**: a named list of functions with no body. A function that
uses a service must say so with `needs`, and the code that runs it chooses a **layer** that
supplies the service. The compiler checks all of this, so you can always see what a function
depends on by reading its signature.

This is also what makes Blood code easy to test. A test can swap the real clock for a fixed one,
or the real file system for one in memory, without changing the function under test.

## Services and `needs`

```blood
pub service Clock { fn hour() -> u64 }

pub fn greeting() -> str needs { Clock } {
    if Clock.hour() < 12 { "Good morning" } else { "Hello" }
}
```

## Layers and `provide`

A layer implements a service. It can take parameters. `provide { Layer } { ... }` runs a block
with that layer in place.

```blood
layer At(h: u64): Clock { fn hour() -> u64 { h } }

test "morning" {
    provide { At(8) } { assert greeting() == "Good morning" }
}
```

## Layers that need other services

A layer can use other services. It lists them with `needs`, and the `provide` block supplies
all of them:

```blood
pub service Greeter { fn greet(name: str) -> str }

pub layer Greeter.Timed: Greeter needs { Clock } {
    fn greet(name: str) -> str {
        if Clock.hour() < 12 { "Good morning $name" } else { "Good afternoon $name" }
    }
}

test "afternoon" {
    provide { At(15), Greeter.Timed } { assert Greeter.greet("Ada") == "Good afternoon Ada" }
}
```

A service can also name a default layer (`service Greeter default Greeter.Plain { ... }`),
which real programs use when nobody provides one. Tests always write the layer they want.

## Standard services in tests

Blood's own services, like the file system `std.sys.Fs`, are swapped the same way.
`std.sys.Fs.Empty` is a file system with no files, and `std.sys.Clock.Fixed` is a clock
that doesn't move. Tests never touch real files.

```blood
pub fn first_line() -> str needs { std.sys.Fs } {
    std.sys.Fs.read_text("notes.txt") ?? "no notes"
}

test "no notes yet" {
    provide { std.sys.Fs.Empty } { assert first_line() == "no notes" }
}
```

## Errors you will meet

- `service_wiring`: a function uses a service that nothing declared (`needs`) or provided (`provide`).

## Further reading

- `blood guide effects`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The "Services" lessons on https://bloodletter.vibes.dev/
