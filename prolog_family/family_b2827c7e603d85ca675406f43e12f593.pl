% Facts about a family

% Parent relationships
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Male and female facts
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% Additional family relationships can be derived:
% father(X, Y) :- parent(X, Y), male(X).
% mother(X, Y) :- parent(X, Y), female(X).