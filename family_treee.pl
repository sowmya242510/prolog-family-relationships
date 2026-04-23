% -------------------------------
% FAMILY TREE PROGRAM IN PROLOG
% -------------------------------

% Gender facts
male(john).
male(paul).
male(mike).
male(david).
male(chris).

female(mary).
female(lisa).
female(susan).
female(anna).
female(emma).

% Parent relationships
parent(john, mary).
parent(john, paul).
parent(mary, lisa).
parent(mary, mike).
parent(paul, susan).
parent(paul, david).
parent(lisa, anna).
parent(susan, emma).
parent(mike, chris).

% -------------------------------
% DERIVED RELATIONSHIPS
% -------------------------------

% Child
child(X, Y) :-
    parent(Y, X).

% Grandparent
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% Sibling
sibling(X, Y) :-
    parent(Z, X),
    parent(Z, Y),
    X \= Y.

% Cousin
cousin(X, Y) :-
    parent(A, X),
    parent(B, Y),
    sibling(A, B),
    X \= Y.

% -------------------------------
% RECURSIVE RELATIONSHIP
% -------------------------------

% Descendant (Base case)
descendant(X, Y) :-
    parent(Y, X).

% Descendant (Recursive case)
descendant(X, Y) :-
    parent(Y, Z),
    descendant(X, Z).


% Uncle
uncle(X, Y) :-
    male(X),
    sibling(X, Z),
    parent(Z, Y).

% Aunt
aunt(X, Y) :-
    female(X),
    sibling(X, Z),
    parent(Z, Y).