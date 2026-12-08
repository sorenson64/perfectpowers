#include "ep.h"
#include "defs.h"

function elg{n:ep):integer};
{ this gives the log of n to the base 2 }
begin
  elg:=trunc(1+eplog(n)/ln(2.0));
end;

function power{x,p,m:integer):integer};
{ returns x^p mod m; m=0 give x^p }
var
  result,k,i,y:integer;
begin
  k:=p;
  if m<>0 then
    begin
      y:=x mod m; i:=0; result:=1;
      while k>0 do
        begin
          if k mod 2=1 then result:=result*y mod m;
          k:=k div 2; y:=sqr(y) mod m; i:=i+1;
        end;
    end
  else
    begin
      result:=1;
      for i:=1 to k do result:=result*x;
    end;
  power:=result;
end;
