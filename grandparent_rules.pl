% Prolog rules for grandparent-grandchild relationship

% Define some parent-child relationships as examples
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% Grandparent rule: X is a grandparent of Z if X is a parent of Y and Y is a parent of Z
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% Optional: grandchild rule (inverse of grandparent)
grandchild(Z, X) :- grandparent(X, Z).