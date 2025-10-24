% База фактов о семье (Family Facts Database)

% Мужчины
male(alex).
male(bob).
male(charlie).
male(david).
male(edward).

% Женщины
female(anna).
female(beth).
female(claire).
female(diana).
female(elena).

% Родители (parent/2: parent(родитель, ребенок))
parent(alex, bob).
parent(alex, claire).
parent(anna, bob).
parent(anna, claire).
parent(bob, david).
parent(bob, elena).
parent(beth, david).
parent(beth, elena).
parent(charlie, diana).
parent(diana, edward).

% Семейные отношения
married(alex, anna).
married(bob, beth).
married(charlie, diana).

% Правила
father(Father, Child) :- male(Father), parent(Father, Child).
mother(Mother, Child) :- female(Mother), parent(Mother, Child).
son(Child, Parent) :- male(Child), parent(Parent, Child).
daughter(Child, Parent) :- female(Child), parent(Parent, Child).
grandparent(GP, GC) :- parent(GP, X), parent(X, GC).
grandfather(GF, GC) :- male(GF), grandparent(GF, GC).
grandmother(GM, GC) :- female(GM), grandparent(GM, GC).
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.
brother(Bro, Sib) :- male(Bro), sibling(Bro, Sib).
sister(Sis, Sib) :- female(Sis), sibling(Sis, Sib).