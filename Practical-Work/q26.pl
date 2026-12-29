%% ============================================================
%% Reference question 26: Min-max scaling and standardization
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q26.pl
%% Or: ?- q26_demo.
%% ============================================================

q26_mean(List,M) :- List=[_|_],sum_list(List,S),length(List,N),M is S/N.
q26_minmax(List,Out) :- List=[_|_],min_list(List,Min),max_list(List,Max),R is Max-Min,
    findall(Y,(member(X,List),(R=:=0->Y=0;Y is (X-Min)/R)),Out).
q26_standardize(List,Out) :- q26_mean(List,M),
    findall(D,(member(X,List),D is (X-M)^2),Squared),q26_mean(Squared,V),SD is sqrt(V),
    findall(Z,(member(X,List),(SD=:=0->Z=0;Z is (X-M)/SD)),Out).
q26_demo :- Data=[10,20,30,40,50],q26_minmax(Data,A),q26_standardize(Data,B),format('Scaled: ~w~nStandardized: ~w~n',[A,B]).

:- initialization(q26_demo).
