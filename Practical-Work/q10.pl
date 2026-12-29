%% ============================================================
%% Reference question 10: Simulated Annealing optimization
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q10.pl
%% Or: ?- q10_demo.
%% ============================================================

:- use_module(library(random)).
% Maximize a function with a local and a global peak.
q10_score(X,V) :- V is max(12-(X-3)^2,20-(X-9)^2).
q10_anneal(Start,Steps,Best,Value) :- q10_score(Start,V), q10_iter(Steps,Start,V,Start,V,8.0,Best,Value).
q10_iter(0,_,_,Best,Score,_,Best,Score) :- !.
q10_iter(K,X,V,B,BV,T,Best,Value) :-
    random_member(D,[-2,-1,1,2]), N is max(0,min(12,X+D)), q10_score(N,NV),
    Delta is NV-V, random(R),
    ( (Delta >= 0 ; R < exp(Delta/T)) -> Cur=N, CV=NV ; Cur=X, CV=V ),
    ( CV > BV -> B1=Cur, BV1=CV ; B1=B, BV1=BV ),
    K1 is K-1, T1 is max(0.001,T*0.99), q10_iter(K1,Cur,CV,B1,BV1,T1,Best,Value).
q10_demo :- set_random(seed(21)), q10_anneal(3,500,B,V), format('Best encountered x=~w; score=~w~n',[B,V]).

:- initialization(q10_demo).
