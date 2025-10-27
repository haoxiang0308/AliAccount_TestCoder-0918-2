% База фактов Prolog о семье

% Предикаты для родителей
parent(pam, bob).
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Предикаты для женщин
female(pam).
female(liz).
female(ann).
female(pat).

% Предикаты для мужчин
male(tom).
male(bob).
male(jim).

% Предикат для брака
married(tom, pam).

% Предикат для детей (обратный к parent)
child(X, Y) :- parent(Y, X).

% Предикат для бабушек и дедушек
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Предикат для братьев и сестер
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Предикат для братьев
brother(X, Y) :- sibling(X, Y), male(X).

% Предикат для сестер
sister(X, Y) :- sibling(X, Y), female(X).

% Предикат для детей одного поколения
first_cousin(X, Y) :- parent(P1, X), parent(P2, Y), sibling(P1, P2).