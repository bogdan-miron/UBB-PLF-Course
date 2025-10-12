% Position starts from 1

insert_at(E, L, 1, [E|L]).
insert_at(E, [H|T], N, [H|R]) :-
    N > 1,
    N1 is N - 1,
    insert_at(E, T, N1, R).


gcd(A, 0, A) :- A > 0.
gcd(A, B, GCD) :-
    B > 0,
    R is A mod B,
    gcd(B, R, GCD).

% GCD of a list with one element
gcd_list([X], X) :- X > 0.

% GCD of a list with multiple elements
gcd_list([H|T], GCD) :-
    gcd_list(T, GCD_T),
    gcd(H, GCD_T, GCD).


% ?- insert_at(5, [1,2,3,4], 3, R).
% R = [1, 2, 5, 3, 4].
%
% ?- insert_at(x, [a,b,c], 1, R).
% R = [x, a, b, c].
%
% ?- gcd_list([12, 18, 24], GCD).
% GCD = 6.
