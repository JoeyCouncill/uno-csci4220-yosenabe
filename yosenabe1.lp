% Horizontal moves
move(X,Y,XX,Y) :- number(X,Y,_), area(XX,Y,_), X != XX.

% Vertical moves
move(X,Y,X,YY) :- number(X,Y,_), area(X,YY,_), Y != YY.

% Choice
1 { target(X,Y,XX,YY) : move(X,Y,XX,YY) } 1 :- number(X,Y,_).

#show target/4.