% 定义基本的家庭关系事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父关系：X是Y的祖父，如果X是Z的父亲，且Z是Y的父亲
grandfather(X, Y) :-
    parent(X, Z),
    parent(Z, Y),
    male(X).

% 定义祖母关系：X是Y的祖母，如果X是Z的母亲，且Z是Y的父亲或母亲
grandmother(X, Y) :-
    parent(X, Z),
    parent(Z, Y),
    female(X).

% 定义祖父或祖母关系（统称祖辈）
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% 定义男性和女性的事实
male(tom).
male(bob).
male(jim).
female(liz).
female(ann).
female(pat).

% 测试查询示例：
% ?- grandparent(tom, ann).  % tom是ann的祖父母吗？
% ?- grandfather(tom, jim).  % tom是jim的祖父吗？
% ?- grandmother(liz, jim).  % liz是jim的祖母吗？