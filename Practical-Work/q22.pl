%% ============================================================
%% Reference question 22: Weather prediction using naive Bayesian scores
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q22.pl
%% Or: ?- q22_demo.
%% ============================================================

% Illustrative probabilities, not real weather forecasts.
q22_prior(rain,0.35). q22_prior(sun,0.40). q22_prior(cloud,0.25).
q22_likelihood(rain,cool,humid,0.7,0.8).
q22_likelihood(sun,cool,humid,0.2,0.15).
q22_likelihood(cloud,cool,humid,0.5,0.6).
q22_predict(T,H,Ranked) :-
    findall(S-W,(q22_prior(W,P),q22_likelihood(W,T,H,L1,L2),S is P*L1*L2),Scores),
    pairs_keys(Scores,Values),sum_list(Values,Total),Total>0,
    findall(N-W,(member(S-W,Scores),N is S/Total),Normalized),
    keysort(Normalized,Ascending),reverse(Ascending,Ranked).
q22_demo :- q22_predict(cool,humid,[P-W|Rest]),format('Prediction: ~w (~4f); alternatives: ~w~n',[W,P,Rest]).

:- initialization(q22_demo).
