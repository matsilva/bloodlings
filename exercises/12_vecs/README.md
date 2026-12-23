# Lists

A `Vec<T>` is a list of values that all have type `T`, and it can grow. Lists are everywhere in
Blood programs: guests, prices, words. Items sit at positions that start at 0.

Blood also has a list type you can't grow, written `[T]`, called a slice. Functions that only
read a list often take `[T]`, and a `Vec<T>` can be passed to them.

## Building and reading

```blood
test "builds a list" {
    let queue: Vec<str> = ["Ada"]
    queue.push("Bo")
    assert queue.len() == 2
    assert queue[1] == "Bo"
}
```

`xs[i]` stops the program with a `bounds_check` trap if there is no item `i`. To be safe, ask for
an `Option` instead. `get_cloned` gives you a copy, and `??` supplies a fallback:

```blood
test "reads safely" {
    let xs: Vec<u64> = [4, 5]
    assert xs.get_cloned(1) == .Some(5)
    assert xs.get_cloned(9) is .None
    assert (xs.get_cloned(9) ?? 0) == 0
}
```

## Changing items

`for x in xs` lets you read every item. `for x in mut xs` lets you change them:

```blood
test "doubles in place" {
    let xs: Vec<u64> = [1, 2, 3]
    for x in mut xs {
        x = x * 2
    }
    assert xs == [2, 4, 6]
}
```

## Building a new list

A comprehension makes a new list from an old one. An `if` at the end skips items:

```blood
test "comprehensions" {
    let xs: Vec<u64> = [1, 4, 6]
    assert [x * 2 for x in xs] == [2, 8, 12]
    assert [x for x in xs if x > 3] == [4, 6]
}
```

## Sorting and slices

`sort` puts numbers or text in order. `sort_by` takes a closure that compares two items:

```blood
test "sorts" {
    let xs: Vec<u64> = [3, 1, 2]
    xs.sort()
    assert xs == [1, 2, 3]
    xs.sort_by { a, b => b.cmp(a) }
    assert xs == [3, 2, 1]
}
```

`xs[a..b]` is a slice from position `a` up to, but not including, `b`:

```blood
test "slices" {
    let xs: Vec<u64> = [10, 20, 30, 40]
    let middle: [u64] = xs[1..3]
    assert middle.len() == 2
    assert middle[0] == 20
}
```

## Errors you will meet

- `bounds_check`: not a compiler error but a trap at run time. You read a position that isn't in the list.
- `cannot_mutate_immutable_borrow`: you changed something you only borrowed for reading. Use `for x in mut xs`.
- `moved_read_param`: you tried to put a borrowed parameter into a new list. Use `.clone()`.

## Further reading

- `blood guide std` and `blood guide language`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The "Lists", "List comprehensions" and "Sorting" lessons on https://bloodletter.vibes.dev/
