arc([H|T], Node, Cost, KB) :- member([H|B], KB), append(B, T, Node), length(B, L), Cost is 1 + L/(L + 1).


heuristic(Node, H) :- length(Node, H).


goal([]). 


add2frontier(Children, Frontier, NewFrontier) :- append(Frontier, Children, NewFrontier).


score_frontier([], []).
score_frontier([[Node, Path, Cost]|Rest], [Score-[Node, Path, Cost]|ScoredRest]) :-
    heuristic(Node, H),
    Score is Cost + H,
    score_frontier(Rest, ScoredRest).

unscore_frontier([], []).
unscore_frontier([_-Entry|Rest], [Entry|Entries]) :-
    unscore_frontier(Rest, Entries).

sort_frontier(Frontier, SortedFrontier) :-
    score_frontier(Frontier, ScoredFrontier),
    keysort(ScoredFrontier, SortedScoredFrontier),
    unscore_frontier(SortedScoredFrontier, SortedFrontier).


astar(Node, Path, Cost, KB) :- search([[Node, [], 0]], Path, Cost, KB).


% Checks for goal state and finalizes path and cost
search([[Node, Path, Cost]|_], FinalPath, Cost, _) :- 
    goal(Node), 
    reverse([Node|Path], FinalPath).


% Main search loop 
search([[Node, Path, Cost]|More], FinalPath, FinalCost, KB) :-
    findall([X, [Node|Path], NewCost], 
            (arc(Node, X, StepCost, KB), NewCost is Cost + StepCost), 
            Children),
    add2frontier(Children, More, NewFrontier),
    sort_frontier(NewFrontier, SortedFrontier),
    search(SortedFrontier, FinalPath, FinalCost, KB).
