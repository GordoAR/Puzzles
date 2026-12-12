# Puzzles

## Hopswitch · Problem 103

**The minimum is 15 moves.** The solution below uses 9 jumps and 6 steps.

```text
Squares   1 2 3 4 5 6 7
Start     W W W _ B B B
Goal      B B B _ W W W
```

Move one pawn into the empty square. A pawn can move one square or jump over one pawn of either color. Both directions are legal.

Move the pawns from these squares in order.

```text
3 5 6 4 2 1 3 5 7 6 4 2 3 5 4
```

The [Lean proof](Hopswitch.lean) numbers the squares from 0 to 6. It checks the solution and proves that each move increases the score by at most 1. The score starts at 0 and must reach 15.

Lean 4.34.0 checked the proof. [lean-ir-tool](https://github.com/pengzhang91/lean-ir-tool) checked the English statement against the theorem. See the [verification log](Hopswitch-IR.md).
