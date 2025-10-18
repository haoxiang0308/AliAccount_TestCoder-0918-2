% 定义基本的家庭关系
% parent(Parent, Child) - Parent是Child的父母
% father(Father, Child) - Father是Child的父亲
% mother(Mother, Child) - Mother是Child的母亲

% 祖父关系规则
grandfather(Grandfather, Grandchild) :-
    parent(Grandfather, Parent),
    parent(Parent, Grandchild),
    male(Grandfather).

% 祖母关系规则
grandmother(Grandmother, Grandchild) :-
    parent(Grandmother, Parent),
    parent(Parent, Grandchild),
    female(Grandmother).

% 通用的祖父母关系规则
grandparent(Grandparent, Grandchild) :-
    parent(Grandparent, Parent),
    parent(Parent, Grandchild).

% 示例事实（可以根据需要添加）
% male(X) - X是男性
% female(X) - X是女性
% parent(X, Y) - X是Y的父母