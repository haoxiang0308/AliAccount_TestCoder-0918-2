% База фактов о семье (Family Facts in Prolog)

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(дмитрий).

% Женщины
female(мария).
female(анна).
female(ольга).
female(екатерина).
female(наташа).

% Родительские отношения
parent(иван, пётр).
parent(иван, ольга).
parent(мария, пётр).
parent(мария, ольга).
parent(пётр, андрей).
parent(пётр, екатерина).
parent(анна, андрей).
parent(анна, екатерина).
parent(сергей, дмитрий).
parent(ольга, дмитрий).
parent(екатерина, наташа).
parent(дмитрий, наташа).

% Предикат для определения отца
father(Father, Child) :-
    male(Father),
    parent(Father, Child).

% Предикат для определения матери
mother(Mother, Child) :-
    female(Mother),
    parent(Mother, Child).

% Предикат для определения ребенка
child(Child, Parent) :-
    parent(Parent, Child).

% Предикат для определения брата
brother(Brother, Person) :-
    male(Brother),
    parent(Parent, Brother),
    parent(Parent, Person),
    Brother \= Person.

% Предикат для определения сестры
sister(Sister, Person) :-
    female(Sister),
    parent(Parent, Sister),
    parent(Parent, Person),
    Sister \= Person.

% Предикат для определения бабушки
grandmother(Grandmother, Grandchild) :-
    female(Grandmother),
    parent(Grandmother, Parent),
    parent(Parent, Grandchild).

% Предикат для определения дедушки
grandfather(Grandfather, Grandchild) :-
    male(Grandfather),
    parent(Grandfather, Parent),
    parent(Parent, Grandchild).

% Предикат для определения бабушки или дедушки
grandparent(Grandparent, Grandchild) :-
    parent(Grandparent, Parent),
    parent(Parent, Grandchild).

% Предикат для определения супругов
spouse(Person1, Person2) :-
    parent(Person1, Child),
    parent(Person2, Child),
    Person1 \= Person2,
    male(Person1),
    female(Person2).
spouse(Person1, Person2) :-
    parent(Person1, Child),
    parent(Person2, Child),
    Person1 \= Person2,
    male(Person2),
    female(Person1).