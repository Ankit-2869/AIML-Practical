%% ============================================================
%% Reference question 11: Map Coloring CSP with backtracking
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q11.pl
%% Or: ?- q11_demo.
%% ============================================================

q11_color(red). q11_color(green). q11_color(blue).
q11_map([a-A,b-B,c-C,d-D]) :-
    q11_color(A),q11_color(B), A \= B,
    q11_color(C), C \= A, C \= B,
    q11_color(D), D \= B, D \= C.
q11_demo :- once(q11_map(Assignment)), format('Valid coloring: ~w~n',[Assignment]).

:- initialization(q11_demo).
