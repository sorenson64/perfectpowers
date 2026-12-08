#include "ep.h"
#include "defs.h"
#include "primes.h"
{
===========
Algorithm A
===========

This uses the straight-forward method to see if n is a perfect power.
}
procedure A{n:ep;s:algtype;var iterations:integer};
var
  p,logn:integer;
  done:boolean;
begin
  logn:=elg(n); done:=false;
  p:=sieve(logn); p:=1;

check(0,'A');

  {** main loop }
  while (p<=logn) and not done do
    begin
      p:=p+1;
      if prime(p) then
        done:=eroot(n,p,s,iterations);
      if prime(p) then check(p,'A');
    end;
end;
