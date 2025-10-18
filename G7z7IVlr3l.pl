% Prolog规则判断祖孙关系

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

% 以下是一些示例事实，用于测试（可根据需要添加或修改）
% male(X) - 表示X是男性
% female(X) - 表示X是女性
% parent(X, Y) - 表示X是Y的父母