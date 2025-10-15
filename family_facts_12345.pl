% База фактов о семье (Family facts database in Prolog)

% Предикаты для обозначения пола
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).
male(frank).

female(anna).
female(beth).
female(diana).
female(eva).
female(grace).
female(helen).

% Предикаты для родительских отношений (parent-child relationships)
parent(anna, bob).
parent(alex, bob).
parent(anna, diana).
parent(alex, diana).
parent(beth, charlie).
parent(bob, charlie).
parent(diana, edward).
parent(david, edward).
parent(diana, grace).
parent(david, grace).
parent(eva, frank).
parent(edward, frank).
parent(eva, helen).
parent(edward, helen).

% Правила для определения родственных связей
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
grandfather(X, Z) :- male(X), parent(X, Y), parent(Y, Z).
grandmother(X, Z) :- female(X), parent(X, Y), parent(Y, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).