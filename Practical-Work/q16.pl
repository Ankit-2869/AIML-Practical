%% ============================================================
%% Reference question 16: Semantic network and forward chaining
%% Ankit Kumar | Semester III | AIML practical study
%% Independent implementation assisted by AI; review before submission.
%% Run: swipl q16.pl
%% Or: ?- q16_demo.
%% ============================================================

q16_base([isa(robot,machine),isa(machine,object),isa(drone,machine),property(machine,uses_energy),property(object,occupies_space)]).
q16_derive(F,isa(X,Z)) :- member(isa(X,Y),F),member(isa(Y,Z),F).
q16_derive(F,property(X,P)) :- member(isa(X,Y),F),member(property(Y,P),F).
q16_closure(F,All) :-
    findall(New,q16_derive(F,New),NewFacts),append(F,NewFacts,Both),sort(Both,Next),sort(F,Old),
    ( Old == Next -> All=Next ; q16_closure(Next,All) ).
q16_demo :- q16_base(F),q16_closure(F,All),forall(member(property(robot,P),All),format('Robot property: ~w~n',[P])).

:- initialization(q16_demo).
