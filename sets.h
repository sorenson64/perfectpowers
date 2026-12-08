const listlim=7000;   { the maximum number of elts in an intset }
type intlist = array [1..listlim] of boolean; { position 0 gives upper lim.}

procedure findprimes(var S:intlist; lim:integer); external;
procedure intersect(var S,I:intlist; lim:integer); external;
procedure cap(var S:intlist; newlim,lim:integer); external;
procedure empty(var S:intlist; lim:integer); external;

