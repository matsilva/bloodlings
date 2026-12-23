# The standard library

Blood comes with a large standard library: parsing numbers, splitting text, JSON, durations and
more. You write `std.` and the module, and everything works without installing anything. This
module is a tour of the pieces you will use most. `blood guide std` lists the rest, and
`std.sig` in Blood's skill folder has every signature.

## Parsing numbers

`std.num.parse_u64(text)` turns text into a number. It can fail with `std.Malformed` (not a
number) or `std.Overflow` (too big). A function that uses `?` lists the failures it passes on.

```blood
namespace exercise

pub fn double(s: str) -> u64 fails { std.Malformed, std.Overflow } {
    std.num.parse_u64(s)? * 2
}

test "doubles a number" {
    assert double("21")? == 42
    let word: Option<u64> = try double("many")
    assert word.is_none()
}
```

## Splitting text

`text.lines()` gives the lines, `text.split(" ")` the pieces, `text.trim()` removes spaces around.

```blood
namespace exercise

pub fn second_word(line: str) -> str {
    let words = line.split(" ")
    words[1].clone()
}

test "splits" {
    assert second_word("tea 3") == "3"
    assert "a\nb".lines().len() == 2
}
```

## JSON

Put `@derive(std.Json)` above a struct to convert it to and from JSON. A field with a default
(`= 14`) may be missing from the JSON, and so may an `Option` field.

```blood
namespace exercise

@derive(std.Json)
pub struct Pet {
    name: str,
    age: u64 = 1,
}

test "round trip" {
    let pet = std.json.decode<Pet>("{\"name\":\"Rex\"}")?
    assert pet.age == 1
    assert std.json.encode(pet) == "{\"name\":\"Rex\",\"age\":1}"
}
```

To read just a part of a document, use a `std.json.Cursor`:

```blood
namespace exercise

pub fn city(doc: str) -> str fails { std.json.Bad } {
    let start = std.json.Cursor.new(std.bytes.of_str(doc))
    start.field("city")?.field("name")?.as_str()?
}

test "steps inside" {
    assert city("{\"wind\":3,\"city\":{\"name\":\"Oslo\"}}")? == "Oslo"
}
```

## Durations

`std.time.Duration` is a length of time. Make one with `std.time.millis(n)` or `std.time.seconds(n)`
and compare with `<`, `>`. You can't compare a duration with a plain number: a number has no unit.

```blood
namespace exercise

test "units mix" {
    assert std.time.millis(500) < std.time.seconds(2)
    assert std.time.millis(2000) == std.time.seconds(2)
}
```

## Errors you will meet

- `unhandled_failure`: a call can fail with an error that is neither handled nor listed in `fails`.
- `trait_impl`: a type is missing a capability a function needs, such as `std.Json`. Usually a `@derive` fixes it.
- `type_mismatch`: for example comparing a `Duration` with a number.

## Further reading

- `blood guide std`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The Toolbox lessons on https://bloodletter.vibes.dev/
