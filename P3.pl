% Predicate to generate sequences from 1 to n with absolute difference >= m
valid_sequence(N, M, Sequence) :-
    range(1, N, Numbers),
    permutation(Numbers, Sequence),
    check_difference(Sequence, M).

% Generate list of numbers from Start to End
range(Start, End, [Start]) :- Start = End.
range(Start, End, [Start|Rest]) :-
    Start < End,
    Next is Start + 1,
    range(Next, End, Rest).

% Check if consecutive elements have difference >= M
check_difference([], _).
check_difference([_], _).
check_difference([X, Y|Rest], M) :-
    abs(X - Y) >= M,
    check_difference([Y|Rest], M).

% Tests:
% valid_sequence(4, 2, Sequence)

% valid_sequence(3, 2, Sequence)

% valid_sequence(5, 2, Sequence)
