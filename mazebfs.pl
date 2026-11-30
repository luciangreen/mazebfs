%% mazebfs - Shortest path through a grid maze (BFS)
%% Based on: fingertipmrsnakes (maze half), prologgame
%% Author: Lucian Green, with Claude (Opus 5.5)

run(Grid, D) :-
    length(Grid, H), Grid = [R0|_], length(R0, W), Gy is H - 1, Gx is W - 1,
    bfs([0-0-0], [0-0], Grid, H, W, Gy-Gx, D).

bfs([], _, _, _, _, _, -1).
bfs([Y-X-K|Q], Seen, G, H, W, Goal, D) :-
    (   Y-X == Goal -> D = K
    ;   K1 is K + 1,
        findall(NY-NX, (step(Y, X, NY, NX), NY >= 0, NY < H, NX >= 0, NX < W,
                        open_cell(G, NY, NX), \+ memberchk(NY-NX, Seen)), Ns0),
        sort(Ns0, Ns), append(Seen, Ns, Seen1),
        findall(P-K1, member(P, Ns), New), append(Q, New, Q1),
        bfs(Q1, Seen1, G, H, W, Goal, D)
    ).

step(Y, X, NY, X) :- NY is Y + 1.
step(Y, X, NY, X) :- NY is Y - 1.
step(Y, X, Y, NX) :- NX is X + 1.
step(Y, X, Y, NX) :- NX is X - 1.
open_cell(G, Y, X) :- nth0(Y, G, Row), nth0(X, Row, 0).
