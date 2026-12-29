%% ============================================================
%% Reference question 19: Bayes theorem: posterior probability
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q19.pl
%% Or: ?- q19_demo.
%% ============================================================

% Hypothetical diagnostic parameters, not medical advice.
q19_probability(P) :- number(P),P>=0,P=<1.
q19_posterior(Prior,Sensitivity,FalsePositive,Posterior) :-
    maplist(q19_probability,[Prior,Sensitivity,FalsePositive]),
    Hit is Prior*Sensitivity, Evidence is Hit+(1-Prior)*FalsePositive,Evidence>0,
    Posterior is Hit/Evidence.
q19_demo :- q19_posterior(0.02,0.9,0.1,P),format('Posterior probability: ~6f~n',[P]).

:- initialization(q19_demo).
