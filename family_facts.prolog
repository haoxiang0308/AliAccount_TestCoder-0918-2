% База фактов о семье (Family facts database in Prolog)

% Предикаты для определения пола
male(alexei).
male(alexander).
male(dmitry).
male(sergei).
male(ivan).
female(maria).
female(anna).
female(ekaterina).
female(olga).
female(tatiana).

% Семейные отношения
parent(alexei, alexander).
parent(alexei, dmitry).
parent(maria, alexander).
parent(maria, dmitry).
parent(alexander, sergei).
parent(alexander, ivan).
parent(anna, sergei).
parent(anna, ivan).
parent(dmitry, ekaterina).
parent(olga, ekaterina).
parent(ekaterina, tatiana).

% Правила для определения отношений
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
grandfather(Grandfather, Grandchild) :- parent(Grandfather, X), parent(X, Grandchild), male(Grandfather).
grandmother(Grandmother, Grandchild) :- parent(Grandmother, X), parent(X, Grandchild), female(Grandmother).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).