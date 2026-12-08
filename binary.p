#include "ep.h"
#include "defs.h"

function mbroot(n:ep; k:integer; var iter:integer;var x0:ep):boolean;
{ returns upper bound on n^(1/k) after iter rounds of binary search;
  returns number of rounds used in iter }
var
  high,low,mid,result,zero:ep;
  r,logn,limit:integer;
begin
  epget(low); epget(mid); epget(result); epget(zero);
  high:=x0;
  {** compute bounds on interval to search }
  logn:=elg(n); limit:=iter; iter:=0;
  epset(mid,2); epset(zero,0);
  eppowers(mid,logn div k +1,zero,high);
  eppowers(mid,logn div k -1,zero,low);

  mbroot:=false;
  {** main loop }
  while (epcmp(high,low)=epgreater) and (iter<limit) do
    begin
      iter:=iter+1;
      {** mid:=(high+low)/2 }
      epadd(high,low,mid);
      epdivs(mid,2,mid,r);

      {** set new limits based on how close we are }
      eppowers(mid,k,zero,result);
      case epcmp(result,n) of
       epless: { result < n }
          begin
            epadds(mid,1);
            epcopy(mid,low);
          end;
       epequal: { result = n }
          begin
            epcopy(mid,low);
            epcopy(mid,high);
            mbroot:=true;
          end;
       epgreater: { result > n }
          begin
            epsubs(mid,1);
            epcopy(mid,high);
          end;
      end;
    end;

  epfree(low); epfree(mid); epfree(result); epfree(zero);
  x0:=high;
end;

