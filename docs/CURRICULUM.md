# Bloodlings curriculum

The course goes from "what is a function" to services, concurrency and binary data. Each module
builds only on earlier ones. Quizzes combine several modules in one larger exercise.

Notation for each exercise: **name** · `expect` · concept. Then the scenario, what is wrong with
the starting code, what the fix is, and what the tests must check. Every spec names its scenario
and its exact defect; authors may adjust small details (a value, a name) when the compiler
disagrees, as long as the idea and the `expect` stay the same. If an `expect` error name proves
impossible to produce cleanly, pick the closest natural error and record the change at the
end of this file.

Typed holes: `?1: Type` in a body is refused with `typed_hole`, and Blood's report lists the
expected type and every local in scope. Use them for "write this from scratch" starters.

---

## 00_intro — Introduction (2)

- **intro1** · `test` · the workflow. `ready()` returns `false`; make it `true`.
- **intro2** · `unbound_name` · reading a report. `"Hello, $nmae!"`: fix the typo.

## 01_functions — Functions (5)

- **functions1** · `type_mismatch` · the last expression is the return value. `seconds(minutes)`
  does `let total = minutes * 60` and returns nothing. Fix: make `minutes * 60` the last expression.
  Tests: 1→60, 0→0, 90→5400.
- **functions2** · `test` · calling functions. `square(side)` is given; `frame(outer, inner)`
  returns `0` and must return the area between two squares using `square`. Tests: (5,3)→16,
  (10,10)→0, (4,0)→16.
- **functions3** · `argument_arity_mismatch` · parameters and constants. `pub const UNIT_PRICE:
  u64 = 4`, `fn total(qty: u64, each: u64) -> u64 { qty * each }`, and `order_cost(qty)` calls
  `total(qty)`. Fix: `total(qty, UNIT_PRICE)`. Tests: 3→12, 0→0.
- **functions4** · `test` · early `return`. `ticket_fee(age: u64) -> u64`: children under 5 ride
  free, everyone else pays 3. Starter computes `let fee = 3` and returns it; the comment asks for
  an early `return 0` when `age < 5`. Tests: 2→0, 4→0, 5→3, 40→3.
- **functions5** · `unbound_name` · writing a function from scratch. The tests call
  `is_even(n: u64) -> bool`, which doesn't exist; a doc comment describes it. Fix: write
  `pub fn is_even(n: u64) -> bool { n % 2 == 0 }`. Tests: 0, 1, 2, 7, 100.

## 02_numbers — Numbers (6)

- **numbers1** · `type_mismatch` · no implicit conversion. `step_in(load: u64, kilos: u8) -> u64
  { load + kilos }`. Fix: `kilos.to_u64()`. Tests: (100, 80)→180, (0, 255)→255.
- **numbers2** · `literal_out_of_range` · type sizes. A game caps levels with
  `pub const MAX_LEVEL: u8 = 300`, used by `clamp_level(level: u64) -> u64`. Fix: give the
  constant a type that holds 300 (`u16` or `u64`; adjust the function accordingly). Tests:
  clamp_level(500)→300, (12)→12.
- **numbers3** · `test` · overflow traps. `seats_left(seats: u64, sold: u64) -> u64 { seats - sold }`
  traps with `integer_overflow` when more were sold than there are seats (overbooking). Fix:
  compare first and return 0. Tests: (50,20)→30, (50,50)→0, (50,60)→0.
- **numbers4** · `test` · overflow in intermediate results. `average(a: u8, b: u8) -> u8
  { (a + b) / 2 }` overflows for (200, 100). Fix: widen to `u64`, divide, convert back with
  `.to_u8()`. Tests: (200,100)→150, (255,255)→255, (0,1)→0, (10,20)→15.
- **numbers5** · `test` · `f64`. `fahrenheit(celsius: f64) -> f64`. The starter throws away the
  fraction: `let whole = celsius.to_i64()` then integer math, converted back with `.to_f64()`.
  Fix: `celsius * 9.0 / 5.0 + 32.0`. Tests compare with a tolerance via a locked helper
  `fn close(a: f64, b: f64) -> bool` below the marker: 100.0→212.0, 36.6→97.88, -40.0→-40.0.
- **numbers6** · `test` · signed integers. `change(before: u64, after: u64) -> i64` returns how
  much a temperature moved. Starter: `(after - before).to_i64()`, which traps when it drops.
  Fix: `after.to_i64() - before.to_i64()`. Tests: (10,15)→5, (15,10)→-5, (7,7)→0.

## 03_if — Conditions (4)

- **if1** · `test` · `if` as an expression. `bigger(a: u64, b: u64) -> u64` returns `0`; return
  the larger with `if a > b { a } else { b }`. Tests include equal values.
- **if2** · `type_mismatch` · every branch needs a value. `ticket_price(age: u64) -> u64` has
  `if age < 12 { 5 } else if age >= 65 { 7 }` with no final `else`. Fix: add `else { 10 }`.
  Tests: 6→5, 70→7, 30→10, 12→10, 65→7.
- **if3** · `test` · `else if` chains and boundaries. `grade(score: u64) -> str`: 90+ "A", 80+ "B",
  70+ "C", else "F". The starter uses `>` instead of `>=`. Tests hit 90, 80, 70, 69, 100, 0.
- **if4** · `test` · `&&`, `||`, `!` and `let`. `can_ride(height_cm: u64, with_adult: bool) -> bool`:
  120 cm or taller rides alone; 100–119 cm only with an adult; under 100 never. The starter returns
  `height_cm >= 120 || with_adult`, which lets a 90 cm child ride with an adult. Tests cover all
  three bands with and without an adult.

## 04_loops — Loops (6)

- **loops1** · `test` · ranges. `sum_to(n)` loops over `1..n`, missing `n`. Fix: `1..=n`. Tests:
  3→6, 1→1, 0→0, 10→55.
- **loops2** · `test` · `for x in list`. `highest(scores: Vec<u64>) -> u64` starts with
  `let best: u64 = 0` and loops, but the comparison inside the loop is missing (it assigns every
  score). Fix: `if s > best { best = s }`. Tests: [3,9,4]→9, [5]→5, []→0, [9,3]→9.
- **loops3** · `test` · `while`. `count_digits(n: u64) -> u64` divides by 10 while `n > 0`, so
  0 has 0 digits. Fix the special case (0 has 1 digit) without breaking the rest. Tests: 0→1,
  7→1, 10→2, 12345→5.
- **loops4** · `test` · `loop` with `break`. `first_multiple(of: u64, above: u64) -> u64` returns
  the first number strictly greater than `above` that `of` divides. The starter is a
  `let n = above` + `loop { if n % of == 0 { break } n += 1 }` that starts at `above` instead of
  `above + 1`, so it returns `above` itself when `above` is a multiple. Tests: (7, 20)→21,
  (5, 10)→15, (3, 0)→3, (4, 8)→12.
- **loops5** · `loop_arity_mismatch` · stateful `loop`. `factorial(n: u64) -> u64` written as
  `loop (i: u64 = 1, acc: u64 = 1) { if i > n { break acc } continue(i + 1) }`. Fix: pass both
  states: `continue(i + 1, acc * i)`. Tests: 0→1, 1→1, 5→120, 10→3628800.
- **loops6** · `for_break_value_without_else` · `for` as an expression. `first_over(prices:
  Vec<u64>, limit: u64) -> u64` is `for p in prices { if p > limit { break p } }` used as a value
  with no `else`. Fix: add `else { 0 }`. Tests: ([3,12,40], 10)→12, ([1,2], 10)→0.

## 05_text — Text (5)

- **text1** · `test` · interpolation. Two functions. `badge(name: str, role: str) -> str` returns
  `"$name"` but must return `"Ada (engineer)"`: `"$name ($role)"`. `price_tag(cents: u64) -> str`
  returns `"$$${cents / 100}.${cents % 100}"`, which prints `$12.5` for 1205 cents; it must pad the
  cents to two digits (an `if` on `cents % 100 < 10`). The comment explains `$$` (a literal `$`)
  and `${expr}`. Tests: badge("Ada","engineer"), price_tag(1250)→"$12.50",
  price_tag(1205)→"$12.05", price_tag(99)→"$0.99", price_tag(100)→"$1.00".
- **text2** · `test` · building with `push`. `bar(done: u64, total: u64) -> str` returns
  `"[###--]"` with one char per step. Starter pushes `#` for every step. Fix the loop so steps
  `< done` are `#` and the rest `-`. Tests: (3,5)→"[###--]", (0,3)→"[---]", (2,2)→"[##]".
- **text3** · `invalid_operator` · no `+` on `str`. `full_name(first: str, last: str) -> str
  { first + " " + last }`. Fix: `"$first $last"`. Tests: ("Ada","Lovelace")→"Ada Lovelace".
- **text4** · `test` · bytes vs characters. `char_count(s: str) -> u64` returns `s.len()`, which
  counts bytes. Fix: count with `for c in s.chars()`. Tests: "tea"→3, "café"→4, ""→0, "日本"→2.
- **text5** · `test` · `split`, `trim`, `join`. `clean_tags(raw: str) -> str` turns
  `" red, green ,, blue "` into `"red, green, blue"`: split on `,`, trim each, skip empties, join
  with `", "`. The starter splits and joins but neither trims nor skips empties. Tests: that
  example, `""`→`""`, `"one"`→`"one"`, `" , ,"`→`""`.

## 06_quiz1 — Quiz 1: functions, numbers, conditions, loops, text (1)

- **quiz1** · `typed_hole` · a till receipt. Above the marker: a doc comment with the rules and
  `pub fn receipt(item: str, unit_cents: u64, qty: u64) -> str { ?1: str }`. Rules: subtotal =
  unit_cents × qty; orders of 10 or more get 10% off (integer cents, rounded down); format
  `"3 x Tea @ $1.20 = $3.60"`, and append `" (10% off)"` when discounted. The learner may add a
  helper such as `money(cents: u64) -> str`; the solution shows that decomposition. Tests:
  ("Tea", 120, 3)→"3 x Tea @ $1.20 = $3.60", ("Mug", 450, 10)→"10 x Mug @ $4.50 = $40.50 (10% off)",
  ("Pen", 99, 0)→"0 x Pen @ $0.99 = $0.00", ("Gum", 5, 2)→"2 x Gum @ $0.05 = $0.10".

## 07_structs — Structs (6)

- **structs1** · `missing_struct_field` · struct literals. `Coffee { size: str, milk: bool,
  shots: u64 }`; `flat_white()` builds one without `shots`. Fix: add `shots: 2`. Tests check fields.
- **structs2** · `test` · defaults and update syntax. `Lamp { on: bool = true, brightness: u64 =
  100, color: str = "warm" }`. `dimmed(lamp: Lamp) -> Lamp` must return a copy at half
  brightness with everything else unchanged using `Lamp { brightness: lamp.brightness / 2,
  ..lamp }`-style update (note: borrowed param — `..lamp.clone()` or take `move lamp`; author
  picks what compiles and explains it). Starter returns `Lamp { brightness: lamp.brightness / 2 }`,
  silently resetting `color` and `on` to defaults. Tests use a cold, off lamp.
- **structs3** · `dot_call` · methods are companion functions. `Rect { w: u64, h: u64 }` with
  `pub fn area(r: Rect) -> u64`; tests call `r.area()` and `r.is_square()`. Fix: rename to
  `Rect.area` and write `Rect.is_square`. (If two errors appear, make the starter have only
  `area` misnamed and `is_square` already correct.)
- **structs4** · `cannot_mutate_immutable_borrow` · `mut` receivers. `Counter { count: u64 }`
  with `pub fn Counter.bump(c: Counter) { c.count += 1 }`. Fix: `mut c: Counter`. Tests call
  `c.bump()` three times.
- **structs5** · `test` · constructors. `Temperature { kelvin: f64 }` with
  `Temperature.from_celsius(c: f64) -> Temperature` and `Temperature.celsius(t) -> f64`. The
  starter stores Celsius directly in `kelvin`. Fix: add 273.15 / subtract it. Tests via a locked
  `close` helper.
- **structs6** · `test` · tuples. `min_max(xs: Vec<u64>) -> (u64, u64)` returns `(0, 0)`; tests
  destructure `let (lo, hi) = min_max(...)` and read `.0`/`.1`. Contract: empty list → (0, 0).

## 08_enums — Enums and matching (6)

- **enums1** · `test` · unit variants. `enum Light { Red, Yellow, Green }` with `@derive(Eq,
  Show)`; `next(l: Light) -> Light` returns `l`. Fix with a `match`: Red→Green→Yellow→Red.
- **enums2** · `non_exhaustive_match` · exhaustiveness. `enum Coin { Penny, Nickel, Dime,
  Quarter }`; `cents(c)` has no `Quarter` arm. Fix: add it (25).
- **enums3** · `test` · variants with data. `enum Shape { Circle { r: u64 }, Rect { w: u64, h:
  u64 }, Square(u64) }`; `area(s) -> u64` (circle uses `3 * r * r`). The starter's `Square` arm
  returns `side`. Tests cover all three.
- **enums4** · `unreachable_match_arm` · arm order. `shipping(zone: Zone) -> u64` has `_ => 10`
  before `.Island => 25`. Fix: move the wildcard last. Tests: island, local, national.
- **enums5** · `test` · guards. `postage(grams: u64) -> u64` written as a `match grams { g if g <=
  100 => 1, g if g <= 500 => 3, _ => 8 }` but with the guards in the wrong order (`<= 500` first)
  so light letters cost 3. Tests: 50→1, 100→1, 101→3, 500→3, 501→8.
- **enums6** · `test` · `is` patterns. `enum Day { Mon, Tue, Wed, Thu, Fri, Sat, Sun }`;
  `is_weekend(d) -> bool` returns `d is .Sat`. Fix: `d is .Sat | .Sun`. Tests every day.

## 09_options — Optional values (5)

- **options1** · `type_mismatch` · `Option<T>`. `nickname(name: str) -> Option<str>` returns
  `"Bo"` for "Robert" and nothing otherwise; the starter returns bare `"Bo"` and `""`. Fix:
  `.Some("Bo")` / `.None`. Tests compare with `.Some("Bo")` and `.None`.
- **options2** · `test` · `??`. `display_name(nick: Option<str>, name: str) -> str` returns
  `name` always. Fix: `nick ?? name.clone()` (or match). Tests both cases.
- **options3** · `test` · `if x is .Some(v)` and `let ... else`. `first_above(xs: Vec<u64>, limit:
  u64) -> Option<u64>` is given; `describe(xs, limit) -> str` must return `"first: 12"` or `"none"`
  but the starter always returns `"none"`. Fix with `if first_above(xs, limit) is .Some(v)`.
- **options4** · `refutable_let` · refutable patterns. `checkout(cart: Vec<u64>) -> u64` writes
  `let .Some(first) = cart.get_cloned(0)` without `else`. Fix: `else { return 0 }`. Tests: empty
  and non-empty carts.
- **options5** · `test` · `?` on `Option`. `price_of(item: str) -> Option<u64>` is given (a small
  menu). `combo(a: str, b: str) -> Option<u64>` must return the sum or `.None` if either is missing;
  the starter treats a missing item as 0 (`price_of(a) ?? 0`). Fix: `.Some(price_of(a)? + price_of(b)?)`.

## 10_ownership — Ownership (12)

Blood checks ownership at compile time: parameters are read borrows by default; `mut` borrows
exclusively; `move` transfers. Each exercise targets one checker error. Adapt Bloodletter's
ownership exercises (MIT) where they match; keep our file format.

- **ownership1** · `moved_read_param` · read borrows can't be stored. `join(mut team: Vec<str>,
  name: str) { team.push(name) }` tries to store a borrowed `name`. Fix: `team.push(name.clone())`
  (the hint mentions `move name` as the other option). Tests: `join(mut team, "Bo")` twice.
- **ownership2** · `cannot_mutate_immutable_borrow` · `mut` parameters. `add_points(score: u64,
  points: u64)` meant to change the caller's score: `fn add_points(score: Score, ...)
  { score.points += points }`. Fix: `mut score`. Tests: `add_points(mut s, 5)` called in the
  locked tests.
- **ownership3** · `use_after_move` · moves. `send(move letter: Letter) -> str` consumes a letter;
  `post(letter: Letter)` sends it, then reads `letter.to` for the receipt. Fix: read the field
  (clone it) before the move. Tests check the receipt text.
- **ownership4** · `cannot_mutate_immutable_borrow` · `.clone()`. `sorted_copy(xs: Vec<u64>) ->
  Vec<u64> { xs.sort(); xs }` — can't sort a read borrow. Fix: `let copy = xs.clone(); copy.sort();
  copy`. Tests check the original is unchanged.
- **ownership5** · `convention_mismatch` · conventions at the call site. `fn fill(mut glass:
  Glass, ml: u64)` exists; `refill(mut glass: Glass)` calls `fill(glass, 50)`. Fix: `fill(mut
  glass, 50)`.
- **ownership6** · `live_view` · a view can't outlive a change. A function takes a `view` of the
  first name in a list, then pushes onto the list, then uses the view. Fix: use the view before the
  push, or clone. (Adapt Bloodletter views-1.)
- **ownership7** · `view_escapes` · returning owned text. A function returns a slice view of a
  local string; fix by returning an owned `str` (`.clone()` / `.to_owned()`). (Adapt Bloodletter
  returning-views-1.)
- **ownership8** · `move_from_index` · taking out of a list. `next_job(mut jobs: Vec<Job>) -> Job
  { jobs[0] }`. Fix: `jobs.remove(0)`-style or `std.mem.take`/swap-remove; match Bloodletter
  elements-1's approach.
- **ownership9** · `mut_place_empty` · moving a field out. `send(mut outbox: Outbox) -> Draft`
  moves `outbox.draft` out, leaving it empty. Fix: `std.mem.take(mut outbox.draft)` or
  `std.mem.replace`. (Adapt Bloodletter fields-1.)
- **ownership10** · `aliased_loop_source` · one writer at a time. A loop over `xs` pushes onto `xs`.
  Fix: collect into a new list and append after the loop. (Adapt Bloodletter one-writer-1.)
- **ownership11** · `linear_not_consumed` · linear values. A `linear struct Ticket` must be
  consumed exactly once; a function drops one on the floor. Fix: return/consume both tickets.
  (Adapt Bloodletter linear-1.)
- **ownership12** · `use_after_move` · `@derive(Copy)`. A tiny `Point { x: i64, y: i64 }` is
  passed by `move` to `shift(move p: Point, dx: i64) -> Point` and then used again. Fix: add
  `@derive(Copy)` to `Point` (the comment explains: small plain-data types can copy bitwise; the
  move then copies). The fix must be the derive, not restructuring.

## 11_quiz2 — Quiz 2: structs, enums, options, ownership (1)

- **quiz2** · `typed_hole` · a library desk. Given `Book { title: str, copies: u64 }`, `enum
  Request { Borrow(str), Return(str) }` and a `Library { books: Vec<Book> }`, write `pub fn
  Library.handle(mut lib: Library, req: Request) -> Option<u64>`: borrowing an unknown title or a
  title with 0 copies returns `.None`; otherwise update copies and return the new count. Starter:
  the types and signature exist, body is `?1: Option<u64>`. Tests run a sequence of requests.

## 12_vecs — Lists (6)

- **vecs1** · `test` · building lists. `guest_list(first: str, second: str) -> Vec<str>` returns
  `[]`; use a literal or `push`. Plus `count_long(names: Vec<str>, min: u64) -> u64` returns 0;
  write it with a loop.
- **vecs2** · `test` · safe access. `nth_or_zero(xs: Vec<u64>, i: u64) -> u64 { xs[i] }` traps
  `bounds_check` for an index past the end. Fix: `xs.get_view(i)`/`get_cloned(i) ?? 0`.
- **vecs3** · `test` · editing in place. `discount(mut prices: Vec<u64>, pct: u64)` should lower
  every price; the starter loops `for p in prices` and changes a copy. Fix: `for p in mut prices`.
- **vecs4** · `test` · comprehensions. `tags(prices: Vec<u64>) -> Vec<str>` returns `[]`; build
  `["$5", "$12"]` with `["$$$p" for p in prices]`, and skip zero prices with `if p > 0`.
- **vecs5** · `test` · sorting. `Item { name: str, price: u64 }`; `by_price(mut items)` sorts with
  `sort_by { a, b => a.price.cmp(b.price) }` but the starter compares names. Tests check order.
- **vecs6** · `test` · slices. `total(xs: [u64]) -> u64` and `without_ends(xs: [u64]) -> u64`
  summing all but the first and last via `xs[1..xs.len() - 1]`; the starter sums `xs[1..]`.
  Guard short lists (len < 2 → 0).

## 13_closures — Closures (4)

- **closures1** · `test` · passing a closure. `has_allergen(ingredients: Vec<str>, allergen: str)
  -> bool` loops by hand but compares with `!=`; rewrite with `ingredients.any { i => i == allergen }`
  (or fix the comparison — tests can't tell, so the comment requires `any`; the bug is what fails).
- **closures2** · `test` · closure parameters. `apply_twice(x: u64, f: u64 -> u64) -> u64` returns
  `f(x)`. Fix: `f(f(x))`. Tests pass `{ n => n + 3 }` and `{ n => n * 2 }`.
- **closures3** · `second_class_closure` · closures are second-class. `discounted(prices) ->
  Vec<u64>` stores `let half = { p => p / 2 }` then calls `prices.map(half)`. Fix: pass the literal
  directly. (Use whatever list method exists in std: `map`/comprehension; check `std.sig`.)
- **closures4** · `test` · capturing locals. `cheap(prices: Vec<u64>, budget: u64) -> Vec<u64>`
  keeps prices within budget using `retain`/`filter` with a closure that captures `budget`; the
  starter's closure uses a hard-coded `10`. Tests use several budgets.

## 14_maps — Maps and sets (5)

- **maps1** · `type_mismatch` · lookups return options. `stock_of(stock: Map<str, u64>, item: str)
  -> u64 { stock.get_view(item) }`. Fix: unwrap with `?? 0` (or `lookup`). (Adapt Bloodletter maps-1.)
- **maps2** · `test` · counting. `count_votes(votes: Vec<str>) -> Map<str, u64>` inserts 1 for each
  vote, overwriting earlier counts. Fix: add to the current count.
- **maps3** · `test` · sets. `first_repeat(words: Vec<str>) -> Option<str>` uses a `Set` but checks
  membership after inserting, so it always reports the first word. Fix the order.
- **maps4** · `test` · iterating and removing. `restock(mut stock: Map<str, u64>, sold_out: str)`
  and `total_items(stock) -> u64`: removing a key and summing values with `values_view` or
  `for_each`. Starter sums keys' lengths... make it: starter forgets to remove. Tests check both.
- **maps5** · `test` · putting it together. `most_common(text: str) -> str` splits on spaces,
  counts words in a `Map`, and returns the most frequent (ties → the one seen first). The starter
  returns the last word counted. Tests include a tie.

## 15_failures — Handling failures (8)

Blood has no exceptions: a function lists what it can fail with in `fails { E }`, `fail E { .. }`
raises, `?` passes a failure on, `??` turns failure into a default, `catch` handles each failure,
`try` turns a call into a `Result`.

- **failures1** · `undeclared_failure` · declaring failures. `struct TooBig { n: u64 }`;
  `checked(n: u64) -> u64 { if n > 100 { fail TooBig { n } } n }` has no `fails` row. Fix: add
  `fails { TooBig }`. Tests use `checked(5)?` and `(try checked(500)).is_err()`.
- **failures2** · `unhandled_failure` · passing on with `?`. `parse_die(s: str) -> u64 fails
  { Bad }` is given; `add_dice(a: str, b: str) -> u64` calls it without `?` and without a fails row.
  Fix: `fails { Bad }` and `?`. Tests with valid and invalid dice.
- **failures3** · `test` · fallbacks with `??`. `copies(text: str) -> u64` must parse the number of
  copies and fall back to 1 when the text isn't a number; the starter falls back to 0. Uses
  `std.num.parse_u64(text.trim()) ?? 1`.
- **failures4** · `unhandled_failure` (or whatever a `catch` that misses one failure produces:
  author confirms) · catch every failure. A body can fail with `Empty` or `TooLong`; the `catch`
  handles only `Empty`. Fix: add the arm.
- **failures5** · `test` · error enums. `enum Withdraw { Insufficient { short: u64 }, Frozen }`;
  `withdraw(balance, amount, frozen) -> u64 fails { Withdraw }` and `message(balance, amount,
  frozen) -> str` catching `.Insufficient { short }` → `"short by $short"`, `.Frozen` →
  `"account frozen"`. Starter `withdraw` checks for frozen after the balance (wrong precedence:
  frozen must win). Tests both.
- **failures6** · `test` · `try` and `Result`. `results(inputs: Vec<str>) -> (u64, u64)` returns
  (how many parse, how many don't) using `try std.num.parse_u64(s)` and `.is_ok()`. Starter counts
  everything as ok.
- **failures7** · `test` · `defer`. A `Door` log: `visit(mut log: Vec<str>, fail_inside: bool)
  fails { Oops }` pushes "open", then work that may fail, then "close" — but "close" is skipped on
  failure. Fix: `defer log.push("close")` right after opening. (Adapt Bloodletter cleanup-1.)
- **failures8** · `test` · converting failures. `load_port(text: str) -> u16 fails { Config }`
  must turn a parse failure (`std.Malformed` / `std.Overflow`) into `Config { reason: "..." }`
  and reject port 0. Starter maps every failure to the same reason / allows 0. Tests check reasons.

## 16_quiz3 — Quiz 3: lists, closures, maps, failures (1)

- **quiz3** · `typed_hole` · tally an order sheet. Input text like `"tea:2\ncake:1\ntea:3\n"`.
  Write `pub fn tally(sheet: str) -> Map<str, u64> fails { BadLine }`: skip blank lines, split each
  line at `:`, parse the count, add it to the item's total; a line without `:` or with a bad number
  fails `BadLine { line: u64 }` (1-based). `BadLine` is given. Body starts as `?1: Map<str, u64>`.
  Tests: totals, blank lines, a bad line number.

## 17_generics — Generics and traits (6)

- **generics1** · `type_mismatch` · generic functions. `pick(first: bool, a: u64, b: u64) -> u64`
  is called with strings in tests. Fix: `pick<T>(first: bool, move a: T, move b: T) -> T` (author
  confirms the ownership spelling that compiles).
- **generics2** · `trait_impl` · bounds. `count_equal<T>(xs: Vec<T>, x: T) -> u64` compares with
  `==` without `T: Eq`. Fix: add the bound.
- **generics3** · `test` · generic structs. `Stack<T> { items: Vec<T> }` with `push`, `pop ->
  Option<T>`, `peek_len`. The starter's `pop` removes from the front. Tests with numbers and text.
- **generics4** · `trait_impl` · implementing a trait. `trait Area { fn area(s: Self) -> u64 }`,
  `paint<T: Area>(thing: T) -> u64`; tests call `paint` with a new `Triangle` that has no impl.
  Fix: write `impl Area for Triangle`.
- **generics5** · `trait_impl` · derives. A `Card { rank: u64, suit: Suit }` is compared with `==`
  and sorted. Fix: `@derive(Eq, Ord)` on both (author confirms which derives the tests need).
- **generics6** · `test` · traits with several types. `trait Shipping { fn cost(s: Self, km: u64) ->
  u64 }` implemented for `Bike` and `Van`; `cheapest<T: Shipping>(a: T, b: T, km: u64) -> u64`
  returns the cost of `a` only. Fix: compare both. If default trait methods compile in v0.0.19, use
  one instead and teach them.

## 18_services — Services (6)

Functions list the services they use in `needs { }`; layers implement services; `provide { }`
supplies a layer for a block. Tests swap real services for fakes.

- **services1** · `service_wiring` · `needs`. `service Clock { fn hour() -> u64 }`; `greeting()`
  calls `Clock.hour()` with no `needs { Clock }`. Fix: declare it. Tests provide a layer.
- **services2** · `test` · writing a layer. `service Dice { fn roll() -> u64 }`; the learner's
  `layer LoadedDice: Dice` returns 0 but must return 6. Tests: `provide { LoadedDice } {
  assert play() == "six!" }`.
- **services3** · `service_wiring` · `provide`. `preview(order) -> str` should run `price()` under
  a `layer Sale: Prices` but calls it without `provide`. Fix: wrap in `provide { Sale } { .. }`.
  (Adapt Bloodletter providing-1.)
- **services4** · `test` · layers with parameters. `layer At(h: u64): Clock { fn hour() -> u64
  { 9 } }` ignores `h`. Fix: return `h`. Tests: `provide { At(15) }`.
- **services5** · `test` · std services in tests. `page_size() -> u64 needs { std.sys.Fs }` reads
  `page_size.txt` and falls back to 25; the starter falls back to 0 and doesn't trim. Tests use
  `provide { std.sys.MemFs }` and `std.sys.write_text`. (Base on the README example in Blood.)
- **services6** · `test` · a default layer. `service Greeter default Greeter.Plain { fn greet(name:
  str) -> str }`; `Greeter.Plain` returns `"hi"` ignoring the name; tests call `welcome("Ada")`
  without `provide` (default layer) and with a `Greeter.Loud` layer. Fix the default layer. If
  default layers don't wire inside tests in v0.0.19, switch to "a layer that needs another
  service" and note it.

## 19_testing — Tests and contracts (6)

- **testing1** · `test` · reading and fixing a test. Above the marker, the learner's own test
  `test "tax on 200"` expects the wrong value (`assert tax(200) == 30` when tax is 10%). Fix the
  expectation. Below the marker, locked tests check `tax` itself.
- **testing2** · `contract_violation_static` · `requires`. `share(n: u64, by: u64) -> u64 requires
  by > 0`; a function `split_bill(total)` calls `share(total, 0)`. Fix: pass the number of people
  (a parameter). (Adapt Bloodletter contracts-1.)
- **testing3** · `test` · `ensures`. `percent(part: u64, whole: u64) -> u64 ensures { r => r <= 100 }`
  computes `part * 100 / whole` and traps when `part > whole`. Fix: clamp. Tests include
  part > whole and whole == 0 (define as 0).
- **testing4** · `type_mismatch` · refined types. `type Volume = u64 where self <= 11`;
  `set_volume(v: u64) -> Volume` returns `v` unchecked. Fix: check first / clamp, then construct.
  (Adapt Bloodletter limits-1.)
- **testing5** · `test` · `@budget(max_heap_allocs: 0)`. `count_words(text: str) -> u64` uses
  `text.split(" ").len()`, which allocates, inside a locked budget wrapper below the marker. Fix:
  count spaces by scanning bytes. (Adapt Bloodletter budgets-1.)
- **testing6** · `test` · property tests. Locked test: `test "every row fits" (seed: u64, mut
  random: std.Tape) { let rows = random.pick(1000); assert page_count(rows) * 25 >= rows }`.
  `page_count(rows) -> u64 { rows / 25 }` rounds down. Fix: round up. (From Blood's README.)

## 20_concurrency — Concurrency (4)

Use `std.tasks.Tasks.Deterministic` in every test.

- **concurrency1** · `service_wiring` · `all`. `breakfast()` runs `all { toast(), eggs() }` but
  doesn't declare `needs { std.tasks.Tasks }`. Fix: declare it.
- **concurrency2** · `test` · `par_map`. `thumbnails(sizes: Vec<u64>) -> Vec<u64>` halves every size
  in parallel; the starter uses `par_map` with the wrong closure (`x => x * 2`).
- **concurrency3** · `linear_not_consumed` · tasks must be joined. `scope { let task = fork {
  load() }; 2 }` never joins. Fix: `std.tasks.Task.join_ok(move task) + 2`.
- **concurrency4** · `test` · `race`. Two simulated sources with `std.tasks.sleep(std.time.millis(..))`;
  `fastest()` must return the first to answer using `race { ... }`; the starter waits for both with
  `all` and returns the slow one's answer. (From Blood's README "Race two requests".)

## 21_bytes — Bytes and slices (4)

- **bytes1** · `unhandled_failure` · bytes to text. `decode(data: Vec<u8>) -> str` calls
  `std.text.from_utf8(data)` without handling `Malformed`. Fix: `?? "<invalid>"`.
- **bytes2** · `test` · byte slices. `body_len(packet: [u8]) -> u64`: the first byte is a header;
  return the length of the rest; the starter returns `packet.len()`. Guard empty.
- **bytes3** · `test` · reading binary data. `image_size(header: [u8]) -> (u64, u64)` reads width
  and height as big-endian `u16` at bytes 0–1 and 2–3; the starter reads little-endian.
- **bytes4** · `test` · `std.bytes.Bytes`. `encode(name: str, age: u8) -> Vec<u8>` writes one
  length byte, the name's bytes, then the age; the starter forgets the length byte.

## 22_stdlib — The standard library (6)

- **stdlib1** · `unhandled_failure` · parsing numbers. `parse_qty(s: str) -> u64 fails {
  std.Malformed }` calls `std.num.parse_u64` which also fails with `std.Overflow`. Fix: list both.
- **stdlib2** · `test` · parsing a bill. `bill_total(text: str) -> u64` sums lines like
  `"tea 3"`; the starter skips the last line (splits on "\n" and drops the tail incorrectly).
- **stdlib3** · `trait_impl` · JSON derive. `Order { id: u64, item: str }` needs
  `@derive(std.Json)` for `std.json.encode`. Fix: add the derive.
- **stdlib4** · `test` · JSON decoding with an optional field. `Settings { theme: str, font_size:
  u64 = 14 }` decoded from JSON missing `font_size`; the starter's default is 0. (Adapt Bloodletter
  json-2.)
- **stdlib5** · `test` · reading part of a JSON document with `std.json.Cursor` or
  `std.json.Value`: `port_of(json: str) -> u64` reads `server.port` and defaults to 8080; starter
  reads the wrong key. (Adapt Bloodletter json-parts-1/2.)
- **stdlib6** · `test` · durations. `is_slow(start_ms: u64, end_ms: u64) -> bool` with
  `std.time.millis` / `Duration` comparison: slower than 2 seconds. The starter compares with 200 ms.
  (Adapt Bloodletter durations-1 / dates.)

## 23_final — Final project (2)

- **final1** · `typed_hole` · a bank ledger, part 1. Given `enum Tx { Deposit(u64), Withdraw(u64) }`
  and `struct Overdrawn { at: u64, short: u64 }`, write `pub fn balance(txs: Vec<Tx>) -> u64 fails
  { Overdrawn }` (index `at` 0-based). Tests: deposits, withdrawals, an overdraft position.
- **final2** · `typed_hole` · part 2: services and generics. A `service Rates { fn fee(amount: u64)
  -> u64 }`; write `pub fn settle(txs: Vec<Tx>) -> u64 needs { Rates } fails { Overdrawn }` that
  subtracts the fee from every withdrawal, plus `layer FlatFee(n: u64): Rates` used by the tests.
  Body of `settle` and the layer body are typed holes (only one hole may be refused, so make the
  layer exist with a hole only in `settle`).

---

## Changes made while implementing

The specs above are the design. These exercises changed when Blood 0.0.19 disagreed; the files in
`exercises/` are the source of truth.

- **numbers2**: `clamp_level` converts the cap with `.to_u64()` first, so the starter has only
  `literal_out_of_range`; the fix is `u8` → `u16`.
- **text5**: the starter pushes `piece.clone()`; `move piece` would be refused with `view_escapes`.
- **structs2**: the fix is `..lamp.clone()`, because `lamp` is a read borrow.
- **options2**: both parameters are `move`, so the fix is `nick ?? name`.
- **ownership1**: the starter is `team.push(move name)` (a plain `push(name)` is a
  `convention_mismatch`, not `moved_read_param`).
- **ownership2**: `add_points` is a method (`s.add_points(5)`), so the starter has one error only.
- **vecs3**: `for p in prices` with a write is refused at compile time, so `expect` is
  `cannot_mutate_immutable_borrow`.
- **closures3**: storing a closure *literal* in a local is reported as an unsupported construct,
  not `second_class_closure`, so the exercise copies a closure *parameter* (`let same_rule = rule`).
- **failures1**: `undeclared_failure` doesn't exist; a `fails` row missing one of two failures is
  `unhandled_failure`. **failures2**: the row exists, the `?` is missing.
- **failures4**: a `catch` missing a failure is `non_exhaustive_match`.
- **failures6**: uses a one-failure helper `seat()`, since `try` into a `Result` takes one failure.
- **generics6**: default trait methods work, so the exercise teaches one (`expect = "type_mismatch"`:
  the impls lack `quote` until the trait gives it a body).
- **services5**: `std.sys.MemFs` needs native execution, so the logic is in a pure `size_from` and
  `page_size` is tested under `std.sys.Fs.Empty`.
- **services6**: default layers don't wire inside tests, so it teaches a layer that needs another
  service (`Greeter.Timed: Greeter needs { Clock }`).
- **testing5**: a broken heap budget shows in the VM as `trap 10`; the hint says so.
- **concurrency4**: `race` takes inline blocks, as in Blood's README; `fastest` declares
  `fails { std.tasks.Cancelled }`.
- **bytes1**: uses `std.bytes.to_str` (there is no `std.text.from_utf8` in 0.0.19).
- **final2**: both the layer body and `settle` are typed holes (still one error name).
