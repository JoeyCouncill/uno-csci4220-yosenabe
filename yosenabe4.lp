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

% Horizontal paths
path(X,Y,X..XX,Y) :- target(X,Y,XX,Y).
path(X,Y,XX..X,Y) :- target(X,Y,XX,Y).

% Vertical paths
path(X,Y,X,Y..YY) :- target(X,Y,X,YY).
path(X,Y,X,YY..Y) :- target(X,Y,X,YY).

% Paths do not share a cell
:- cell(PX,PY), #count { X,Y : path(X,Y,PX,PY) } >= 2.

% Sum of each area equals goal
:- goal(A,G), #sum { N,X,Y : number(X,Y,N), target(X,Y,XX,YY), area(XX,YY,A) } != G.

#show target/4.