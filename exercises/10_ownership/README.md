# Ownership

Ownership is how Blood knows, at compile time, who is responsible for every piece of memory. There
is no garbage collector and no reference counting. Each heap value has exactly one owner, and the
compiler checks every read, change and hand-over. This is the heart of the course: once ownership
feels natural, the rest of Blood does too.

The idea fits in one sentence: **a function says what it will do with each argument, and the caller
repeats it**. A parameter is one of three kinds, and you can see which at both the definition and
the call.

| Kind | Signature | Call | What the function may do |
| --- | --- | --- | --- |
| read borrow (default) | `fn f(x: T)` | `f(x)` | look at `x`; the caller keeps it |
| exclusive borrow | `fn f(mut x: T)` | `f(mut x)` | change `x`; the caller keeps it |
| move | `fn f(move x: T)` | `f(move x)` | take `x` over; the caller loses it |

## Read borrows

With no keyword, a parameter is a read borrow. You can read it, but you can't change it and you
can't keep it.

```blood
namespace exercise

pub struct Score { pub points: u64 }

pub fn read_only(s: Score) -> u64 {
    s.points
}
```

## `mut`: change what the caller owns

Write `mut` in the signature and at the call. The caller still owns the value afterwards, with the
change in it. A dot call (`s.add(1)`) supplies the receiver's `mut` itself.

```blood
namespace exercise

pub struct Score { pub points: u64 }

pub fn bump(mut s: Score) {
    s.points += 1
}
```

Called as `bump(mut s)`.

## `move`: hand a value over

`move` transfers ownership. After it, the old name is gone, and using it is `use_after_move`. You
need `move` when something has to *keep* the value, such as a list that stores it. A read borrow
can't be moved, because it was never yours (`moved_read_param`).

```blood
namespace exercise

pub fn give(mut team: Vec<str>, move name: str) {
    team.push(move name)
}
```

Called as `give(mut team, move name)`. Read what you need *before* you move.

## `.clone()`: a second owner

When two places need the same value, make a real copy. Clone to keep a value you only borrow, or to
change something without touching the original.

```blood
namespace exercise

pub fn join(mut team: Vec<str>, name: str) {
    team.push(name.clone())
}
```

## `@derive(Copy)`: small types copy for free

Types made only of plain numbers can be copied bit by bit. Mark them with `@derive(Copy)`, and a
move or an assignment leaves the original usable.

```blood
namespace exercise

@derive(Copy)
pub struct Point { pub x: i64, pub y: i64 }
```

Everything else is *affine*: it moves or you clone it.

## Views: looking without owning

`xs[0]` and `names[i]` don't copy. They give a **view**: a window onto memory the list owns. A view
is fine while the list stays as it is. Changing the list (a `push`, say) may move its memory, so
the compiler refuses to use a view after the change (`live_view`). A function can't return a view
of something it created itself, either, because that is freed on return (`view_escapes`).
Loops work the same way: `for x in xs` looks at `xs`, so the body can't change `xs`
(`aliased_loop_source`).

```blood
namespace exercise

pub fn first_len(names: Vec<str>) -> u64 {
    let first = names[0]
    first.len()
}
```

Use the view first, then change the list. Or keep only what you need: a number, or a clone.

## Linear types: must be used exactly once

A `linear struct` can't be forgotten or duplicated. It has to be consumed exactly once, by moving
it into a function that takes it. This is for things like tickets, locks and open files.

```blood
namespace exercise

pub linear struct Ticket { id: u64 }

pub fn use_ticket(move t: Ticket) -> u64 {
    let Ticket { id } = move t
    id
}
```

## Errors you will meet

| Error | Meaning |
| --- | --- |
| `moved_read_param` | You tried to move a value you only borrow. `.clone()` it, or make the parameter `move`. |
| `cannot_mutate_immutable_borrow` | You changed a value through a read borrow. Mark the parameter `mut`, or work on a clone. |
| `use_after_move` | You used a value after `move` gave it away. Read first, or `.clone()`, or make the type `Copy`. |
| `convention_mismatch` | The call doesn't repeat what the signature says (`mut`, `move`). Write the same word at the call. |
| `live_view` | You used a view after the thing it looks at changed. Use the view earlier, or clone. |
| `view_escapes` | A view would outlive what it looks at. Return an owned value instead. |
| `move_from_index` | You tried to `move xs[i]` out of a list. Use `remove`, `swap_remove` or `.clone()`. |
| `mut_place_empty` | You left a `mut` place empty after moving out of it. Use `std.mem.take` or `std.mem.replace`. |
| `aliased_loop_source` | You changed a list while a loop reads it. Collect the changes and apply them after the loop. |
| `linear_not_consumed` | A `linear` value wasn't consumed. Move it into a function that takes it. |

## Further reading

- `blood guide language` (the "Values and ownership" section)
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The ownership lessons on https://bloodletter.vibes.dev/
