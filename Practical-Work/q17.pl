%% ============================================================
%% Reference question 17: Rule-based eligibility checker (toy example)
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q17.pl
%% Or: ?- q17_demo.
%% ============================================================

% Fictional classroom eligibility rules, not actual legal requirements.
q17_eligible(vote,Age,Resident,yes) :- Age>=18,Resident==yes.
q17_eligible(driving_test,Age,_,Training) :- Age>=18,Training==yes.
q17_eligible(adult_program,Age,_,_) :- Age>=18.
q17_result(Service,Age,R,T,Result) :- (q17_eligible(Service,Age,R,T)->Result=eligible;Result=not_eligible).
q17_demo :- q17_result(vote,20,yes,yes,V),q17_result(driving_test,17,yes,yes,D),format('Voting: ~w; driving test: ~w~n',[V,D]).

:- initialization(q17_demo).
