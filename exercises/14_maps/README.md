# Maps and sets

A `Map<K, V>` stores a value of type `V` under each key of type `K`: stock counts by item name,
votes by candidate. A `Set<T>` stores values without duplicates and answers one question well:
"have I seen this before?"

Both are in the prelude, so you create them with `Map.new()` and `Set.new()`, and write the type
when you do.

## Maps

```blood
test "a map of prices" {
    let prices: Map<str, u64> = Map.new()
    prices.insert("tea", 3)
    prices.insert("tea", 4)
    assert prices.len() == 1
    assert prices.lookup("tea") == .Some(4)
    assert prices.lookup("milk") is .None
    assert (prices.lookup("milk") ?? 0) == 0
}
```

`insert` replaces an existing value. `lookup` returns a copy of the value as an `Option`, because
the key may be missing. `get_view` does the same but lends the value instead of copying it.

To count, read, add, and insert again:

```blood
test "counting" {
    let counts: Map<str, u64> = Map.new()
    for word in ["a", "b", "a"] {
        let so_far = counts.lookup(word.clone()) ?? 0
        counts.insert(word.clone(), so_far + 1)
    }
    assert counts.lookup("a") == .Some(2)
}
```

`remove(key)` takes a key out and returns the old value as an `Option`; write `let _ =` to ignore it. `values_view()` and `keys_view()` let you loop over what is inside:

```blood
test "removing and looping" {
    let stock: Map<str, u64> = Map.new()
    stock.insert("tea", 4)
    stock.insert("jam", 2)
    let _ = stock.remove("jam")
    let total: u64 = 0
    for n in stock.values_view() {
        total += n
    }
    assert total == 4
}
```

A map has no fixed order, so don't write code that depends on the order of its keys.

## Sets

`insert` returns `true` if the value was new. `contains` asks without adding:

```blood
test "a set" {
    let seen: Set<str> = Set.new()
    assert seen.insert("a")
    assert !seen.insert("a")
    assert seen.contains("a")
    assert !seen.contains("b")
    assert seen.len() == 1
}
```

## Errors you will meet

- `type_mismatch`: often a lookup. `lookup` gives an `Option<u64>`, but you wrote it where a `u64` is expected. Add `?? 0`.
- `moved_read_param`: you moved a borrowed `str` into a map or set. Use `.clone()`.

## Further reading

- `blood guide std`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The "Maps" lesson and the "Sets" lesson on https://bloodletter.vibes.dev/
