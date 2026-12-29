%% ============================================================
%% Reference question 24: Alpha-beta pruning on a game tree
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q24.pl
%% Or: ?- q24_demo.
%% ============================================================

q24_eval(leaf(V),_,_,V,1).
q24_eval(max([H|T]),A,B,V,N) :- q24_eval(H,A,B,V0,N0),A1 is max(A,V0),q24_max(T,A1,B,V0,N0,V,N).
q24_eval(min([H|T]),A,B,V,N) :- q24_eval(H,A,B,V0,N0),B1 is min(B,V0),q24_min(T,A,B1,V0,N0,V,N).
q24_max([],_,_,V,N,V,N).
q24_max([_|_],A,B,V,N,V,N) :- A>=B,!.
q24_max([H|T],A,B,V0,N0,V,N) :- q24_eval(H,A,B,W,K), V1 is max(V0,W),A1 is max(A,V1),N1 is N0+K,q24_max(T,A1,B,V1,N1,V,N).
q24_min([],_,_,V,N,V,N).
q24_min([_|_],A,B,V,N,V,N) :- A>=B,!.
q24_min([H|T],A,B,V0,N0,V,N) :- q24_eval(H,A,B,W,K),V1 is min(V0,W),B1 is min(B,V1),N1 is N0+K,q24_min(T,A,B1,V1,N1,V,N).
q24_demo :- Tree=max([min([leaf(4),leaf(6)]),min([leaf(2),leaf(9)])]),q24_eval(Tree,-1000000,1000000,V,N),format('Minimax value: ~w; evaluated leaves: ~w of 4~n',[V,N]).

:- initialization(q24_demo).
