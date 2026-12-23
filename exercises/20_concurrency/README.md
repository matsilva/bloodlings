# Concurrency

Blood's concurrency is *structured*: every task you start has an owner that waits for it.
When a block of code ends, all the tasks it started have finished (or been cancelled), so
nothing is left running in the background by accident.

Starting tasks is a service, `std.tasks.Tasks`. A function that runs tasks says so in its
signature with `needs { std.tasks.Tasks }`, and a test provides a deterministic version:
`provide { std.tasks.Tasks.Deterministic } { ... }`. In that version time is simulated, so tests
are fast and always give the same result.

## Doing two things at once: `all`

`all { a(), b() }` runs both at the same time and returns the results in a tuple, in the order
you wrote them.

```blood
namespace exercise

pub fn square(n: u64) -> u64 {
    n * n
}

pub fn both(x: u64, y: u64) -> u64 needs { std.tasks.Tasks } {
    let (a, b) = all { square(x), square(y) }
    a + b
}

test "adds both squares" {
    provide { std.tasks.Tasks.Deterministic } {
        assert both(3, 4) == 25
    }
}
```

## A list in parallel: `par_map`

`std.tasks.par_map(items, { x => work(x) })` calls the closure on every item and keeps the results
in the same order as the items.

```blood
namespace exercise

pub fn doubled(xs: Vec<u64>) -> Vec<u64> needs { std.tasks.Tasks } {
    std.tasks.par_map(xs, { x => x * 2 })
}

test "keeps the order" {
    provide { std.tasks.Tasks.Deterministic } {
        assert doubled([1, 2, 3]) == [2, 4, 6]
    }
}
```

## Starting and joining: `scope`, `fork`

Inside `scope { ... }`, `fork { work() }` starts a task and gives you a handle. A handle is
*linear*: you must use it exactly once. `std.tasks.Task.join_ok(move handle)` waits for the task and
returns its result.

```blood
namespace exercise

pub fn load() -> u64 {
    40
}

pub fn total() -> u64 needs { std.tasks.Tasks } {
    scope {
        let task = fork { load() }
        std.tasks.Task.join_ok(move task) + 2
    }
}

test "waits for the task" {
    provide { std.tasks.Tasks.Deterministic } {
        assert total() == 42
    }
}
```

## The first answer wins: `race`

`race { a, b }` takes the first result and cancels the others. `std.tasks.sleep` can be cancelled,
so a function that sleeps lists `fails { std.tasks.Cancelled }`.

```blood
namespace exercise

pub fn quicker() -> str needs { std.tasks.Tasks } fails { std.tasks.Cancelled } {
    race {
        { std.tasks.sleep(std.time.millis(30))?; "tortoise" },
        { std.tasks.sleep(std.time.millis(5))?; "hare" },
    }
}

test "the hare wins" {
    provide { std.tasks.Tasks.Deterministic } {
        assert quicker()? == "hare"
    }
}
```

## Errors you will meet

- `service_wiring`: the code uses a service (like `Tasks`) that the function doesn't list under `needs`.
- `linear_not_consumed`: a value that must be used exactly once, such as a task handle, was never used.
- `unhandled_failure`: something can fail with an error that isn't handled or listed in `fails`.

## Further reading

- `blood guide concurrency` and `blood guide effects`
- https://github.com/anomalyco/blood/blob/main/docs/guide/README.md
- The Concurrency lesson on https://bloodletter.vibes.dev/
