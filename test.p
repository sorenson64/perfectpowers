#include "primes.h"

program test(input,output);
var A,B:intlist; x:integer;
begin
  writeln('Enter limit');
  readln(x);
  x:=sieve(x);
  findprimes(A,x);
  for x:=1 to listlim do
    if A[x] then write(x:5);
  writeln;
  writeln;
  empty(B);
  for x:=101 to listlim do B[x]:=true;
  intersect(A,B);
  for x:=1 to listlim do
    if A[x] then write(x:5);
  writeln;
end.
