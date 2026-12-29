%% ============================================================
%% Reference question 29: Accuracy from a confusion matrix
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q29.pl
%% Or: ?- q29_demo.
%% ============================================================

q29_accuracy(TP,TN,FP,FN,A) :-
    maplist(q29_nonnegative,[TP,TN,FP,FN]),Total is TP+TN+FP+FN,Total>0,
    A is 100*(TP+TN)/Total.
q29_nonnegative(N) :- integer(N),N>=0.
q29_demo :- q29_accuracy(43,37,8,12,A),format('Accuracy: ~2f percent~n',[A]).

:- initialization(q29_demo).
