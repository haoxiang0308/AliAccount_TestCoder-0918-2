% База фактов о семье (Family facts database in Prolog)

% Предикаты для родителей
parent(anna, maria).
parent(anna, ivan).
parent(petr, maria).
parent(petr, ivan).
parent(maria, dmitriy).
parent(maria, ekaterina).
parent(ivan, alexei).
parent(ivan, olga).
parent(dmitriy, svetlana).
parent(dmitriy, andrey).

% Предикаты для бабушек и дедушек
grandparent(anna, dmitriy).
grandparent(anna, ekaterina).
grandparent(anna, alexei).
grandparent(anna, olga).
grandparent(petr, dmitriy).
grandparent(petr, ekaterina).
grandparent(petr, alexei).
grandparent(petr, olga).
grandparent(maria, svetlana).
grandparent(maria, andrey).

% Пол
male(petr).
male(ivan).
male(dmitriy).
male(alexei).
male(andrey).

female(anna).
female(maria).
female(ekaterina).
female(olga).
female(svetlana).

% Браки
married(anna, petr).
married(petr, anna).
married(maria, dmitriy).
married(dmitriy, maria).
married(ivan, olga).

% Брат и сестра
sibling(maria, ivan).
sibling(ivan, maria).
sibling(dmitriy, ekaterina).
sibling(ekaterina, dmitriy).
sibling(alexei, olga).
sibling(olga, alexei).

% Дедушка/бабушка отношения
grandfather(X, Y) :- male(X), grandparent(X, Y).
grandmother(X, Y) :- female(X), grandparent(X, Y).

% Отец/мать отношения
father(X, Y) :- male(X), parent(X, Y).
mother(X, Y) :- female(X), parent(X, Y).

% Дядя/тетя отношения
uncle(X, Y) :- male(X), parent(Z, Y), sibling(X, Z).
aunt(X, Y) :- female(X), parent(Z, Y), sibling(X, Z).