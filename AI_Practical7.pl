% ----- Graph -----
graph(0,1,10). graph(0,2,15). graph(0,3,20).
graph(1,0,10). graph(1,2,35). graph(1,3,25).
graph(2,0,15). graph(2,1,35). graph(2,3,30).
graph(3,0,20). graph(3,1,25). graph(3,2,30).

% ----- Permutation -----
permute([],[]).
permute(L,[H|T]) :- select(H,L,R), permute(R,T).

% ----- Path Cost -----
path_cost([A,B|T],C) :- graph(A,B,X), path_cost([B|T],Y), C is X+Y.
path_cost([A,B],C) :- graph(A,B,C).

% ----- TSP -----
tsp(Start,MinCost) :-
    setof(V, graph(Start,V,_), Vs0),
    delete(Vs0,Start,Vs),
    findall(Cost,
        ( permute(Vs,P),
          append(P,[Start],Path),
          path_cost([Start|Path],Cost)
        ),
      Costs),
    min_list(Costs,MinCost).

