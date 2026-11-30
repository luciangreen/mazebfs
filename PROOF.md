# Proof: mazebfs

## Specification

`run(G, D)`: D is the length of a shortest 4-connected path through open cells (0) from (0,0) to (H−1, W−1), or −1 if there is none.

## Proof

**Termination.** A cell enters the queue only if it has not been seen, and it is marked as seen at once. There are finitely many cells, so the queue eventually empties.

**Correctness.** The FIFO queue holds cells in nondecreasing order of distance, with every distance in it differing by at most one. So the first time a cell is dequeued, its recorded distance is the true shortest distance; this is the standard BFS invariant, proved by induction on the distance. If the goal is never reached, it is unreachable and the answer is −1.

**Lemmas.** Any path is at least the Manhattan distance long, and on a grid every path to a given cell has the same parity. Removing all the walls can only shorten the shortest path. All three hold on every maze.

**Determinism.** If-then-else on the goal test; findall and sort.

## Lemmas (machine-checked on all 200 pairs)

- `lower_bound_manhattan`
- `parity`
- `walls_only_lengthen`

## Mechanical evidence

1. `run_tests.pl` checks that `run/2` gives exactly one answer for each of the 200 inputs, and that it equals the expected output. The expected outputs were computed from an independent reference specification, not from this code.
2. Every lemma above holds on all 200 pairs.
3. The runner prints `PROVED` only if both checks pass.
