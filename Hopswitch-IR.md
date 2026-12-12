# Check log

Written by `reader.py` from the saved pages; do not edit.

- Minimum: 1/1 readings checked; 2/2 negative controls rejected as expected; 1070/1070 random trees recovered

Lean environment (Lean's version, the packages and every compiled file): `3e999b5097840782ecefea14babef1372b857a7a79249b55805db312037c6f1f`

## Minimum

SHA-256 of the checked page: `8f0b12bb76ed757693c3b3ba273fa702b47909fd885a3af63a2ef777f33f1d67`
SHA-256 of the Lean files that declare its statements: `86c1030e86d7d2e24aaa678a0e2c378936cd7e9a86bc16c7d8d55ca40306e12c`

### `minimum` · `Hopswitch.minimum`

- GF parses of the saved body: 1 complete
- Parsed tree equals the tree selected from the Lean export: True
- Saved body is the canonical rendering of the parsed tree: True
- Lean: accepted

Recovered proposition P′:

```lean
( ( Hopswitch.IsSolutionLength 15 ) ) ∧ ( ∀ ( n : ℕ ) , ∀ ( _ : ( Hopswitch.IsSolutionLength n ) ) , ( 15 ≤ n ) )
```

## Negative controls · `Hopswitch.minimum` with its meaning changed

### Change the move count to 14

Edited English (temporary copy):

```text
All of the following hold:
- 14 is *a solution length in moves*.
- Let n ∈ ℕ. Suppose that n is *a solution length in moves*. Then 15 ≤ n.
```

- GF parses: 0 complete
- Expected: no unique parse

### Exclude 15 moves

Edited English (temporary copy):

```text
All of the following hold:
- 15 is *a solution length in moves*.
- Let n ∈ ℕ. Suppose that n is *a solution length in moves*. Then 15 < n.
```

- GF parses: 1 complete
- Outcome: kernel: statement mismatch

Recovered proposition P′:

```lean
( ( Hopswitch.IsSolutionLength 15 ) ) ∧ ( ∀ ( n : ℕ ) , ∀ ( _ : ( Hopswitch.IsSolutionLength n ) ) , ( 15 < n ) )
```

Grammar regression for Minimum: 1070/1070 random trees of the readings' grammars (fixed seed) came back as the unique parse of their own English.
