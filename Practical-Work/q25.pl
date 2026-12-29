%% ============================================================
%% Reference question 25: Naive Bayes classifier from sample data
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q25.pl
%% Or: ?- q25_demo.
%% ============================================================

% Small synthetic training set; class and categorical features.
q25_row(yes,round,sweet). q25_row(yes,round,sweet). q25_row(yes,round,sour).
q25_row(no,long,sour). q25_row(no,long,sour). q25_row(no,round,sour).
q25_count(Goal,N) :- findall(1,Goal,X),length(X,N).
q25_score(Class,Shape,Taste,S) :-
    member(Class,[yes,no]),q25_count(q25_row(_,_,_),Total),q25_count(q25_row(Class,_,_),C),
    q25_count(q25_row(Class,Shape,_),A),q25_count(q25_row(Class,_,Taste),B),
    S is (C/Total)*((A+1)/(C+2))*((B+1)/(C+2)).
q25_classify(Shape,Taste,Winner) :-
    memberchk(Shape,[round,long]),memberchk(Taste,[sweet,sour]),
    findall(S-C,q25_score(C,Shape,Taste,S),Scores),keysort(Scores,Sorted),last(Sorted,_-Winner).
q25_demo :- q25_classify(round,sweet,C),format('Predicted class: ~w~n',[C]).

:- initialization(q25_demo).
