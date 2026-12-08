#include "ep.h"
#include "defs.h"
#include "primes.h"
{
===========
Algorithm B
===========

This uses the straight-forward method to see if n is a perfect power,
with the sieving added for each p.
}
procedure B{n:ep};
var
  p,q,i,logn,mp,nmodq:integer;
  iterations:integer;
  done,test:boolean;
  loglogn:real;
begin
  logn:=elg(n); loglogn:=ln(1.0*logn); done:=false;
  p:=sieve(logn*trunc(sqr(loglogn))); p:=1;

  {** main loop }
  while (p<=logn) and not done do
    begin
      p:=p+1;
      if prime(p) then
        begin
          {** Mp=# of times we perform the sieve test for this p }
          mp:=trunc(2*loglogn/ln(1.0*p)+1);

          {** Loop to perform the tests }
          i:=0; test:=true; q:=1;
          while test and (i<mp) do
            begin
              {** find the next prime q==1(mod p) }
              repeat q:=q+p;
              until prime(q);

              {** find n mod q }
              epmods(n,q,nmodq);

              {** perform the sieve test }
              if nmodq<>0 then test:=( power(nmodq,(q-1) div p,q) = 1 );

              i:=i+1;
            end;

          {** if all the sieve tests were passed, use the old method }
          if test then
            done:=eroot(n,p,modified,iterations);
        end;
    end;

end;
