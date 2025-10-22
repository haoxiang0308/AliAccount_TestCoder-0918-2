% Family facts database in Prolog

% Parent predicates
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, olga).
parent(maria, sergey).
parent(ivan, natalia).
parent(ivan, alexei).
parent(olga, dmitry).
parent(olga, ekaterina).
parent(sergey, viktor).
parent(sergey, svetlana).
parent(natalia, artem).
parent(alexei, elena).

% Gender predicates
male(petr).
male(ivan).
male(sergey).
male(alexei).
male(dmitry).
male(artem).
male(viktor).

female(anna).
female(maria).
female(olga).
female(natalia).
female(ekaterina).
female(elena).
female(svetlana).

% Marriage predicates
married(anna, petr).
married(petr, anna).
married(maria, ivan).
married(ivan, maria).
married(olga, sergey).
married(sergey, olga).
married(natalia, alexei).
married(alexei, natalia).

% Rules
father(Father, Child) :- parent(Father, Child), male(Father).
mother(Mother, Child) :- parent(Mother, Child), female(Mother).
grandparent(Grandparent, Grandchild) :- parent(Grandparent, X), parent(X, Grandchild).
grandfather(Grandfather, Grandchild) :- grandparent(Grandfather, Grandchild), male(Grandfather).
grandmother(Grandmother, Grandchild) :- grandparent(Grandmother, Grandchild), female(Grandmother).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(X, Y) :- sibling(X, Y), male(X).
sister(X, Y) :- sibling(X, Y), female(X).