%% ============================================================
%% Reference question 21: Uncertain reasoning with certainty factors
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q21.pl
%% Or: ?- q21_demo.
%% ============================================================

q21_factor(E,R,CF) :- between_cf(E),between_cf(R),CF is E*R.
between_cf(X) :- number(X),X>= -1,X=<1.
q21_combine(A,B,C) :-
    between_cf(A),between_cf(B),
    ( A>=0,B>=0 -> C is A+B*(1-A)
    ; A=<0,B=<0 -> C is A+B*(1+A)
    ; D is 1-min(abs(A),abs(B)),D>0,C is (A+B)/D
    ).
q21_demo :- q21_factor(0.7,0.8,A),q21_factor(0.6,0.9,B),q21_combine(A,B,C),format('Combined confidence: ~4f~n',[C]).

:- initialization(q21_demo).
