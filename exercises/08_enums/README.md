# Enums and matching

An enum is a type with a fixed set of possible values, called variants. A value is always exactly
one of them: a light is red, yellow or green, never something else. Variants can carry data, so an
enum can say "a circle with a radius" or "a square with a side" in one type.

You use an enum with `match`. Blood checks that you handled every variant, so when you add a new
one later, the compiler points at each place that needs an update. That is one of the biggest
reasons to prefer enums over loose strings or numbers.

## Variants and match

```blood
namespace exercise

pub enum Shape {
    Circle { r: u64 }
    Square(u64)
    Empty
}

pub fn width(s: Shape) -> u64 {
    match s {
        .Circle { r } => r * 2
        .Square(side) => side
        .Empty => 0
    }
}

test "widths of each shape" {
    assert width(.Circle { r: 5 }) == 10
    assert width(.Square(3)) == 3
    assert width(.Empty) == 0
}
```

## Guards, wildcards and `is`

The first branch that fits wins, so order matters. `_` fits anything and goes last. A guard adds
a condition. `x is .Variant` is a quick yes/no check, and `|` allows several variants.

```blood
namespace exercise

pub enum Day {
    Sat
    Sun
    Mon
}

pub fn grade(n: u64) -> str {
    match n {
        x if x >= 90 => "A"
        x if x >= 50 => "B"
        _ => "C"
    }
}

pub fn rest(d: Day) -> bool {
    d is .Sat | .Sun
}

test "guards and is" {
    assert grade(95) == "A"
    assert grade(60) == "B"
    assert grade(1) == "C"
    assert rest(.Sun)
    assert !rest(.Mon)
}
```

## Errors you will meet

- `non_exhaustive_match`: a `match` doesn't cover every variant. The report names the missing one.
- `unreachable_match_arm`: a branch can never run because an earlier one already fits everything it would.

## Further reading

- `blood guide language`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The Enums and Matching lessons on https://bloodletter.vibes.dev/
