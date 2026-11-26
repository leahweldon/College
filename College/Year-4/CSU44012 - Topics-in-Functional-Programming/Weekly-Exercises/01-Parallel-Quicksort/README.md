<sub>[← Weekly exercises](../README.md) · [CSU44012 · Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>

# Exercise 01 · Parallel quicksort and evaluation strategies

**Parallel evaluation · Laziness · Runtime profiling**

This exercise compares two recursive Haskell quicksort implementations. Both divide their input into partitions around a pivot and use `par` to create opportunities for parallel work. The second version also uses `seq` to force evaluation of elements in each partition before the final concatenation.

## Implementation

- [`app/Main.hs`](app/Main.hs) defines `quicksort`, `quicksortWithForce` and `forceList`.
- Both implementations use the same list-partitioning strategy; the difference is when their computations are demanded.
- The executable sorts a reversed list of 1,000 integers and prints the first ten results from each variant.

## Performance observations

The accompanying [Week 1 analysis](Week-01-Parallelism-Report.pdf) records the following measurements from the exercise:

| Metric | Original quicksort | With evaluation forcing |
|---|---:|---:|
| Mutator time | 375.339 ms | 182.768 ms |
| Garbage-collection time | 73.077 ms | 138.779 ms |
| Reported productivity | 83.7% | 56.8% |

Forcing evaluation roughly halved the mutator time but nearly doubled the time spent in garbage collection, so overall productivity fell. These figures are from a single run, and will vary between machines.

## Running the example

From this directory:

```bash
stack build
stack exec QuicksortProject-exe
```

The project uses the `parallel` and `deepseq` packages in its dependency configuration. The Stack snapshot is recorded in [`stack.yaml`](stack.yaml); runtime performance depends on compiler and runtime settings.

---

<sub>[← Back to Weekly exercises](../README.md) · [Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>
