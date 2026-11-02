% Symbolic Programming - Lab 1
% Exercise 1
% Recursive addition for positive numbers
add2(s(X), Y, s(Z)) :- add2(X, Y, Z), !.
add2(X+Y, W, Z) :- add2(X, W, V), add2(V, Y, Z), !.
add2(p(X),s(Y),Z) :- add2(X,Y,Z), !.
add2(X,Y+W,Z) :- add2(Y,W,V),add2(X,V,Z), !.
add2(X+Y, W, Z) :- add2(X, Y, V),add2(V, W, Z), !.
add2(0, X, X).


%Exercise 2
% Special cases for zero and predecessor of successor and its reverse
add3(0, p(s(X)), Z) :- add3(0, X, Z), !.
add3(p(s(X)), 0, Z) :- add3(X, 0, Z), !.
add3(0, s(p(X)), Z) :- add3(0, X, Z), !.
add3(s(p(X)), 0, Z) :- add3(X, 0, Z), !.
% Cancellation of s and p
add3(s(X), p(Y), Z) :- add3(X, Y, Z), !.
add3(p(X), s(Y), Z) :- add3(X, Y, Z), !.
% Handling positive successors
add3(s(X), Y, s(Z)) :- add3(X, Y, Z), !.
add3(X, s(Y), s(Z)) :- add3(X, Y, Z), !.
% Handling negative predecessors
add3(p(X), Y, p(Z)) :- add3(X, Y, Z), !.
add3(X, p(Y), p(Z)) :- add3(X, Y, Z), !.
% Handling additions with compound numerals
add3(X+Y, W, Z) :- add3(X, Y, V), add3(V, W, Z), !.
add3(X, Y+W, Z) :- add3(X, Y, V), add3(V, W, Z), !.
% Base case
add3(0, X, X).


%Exercise 3
% Base case
minus(0, 0).
% Cancellation of s and p
minus(s(p(X)), Z) :- minus(X, Z), !.
minus(p(s(X)), Z) :- minus(X, Z), !.
% subtraction for compound numerals
minus(X - Y, Result) :- subtract(X, Y, Temp), minus(Temp, Result), !.
% Transform a positive numeral into its negative counterpart
minus(s(X), p(Y)) :- minus(X, Y), !.
% Transform a negative numeral into its positive counterpart
minus(p(X), s(Y)) :- minus(X, Y), !.


%Exercise 4
% Add4 predicates for handling the "-" notation and compound numerals
add4(-X, Y, Z) :- minus(X, NegX), add4(NegX, Y, Z), !.
add4(X, -Y, Z) :- minus(Y, NegY), add4(X, NegY, Z), !.
add4(X+Y, W, Z) :- add4(X, Y, V), add4(V, W, Z), !.
add4(X, Y+W, Z) :- add4(X, Y, V),add4(V, W, Z), !.
%Fallback to add3 when no "-" notation is involved
add4(X, Y, Z) :- add3(X, Y, Z), !.


%Exercise 5
%subtract(X, -Y, Z) :- add3(X, Y, Z), !.  % When Y is prefixed with -, we simply add it.
subtract(p(0), Result, s(0)) :- var(Result), !.
subtract(p(X), p(Y), Result) :- add4(X, Y, Result), !.
subtract(X, Y, Z) :- minus(Y, NegY), add4(X, NegY, Z), !.
%subtract(X, p(Y), Result) :- add4(X, -Y, Result), !.
%subtract(X, s(Y), Result) :- add4(X, Y, Result), !.
subtract(X, -Y, Z) :- add3(X, Y, Z), !.  % When Y is prefixed with -, we simply add it.
subtract(X, Y, Z) :- minus(Y, NegY), add3(X, NegY, Z).






%Exercise 6
% When X is a number of the form A-B, we compute A+(-B)
add5(X-Y, W, Z) :- minus(Y, NegY), add4(X, NegY, V), add5(V, W, Z), !.
% When W is a number of the form A-B, we compute A+(-B)
add5(X, Y-W, Z) :- minus(W, NegW), add4(Y, NegW, V), add5(X, V, Z), !.
% Reuse logic from add4 for other cases.
add5(X, Y, Z) :- add4(X, Y, Z).
% Handling subtraction when Y is of the form A-B
%subtract2(X, Y-Z, V) :- minus(Z, NegZ),add4(Y, NegZ, Intermediate),subtract(X, Intermediate, V), !.
subtract2(X, Y-Z, V) :- minus(Z, NegZ), add4(Y, NegZ, Intermediate),subtract(X, Intermediate, V), !.
% Reuse logic from subtract for other cases.
subtract2(X, Y, Z) :- subtract(X, Y, Z).
