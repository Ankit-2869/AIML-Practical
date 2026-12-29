%% ============================================================
%% Reference question 20: Burglary-alarm Bayesian network
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q20.pl
%% Or: ?- q20_demo.
%% ============================================================

q20_binary(yes,P,P).
q20_binary(no,P,Q) :- Q is 1-P.
q20_alarm(yes,yes,0.95). q20_alarm(yes,no,0.94).
q20_alarm(no,yes,0.29). q20_alarm(no,no,0.001).
q20_call(yes,0.90,0.70). q20_call(no,0.05,0.01).
q20_joint(B,E,A,J,M,P) :-
    q20_binary(B,0.001,PB),q20_binary(E,0.002,PE),
    q20_alarm(B,E,AlarmP),q20_binary(A,AlarmP,PA),
    q20_call(A,JP,MP),q20_binary(J,JP,PJ),q20_binary(M,MP,PM),
    P is PB*PE*PA*PJ*PM.
q20_demo :- q20_joint(yes,no,yes,yes,yes,P),format('Joint probability: ~9f~n',[P]).

:- initialization(q20_demo).
