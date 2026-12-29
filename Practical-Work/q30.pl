%% ============================================================
%% Reference question 30: Toy classifier and precision, recall, F1
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q30.pl
%% Or: ?- q30_demo.
%% ============================================================

% Synthetic loan-approval classroom example only; not a lending decision tool.
q30_predict(Income,Score,Prediction) :- (Income>=6,Score>=720->Prediction=1;Prediction=0).
q30_case(8,760,1). q30_case(7,740,1). q30_case(4,690,0).
q30_case(9,730,0). q30_case(5,760,1). q30_case(3,600,0).
q30_count(Predicted,Actual,N) :- findall(1,(q30_case(I,S,Actual),q30_predict(I,S,Predicted)),L),length(L,N).
q30_ratio(A,B,R) :- (B=:=0->R=0;R is A/B).
q30_metrics(P,R,F) :-
    q30_count(1,1,TP),q30_count(1,0,FP),q30_count(0,1,FN),
    PS is TP+FP,RS is TP+FN,q30_ratio(TP,PS,P),q30_ratio(TP,RS,R),
    Num is 2*P*R,Den is P+R,q30_ratio(Num,Den,F).
q30_demo :- q30_metrics(P,R,F),format('Precision: ~4f; recall: ~4f; F1: ~4f~n',[P,R,F]).

:- initialization(q30_demo).
