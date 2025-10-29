% 定义父母关系的示例事实
parent(tom, bob).
parent(tom, liz).
parent(bob, ann).
parent(bob, pat).
parent(pat, jim).

% 定义祖父母关系规则
% X是Z的祖父母，如果X是Y的父母，且Y是Z的父母
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% 定义孙子/孙女关系规则
% Z是X的孙子/孙女，如果X是Y的父母，且Y是Z的父母
grandchild(Z, X) :- parent(X, Y), parent(Y, Z).

% 定义祖先关系（递归定义，更通用）
ancestor(X, Z) :- parent(X, Z).
ancestor(X, Z) :- parent(X, Y), ancestor(Y, Z).