% База фактов о семье (Family Facts Database)

% Мужчины
male(иван).
male(пётр).
male(сергей).
male(андрей).
male(дмитрий).

% Женщины
female(мария).
female(анна).
female(екатерина).
female(ольга).
female(татьяна).

% Родители (parent, child)
parent(иван, пётр).
parent(иван, екатерина).
parent(мария, пётр).
parent(мария, екатерина).
parent(пётр, андрей).
parent(пётр, татьяна).
parent(анна, андрей).
parent(анна, татьяна).
parent(сергей, дмитрий).
parent(ольга, дмитрий).

% Браки (spouse1, spouse2)
spouse(иван, мария).
spouse(мария, иван).
spouse(пётр, анна).
spouse(анна, пётр).
spouse(сергей, ольга).
spouse(ольга, сергей).

% Правила

% Родитель
parent(X, Y) :- parent(X, Y).

% Мать (женщина, которая является родителем)
mother(M, C) :- parent(M, C), female(M).

% Отец (мужчина, который является родителем)
father(F, C) :- parent(F, C), male(F).

% Ребенок
child(C, P) :- parent(P, C).

% Сын
son(S, P) :- child(S, P), male(S).

% Дочь
daughter(D, P) :- child(D, P), female(D).

% Бабушка (мать отца или мать матери)
grandmother(GM, GC) :- parent(GM, P), parent(P, GC), female(GM).

% Дедушка (отец отца или отец матери)
grandfather(GF, GC) :- parent(GF, P), parent(P, GC), male(GF).

% Брат (мужчина с тем же родителем)
brother(B, P) :- male(B), parent(X, B), parent(X, P), B \= P.

% Сестра (женщина с тем же родителем)
sister(S, P) :- female(S), parent(X, S), parent(X, P), S \= P.

% Дядя (мужчина, родитель которого является братом родителя данного человека)
uncle(U, N) :- male(U), parent(X, N), brother(U, X).

% Тетя (женщина, родитель которого является сестрой родителя данного человека)
aunt(A, N) :- female(A), parent(X, N), sister(A, X).