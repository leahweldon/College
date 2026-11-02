% Problem 1
% Define the DCG for a string followed by its reverse
s --> [0].                % A string consisting of a single 0 is its own reverse.
s --> a(X), s, a(X).        % A string XsY where X and Y are the same and s is a string followed by its reverse.
% Rules for the terminal elements
a(1) --> [1].
a(2) --> [2].
a(3) --> [3].


% Problem 2
% Predicate to ensure all elements in a list are unique
all_unique([]).                        % An empty list is considered to have all unique elements
all_unique([H|T]) :- not(member(H, T)), all_unique(T). % The head of the list should not be in tail


% Predicate to check neighborhood constraints
nbd([h(C1,N1,P1), h(C2,N2,P2), h(C3,N3,P3)], []) :-
    % Define the domain of colors, nationalities, pets
    Colors = [red, blue, green],
    Nats = [english, spanish, japanese],
    Pets = [snail, jaguar, zebra],
    
    % Ensure the given houses have valid attributes
    member(C1, Colors), member(C2, Colors), member(C3, Colors),
    member(N1, Nats), member(N2, Nats), member(N3, Nats),
    member(P1, Pets), member(P2, Pets), member(P3, Pets),


    % Check for uniqueness among attributes
    all_unique([C1, C2, C3]),
    all_unique([N1, N2, N3]),
    all_unique([P1, P2, P3]).


% Problem 3
% Generate Fibonacci sequence in a list
fib(L, []) :- L = [0, 1 | Rest], fib_sequence(Rest, 0, 1).
% Helper predicate to recursively compute Fib sequence
fib_sequence([], _, _). % Base case - empty list
fib_sequence([F2 | Rest], F0, F1) :-
    F2 is F0 + F1,                 % Compute next Fibonacci number
    fib_sequence(Rest, F1, F2). % Recursive call


%Problem 4
% Finite Automaton Transition Rules
tran(q0, 0, q0).
tran(q0, 1, q0).
tran(q0, 1, q1).
tran(q1, 0, q2).
tran(q1, 1, q2).
tran(q2, 0, q3).
tran(q2, 1, q3).


% Final State
final(q3).


% Acceptance predicate using finite automaton
accept(L) :- steps(q0, L, F), final(F).


% Steps through the string according to the finite automaton
steps(Q, [], Q).
steps(Q, [H|T], Q2) :- tran(Q, H, Qn), steps(Qn, T, Q2).


% DCG Rules
q0 --> [0], q0.
q0 --> [1], q0.
q0 --> [0], q1.
q0 --> [1], q1.
q1 --> [1], q2.
q2 --> [0], q3.
q2 --> [1], q3.
q3 --> [0], q4.
q3 --> [1], q4.
%q3 --> [].
q3 --> [_], { fail }. % Explicit failure to force backtracking
q4 --> [].


% Numeral definition for representing numbers
numeral(0).
numeral(succ(X)) :- numeral(X).


% Predicate to check if string belongs to L3 and its length
l3(String, Numeral) :-
    convert_length_to_number(Numeral, Len), % Convert numeral to number
    Len >= 3, % Ensure string has length of at least 3
    length(String, Len), % Unify String with list of correct length
    q0(String, []). % Check if String belongs to L3


% Convert numeral format to actual length
convert_length_to_number(0, 0).
convert_length_to_number(succ(X), N) :-
    convert_length_to_number(X, N1),
    N is N1 + 1.
