% База фактов Prolog о семье

% Предикаты: parent(Родитель, Ребенок), male(Имя), female(Имя)
% Отношения: father, mother, son, daughter, sibling, grandparent, uncle, aunt

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).

% Женщины
female(anna).
female(beth).
female(cathy).
female(diana).

% Родители
parent(alex, bob).
parent(alex, cathy).
parent(beth, bob).
parent(beth, cathy).
parent(charlie, david).
parent(cathy, david).

% Определение отца
father(Father, Child) :- parent(Father, Child), male(Father).

% Определение матери
mother(Mother, Child) :- parent(Mother, Child), female(Mother).

% Определение сына
son(Child, Parent) :- parent(Parent, Child), male(Child).

% Определение дочери
daughter(Child, Parent) :- parent(Parent, Child), female(Child).

% Определение брата или сестры
sibling(X, Y) :- parent(P, X), parent(P, Y), X \= Y.

% Определение бабушки или дедушки
grandparent(GrandParent, GrandChild) :- parent(GrandParent, Parent), parent(Parent, GrandChild).

% Определение дяди
uncle(Uncle, NieceNephew) :- parent(Parent, NieceNephew), sibling(Uncle, Parent), male(Uncle).

% Определение тети
aunt(Aunt, NieceNephew) :- parent(Parent, NieceNephew), sibling(Aunt, Parent), female(Aunt).
