#include "ep.h"
#include "defs.h"
#include "primes.h"
#include "sets.h"
{
===========
Algorithm C
===========

This uses the straight-forward method to see if n is a perfect power,
with the sieving added for each p, and trial division used to
reduce the number of p's tested.
}
procedure C{n:ep; var Cdivisor:boolean};

var
  B,p,q,i,logn,rem,mp,nmodq:integer;
  iterations:integer;
  done,test:boolean;
  loglogn:real;
  S:intlist;

procedure fixup(var S:intlist;n:ep;q:integer);
{ When a divisor is found, this routine removes the correct p's }
var
  i,e,r:integer;
  m:ep;
  T:intlist;
begin
  {** compute e st. q^e|n but q^(e+1) does not }
  e:=-1;
  epget(m); epcopy(n,m);
  repeat
    e:=e+1;
    epdivs(m,q,m,r);
  until r<>0;
  epfree(m);

  {** all remaining possible p's must divide e }
  empty(T,logn);
  for i:=2 to e do
    if prime(i) and (e mod i=0) then T[i]:=true;
  intersect(S,T,logn);
  Cdivisor:=true;
end;

function findB(logn:integer):integer;
{ finds B st. B(logB)^2=logn }
var B,logB:integer;
begin
  B:=1;
  repeat
    B:=B+1;
    logB:=trunc( ln(B)/ln(2) );
  until B*sqr(logB) >= logn;
  findB:=B;
end;

begin
check(1,'C');
  logn:=elg(n); loglogn:=ln(1.0*logn);
  findprimes(S,logn);
  Cdivisor:=false;

  {** Trial division loop }
  q:=1; done:=false; B:=findB(logn); p:=sieve(B);
  while (q<B) and not done do
    begin
      q:=q+1;
      if prime(q) then
        begin
          epmods(n,q,rem); done:=(rem=0);
        end;
    end;

check(2,'C');
  {** If a divisor was found, trim S appropriately }
  if done then fixup(S,n,q)
  else p:=sieve( trunc(logn*loglogn) );

  {** We can lower the upper limit on p as well: }
  if q>2 then cap(S,trunc(eplog(n)/ln(q-1.0)),logn);

check(3,'C');
  {** Main loop ( as in algorithm B ) }
  p:=1; done:=false;
  while (p<=logn) and not done do
    begin
      p:=p+1;
      if S[p] then
        begin
          {** Perform sieve tests as in algorithm B }
          mp:=trunc(2*loglogn/ln(1.0*p)+1);
          i:=0; test:=true; q:=1;
          while test and (i<mp) do
            begin
              repeat q:=q+p;
              until prime(q);
              epmods(n,q,nmodq);
              if nmodq<>0 then test:=( power(nmodq,(q-1) div p,q) = 1 )
              else { n mod q = 0  means q|n so fixup S }
                begin
                  fixup(S,n,q);
                  test:=S[p];
                end;
              i:=i+1;
            end;

          {** use old algorithm if necessary }
          if test then done:=eroot(n,p,modified,iterations);

          {** we are done with p }
          S[p]:=false;
        end;
    end;
check(4,'C');
end;
