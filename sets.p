#include "primes.h"
#include "sets.h"

procedure findprimes{var S:intlist; lim:integer};
{ This routine uses the sieve of Eratosthenes to find all the primes
  from 1 to setlim and returns them in the set primeset. }
var p:integer;
begin
  if lim>listlim then
    begin
      lim:=listlim;
      writeln('Warning: listlim exceeded! (press return)'); readln;
    end;
  p:=sieve(lim);
  S[1]:=false;
  for p:=2 to lim do S[p]:=prime(p);
end;

procedure intersect{var S,I:intlist; lim:integer};
{ This computes the intersection of S with I and returns it as S }
var x:integer;
begin
  for x:=1 to lim do S[x]:=S[x] and I[x];
end;

procedure cap{var S:intlist; newlim,lim:integer};
{ This removes elements larger than newlim from S. }
var x:integer;
begin
  for x:=newlim+1 to lim do S[x]:=false;
end;

procedure empty{var S:intlist; lim:integer};
{ This initialized S to the empty set. }
var x:integer;
begin
  for x:=1 to lim do S[x]:=false;
end;
