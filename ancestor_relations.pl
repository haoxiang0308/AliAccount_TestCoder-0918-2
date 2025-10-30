% 定义父子关系的基本事实
parent(tom, bob).
parent(bob, liz).
parent(bob, pat).
parent(pat, ann).
parent(pat, jim).

% 定义祖父母关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖先关系的递归规则
ancestor(X, Z) :-
    parent(X, Z).

ancestor(X, Z) :-
    parent(X, Y),
    ancestor(Y, Z).

% 测试查询示例:
% ?- grandparent(tom, liz).  % 应该返回 true
% ?- grandparent(tom, ann).  % 应该返回 true
% ?- ancestor(tom, ann).     % 应该返回 true