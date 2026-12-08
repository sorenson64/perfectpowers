#include "ep.h"
#include "defs.h"
#include "roots.h"

function broot(n:ep;k:integer;var iter:integer):boolean;
{ returns true if x=n^(1/k) using the binary search technique }
var logn:integer; x0:ep;
begin
  epget(x0);
  logn:=elg(n); iter:=2*logn;
  broot:=mbroot(n,k,iter,x0);
  epfree(x0);
end;

function nroot(n:ep;k:integer;var iter:integer):boolean;
{ same as broot, but we use Newton's method instead of binary search }
var x0,zero:ep; logn:integer;
begin
  epget(zero); epget(x0); epset(zero,0);

  {** compute starter value }
  logn:=elg(n);
  epset(x0,2);
  eppowers(x0,logn div k +1,zero,x0);
  epfree(zero);

  nroot:=mnroot(n,k,x0,iter);
  epfree(x0);
end;

function mroot(var n:ep;k:integer;var j:integer):boolean;
var x0:ep; logk,iter:integer; tmp:boolean;
begin
  logk:=1+trunc( ln(k)/ln(2) );
  iter:=logk;
  epget(x0);
  tmp:=mbroot(n,k,iter,x0);
  j:=j+iter;
  if iter >= logk then tmp:=mnroot(n,k,x0,j);
  mroot:=tmp;
  epfree(x0);
end;

function eroot{var n:ep;k:integer;s:algtype;var i:integer):boolean};
{ find kth roots - use whichever method we choose using the global const }
var j:integer;
begin
  j:=0;
  case s of
    binary:        eroot:=broot(n,k,j);
    newton:        eroot:=nroot(n,k,j);
    modified:      eroot:=mroot(n,k,j);
    Bsieve,Csieve: eroot:=false;
  end;
  i:=i+j;
end;
