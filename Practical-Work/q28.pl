%% ============================================================
%% Reference question 28: Bias-variance trade-off with classifier constraints
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q28.pl
%% Or: ?- q28_demo.
%% ============================================================

% Different threshold choices on two small training samples.
q28_predict(X,T,P) :- (X>=T->P=1;P=0).
q28_error(Data,T,Count) :- findall(1,(member(X-Y,Data),q28_predict(X,T,P),P=\=Y),Miss),length(Miss,Count).
q28_fit(Data,T) :- findall(E-C,(between(1,9,C),q28_error(Data,C,E)),Scores),keysort(Scores,[_-T|_]).
q28_demo :-
    TrainA=[1-0,3-0,4-1,7-1],TrainB=[1-0,5-0,6-1,9-1],Test=[2-0,4-0,5-1,8-1],
    q28_fit(TrainA,A),q28_fit(TrainB,B),q28_error(Test,A,EA),q28_error(Test,B,EB),q28_error(Test,5,EC),q28_error(Test,8,ED),
    format('Fitted thresholds: ~w / ~w; test errors: ~w / ~w~nFixed threshold 5 test errors: ~w; constrained threshold 8 errors: ~w~n',[A,B,EA,EB,EC,ED]).

:- initialization(q28_demo).
