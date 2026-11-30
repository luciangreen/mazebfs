% Machine-checked lemmas for mazebfs: each lemma(Name, In, Out) must hold
% for every io(In, Out) pair (see PROOF.md).

lemma_name(lower_bound_manhattan).
lemma_name(parity).
lemma_name(walls_only_lengthen).

lemma(lower_bound_manhattan, G, D) :- length(G, H), G = [R|_], length(R, W), ( D >= 0 -> D >= H + W - 2 ; true ).
lemma(parity, G, D) :- length(G, H), G = [R|_], length(R, W), ( D >= 0 -> (D - (H + W - 2)) mod 2 =:= 0 ; true ).
lemma(walls_only_lengthen, G, D) :- maplist(maplist(zero), G, Open), run(Open, D0), ( D >= 0 -> D >= D0 ; true ).
zero(_, 0).
