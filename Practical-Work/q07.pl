%% ============================================================
%% Reference question 07: Greedy Best-First Search
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q07.pl
%% Or: ?- q07_demo.
%% ============================================================

q07_edge(s,a). q07_edge(s,b). q07_edge(a,c). q07_edge(b,d). q07_edge(c,g). q07_edge(d,g).
q07_h(s,5). q07_h(a,2). q07_h(b,4). q07_h(c,1). q07_h(d,3). q07_h(g,0).
q07_search(S,G,Path) :- q07_h(S,H), q07_queue([H-[S]],G,[],Rev), reverse(Rev,Path).
q07_queue([_-[G|Rest]|_],G,_,[G|Rest]) :- !.
q07_queue([_-[N|Rest]|Other],G,Seen,Path) :-
    ( memberchk(N,Seen) -> q07_queue(Other,G,Seen,Path)
    ; findall(H-[M,N|Rest], (q07_edge(N,M), \+ memberchk(M,[N|Seen]), q07_h(M,H)),Next),
      append(Other,Next,All), keysort(All,Sorted), q07_queue(Sorted,G,[N|Seen],Path)
    ).
q07_demo :- q07_search(s,g,P), format('Greedy path: ~w~n',[P]).

:- initialization(q07_demo).
