% База фактов о семье

% Предикаты: parent(Parent, Child), male(Person), female(Person)

% Определение родителей
parent(ann, brian).
parent(ann, claire).
parent(ann, david).
parent(michael, brian).
parent(michael, claire).
parent(michael, david).

parent(brian, elizabeth).
parent(brian, frank).
parent(jane, elizabeth).
parent(jane, frank).

parent(claire, george).
parent(harry, george).

parent(david, ian).
parent(kate, ian).

% Определение полов
male(michael).
male(brian).
male(david).
male(frank).
male(george).
male(ian).
male(harry).

female(ann).
female(claire).
female(elizabeth).
female(jane).
female(kate).