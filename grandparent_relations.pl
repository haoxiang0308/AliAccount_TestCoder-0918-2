% 定义父子关系的示例事实
parent(tom, bob).
parent(bob, liz).
parent(bob, pat).
parent(pat, ann).
parent(pat, jim).
parent(mike, tom).

% 定义祖父关系规则
grandparent(X, Z) :-
    parent(X, Y),
    parent(Y, Z).

% 定义祖母关系规则（如果需要区分的话）
% grandparent(X, Z) :-
%     father(X, Y),
%     parent(Y, Z).
% 
% grandparent(X, Z) :-
%     mother(X, Y),
%     parent(Y, Z).

% 辅助规则：判断X是否是Z的孙子/孙女
grandchild(Z, X) :-
    grandparent(X, Z).

% 测试查询示例：
% ?- grandparent(tom, liz).  % 应该返回 true
% ?- grandparent(tom, ann).  % 应该返回 true
% ?- grandparent(bob, ann).  % 应该返回 true
% ?- grandparent(mike, liz). % 应该返回 true