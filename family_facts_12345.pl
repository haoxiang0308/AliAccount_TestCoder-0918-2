% Family facts in Prolog

% Gender facts
male(john).
male(mike).
male(david).
male(robert).
female(ann).
female(lisa).
female(susan).
female(jane).

% Parent-child relationships
parent(john, mike).
parent(john, lisa).
parent(ann, mike).
parent(ann, lisa).
parent(mike, david).
parent(mike, jane).
parent(susan, david).
parent(susan, jane).
parent(robert, ann).

% Derived relationships
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).
grandfather(X, Z) :- male(X), grandparent(X, Z).
grandmother(X, Z) :- female(X), grandparent(X, Z).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- male(X), sibling(X, Y).
sister(X, Y) :- female(X), sibling(X, Y).