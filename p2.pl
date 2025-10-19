
% problem a): Insert value E after positions 1, 3, 7, 15, etc.
% positions are 2^n - 1 (1, 3, 7, 15, 31, ...)


% insert_at_positions(List, Value, Result)
insert_at_positions(List, E, Result) :-
    insert_at_pos(List, E, 1, 1, Result).

% insert_at_pos(List, Value, CurrentPos, NextInsertPos, Result)
% base case: empty list
insert_at_pos([], _, _, _, []).

% Case: current position matches next insert position
insert_at_pos([H|T], E, Pos, Pos, [H, E|Rest]) :-
    NextPos is Pos + 1,
    NextInsert is Pos * 2 + 1,  % Next insert position: 2^n - 1 pattern
    insert_at_pos(T, E, NextPos, NextInsert, Rest).

% Case: current position doesn't match insert position
insert_at_pos([H|T], E, Pos, NextInsert, [H|Rest]) :-
    Pos \= NextInsert, % if Pos and NextInsert are different
    NextPos is Pos + 1,
    insert_at_pos(T, E, NextPos, NextInsert, Rest).


% problem b): Heterogeneous list with sublists
% Insert value before each sublist into that sublist at positions 1, 3, 7, 15

process_hetero(List, Result) :-
    process_hetero_helper(List, 0, Result).

% process_hetero_helper(List, LastNumber, Result)
% base case: empty list
process_hetero_helper([], _, []).

% current element is a number
process_hetero_helper([H|T], _, [H|Rest]) :-
    number(H),
    \+ is_list(H),
    process_hetero_helper(T, H, Rest).

% current element is a list
process_hetero_helper([H|T], LastNum, [ProcessedList|Rest]) :-
    is_list(H),
    insert_at_positions(H, LastNum, ProcessedList),
    process_hetero_helper(T, LastNum, Rest).



test_a :-
    write('Testing Problem A:'), nl,
    insert_at_positions([1, 2, 3, 4, 5, 6, 7, 8, 9, 10], 0, Result1),
    write('Input: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10], Value: 0'), nl,
    write('Output: '), write(Result1), nl, nl,
    
    insert_at_positions([a, b, c, d, e, f, g, h], x, Result2),
    write('Input: [a, b, c, d, e, f, g, h], Value: x'), nl,
    write('Output: '), write(Result2), nl, nl.

test_b :-
    write('Testing Problem B:'), nl,
    process_hetero([1, [2, 3], 7, [4, 1, 4], 3, 6, [7, 5, 1, 3, 9, 8, 2, 7], 5], Result),
    write('Input: [1, [2, 3], 7, [4, 1, 4], 3, 6, [7, 5, 1, 3, 9, 8, 2, 7], 5]'), nl,
    write('Output: '), write(Result), nl.

test_all :-
    test_a,
    test_b.


% ?- insert_at_positions([1,2,3,4,5,6,7,8], 0, R).
% ?- process_hetero([1, [2, 3], 7, [4, 1, 4]], R).