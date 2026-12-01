% Horizontal moves
move(X,Y,XX,Y) :- number(X,Y,_), area(XX,Y,_), X != XX.

% Vertical moves
move(X,Y,X,YY) :- number(X,Y,_), area(X,YY,_), Y != YY.

% Choice
1 { target(X,Y,XX,YY) : move(X,Y,XX,YY) } 1 :- number(X,Y,_).

% Occupied areas
occupied(A) :- area(XX,YY,A), target(_,_,XX,YY).

% All areas must be occupied at least once (have one number)
:- area(_,_,A), not occupied(A).

#show target/4.