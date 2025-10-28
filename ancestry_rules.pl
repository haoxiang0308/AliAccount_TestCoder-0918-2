% 定义父母关系的事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖母关系规则（与祖父关系相同，但语义上更明确）
grandmother(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    female(X).

% 定义祖父关系（祖父，非祖母）
grandfather(X, Z) :-
    parent(X, Y),
    parent(Y, Z),
    male(X).

% 定义性别事实（可选，用于区分祖母和祖父）
female(liz).
female(ann).
female(pat).
male(tom).
male(bob).
male(jim).

% 祖孙关系（不区分性别）
grandchild(X, Z) :-
    parent(Z, Y),
    parent(Y, X).

% 更通用的祖先关系（可递归）
ancestor(X, Z) :-
    parent(X, Z).
    
ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).