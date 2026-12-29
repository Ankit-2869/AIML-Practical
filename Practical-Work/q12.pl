%% ============================================================
%% Reference question 12: N-Queens CSP with backtracking
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q12.pl
%% Or: ?- q12_demo.
%% ============================================================

q12_queens(N,Queens) :- integer(N),N>0,numlist(1,N,Columns),q12_place(Columns,[],Reversed),reverse(Reversed,Queens).
q12_place([],Placed,Placed).
q12_place(Cols,Placed,Answer) :-
    select(C,Cols,Rest),q12_safe(C,Placed,1),q12_place(Rest,[C|Placed],Answer).
q12_safe(_,[],_).
q12_safe(C,[Q|Rest],D) :- C =\= Q, abs(C-Q) =\= D, D1 is D+1,q12_safe(C,Rest,D1).
q12_demo :- once(q12_queens(4,Q)),format('4-Queens columns per row: ~w~n',[Q]).

:- initialization(q12_demo).
