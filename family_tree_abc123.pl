% База фактов о семье

% Предикаты: parent(Parent, Child), male(Person), female(Person)

% Определение полов
male(john).
male(mike).
male(david).
female(eve).
female(jane).
female(lisa).

% Отношения родитель-ребенок
parent(john, mike).
parent(john, lisa).
parent(eve, mike).
parent(eve, lisa).
parent(mike, david).