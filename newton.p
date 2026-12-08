#include "ep.h"
#include "defs.h"

procedure g(x,n:ep; k:integer; var y:ep);
{ y=g(x)=x-f(x)/f'(x) where f(x)=x^k-n }
{ assumes all of x,n,y are already allocated }
var
  zero,xk,xk1,fprime:ep;

begin
  epget(zero); epset(zero,0);
  epget(xk1); epget(xk);

  eppowers(x,k-1,zero,xk1); { xk1 := x^(k-1) }
  epfree(zero);
  epmult(xk1,x,xk); { xk := x^k }

  if epcmp(xk,n)<>epgreater then
    epcopy(x,y) { assumes x0^k > n }
  else
    begin
      epget(fprime);
      epmults(xk1,k,fprime); { fprime:=k*x^(k-1)=f'(x) }
      epmults(xk,k-1,y);     { y:=(k-1)*x^k }
      epadd(y,n,y);          { y:=(k-1)*x^k+n=x*f'(x)-f(x) }
      epdiv(y,fprime,y,xk);  { y:=x-f(x)/f'(x) }
      epfree(fprime);
    end;
  epfree(xk1); epfree(xk);
end;


function mnroot(n:ep;k:integer;x0:ep;var numrounds:integer):boolean;
{ Newton's method - returns number of rounds used to find the root }
var
  x,newx:ep;

 procedure swap(var a,b:ep);
 var t:ep;
   begin t:=a; a:=b; b:=t; end;

begin
  epget(x); epget(newx);

  epcopy(x0,newx);
  numrounds:=0;

  {** main loop }
  repeat
    swap(newx,x);
    g(x,n,k,newx);
    numrounds:=numrounds+1;
  until epcmp(x,newx)=epequal;

  epset(newx,0);
  eppowers(x,k,newx,x);
  mnroot:=(epcmp(x,n)=epequal);

  epfree(x); epfree(newx);
end;
