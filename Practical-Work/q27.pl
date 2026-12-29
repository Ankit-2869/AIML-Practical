%% ============================================================
%% Reference question 27: Predict examination outcome (classroom model)
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q27.pl
%% Or: ?- q27_demo.
%% ============================================================

% Illustrative prediction, not university eligibility rules.
q27_outcome(Attendance,Marks,Outcome) :-
    number(Attendance),number(Marks),Attendance>=0,Attendance=<100,Marks>=0,Marks=<40,
    (Attendance>=75,Marks>=18->Outcome=pass;Outcome=at_risk).
q27_demo :- q27_outcome(81,23,A),q27_outcome(68,25,B),format('Student A: ~w; student B: ~w~n',[A,B]).

:- initialization(q27_demo).
