%% ============================================================
%% Reference question 08: A* optimal path search
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q08.pl
%% Or: ?- q08_demo.
%% ============================================================

q08_edge(s,a,2). q08_edge(s,b,4). q08_edge(a,c,2). q08_edge(b,c,1). q08_edge(c,g,3). q08_edge(a,g,9).
q08_h(s,6). q08_h(a,4). q08_h(b,3). q08_h(c,3). q08_h(g,0).
q08_astar(S,G,Path,Cost) :- q08_h(S,H), q08_open([H-node(0,[S])],G,R,Cost), reverse(R,Path).
q08_open([_-node(C,[G|R])|_],G,[G|R],C) :- !.
q08_open([_-node(C,[N|R])|Rest],G,Path,Cost) :-
    findall(F-node(G2,[M,N|R]),(q08_edge(N,M,W),\+ memberchk(M,[N|R]),G2 is C+W,q08_h(M,H),F is G2+H),Next),
    append(Rest,Next,All),keysort(All,Sorted),q08_open(Sorted,G,Path,Cost).
q08_demo :- q08_astar(s,g,P,C), format('Optimal path: ~w; cost: ~w~n',[P,C]).

:- initialization(q08_demo).
