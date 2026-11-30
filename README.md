# mazebfs

Shortest path through a grid maze (BFS)

Finds the length of the shortest path from the top-left to the bottom-right of a 0/1 grid maze (1 is a wall), moving up, down, left and right, by breadth-first search. It returns −1 if there is no path.

Based on: fingertipmrsnakes (maze half), prologgame

## Usage

```prolog
?- consult('mazebfs.pl').

?- run([[0,0],[0,0]], Out).
Out = 2.

?- run([[0,1],[1,0]], Out).
Out = (-1).

?- run([[0,0,0],[1,1,0],[0,0,0]], Out).
Out = 4.

```

## Tests and proof

```
swipl run_tests.pl
```

Runs the 200 input/output pairs in `io.pl`, checking that each answer is correct and is the only answer, then checks the lemmas in `lemmas.pl` on every pair. See `PROOF.md` for the correctness and termination proof.

## Files

- `mazebfs.pl` — the program (`run/2` is the entry point)
- `io.pl` — 200 input/output pairs
- `lemmas.pl` — machine-checked lemmas
- `run_tests.pl` — test and lemma runner
- `PROOF.md` — proof of correctness and termination
