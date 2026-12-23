# Introduction

Welcome to Bloodlings. Each exercise is a small Blood file that doesn't compile or doesn't
pass its tests yet. You fix it.

## How an exercise works

- The top of each file explains the task in comments.
- Your code goes above the line `// ---- Tests: don't change anything below this line. ----`.
- The tests below that line are what "done" means. Read them: they show exactly what your code
  must do.
- Save the file. The runner compiles it with the real Blood compiler and runs its tests.

## Reading a report

Blood names every error. A refused file looks like this:

```text
[check] rejected type_mismatch: expected `u64`, found `()` (exercise.seconds) at exercises/01_functions/functions1.blood:4:5
 --> exercises/01_functions/functions1.blood:4:5
  |
4 |     let total = minutes * 60
```

The name (`type_mismatch`) tells you what kind of mistake it is, and the location tells you
where. Every error name is explained in Blood's reference: run `blood guide` or see
[errors.md](https://github.com/anomalyco/blood/blob/main/skills/blood/references/errors.md).

A failing test shows the values it compared:

```text
exercise.a minute has 60 seconds (depth 0, Direct) vm
  fail cases=1: assertion_failed: 61 != 60
```

## Files

Every exercise is in its own little package with `namespace exercise`, so names never clash
between exercises. Exercises can't use files, the network or C code: the compiler refuses code
that tries.
