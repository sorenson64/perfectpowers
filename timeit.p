#include "ep.h"
#include "defs.h"
#include "clock.h"

procedure timeit{n:ep;Areps,Breps,Creps:integer; var stat:statarr};
var
  Cdivisor:boolean;
  i:integer;
  startime,endtime:real;
  s:algtype;

begin
  {** algorithm A }
  for s:=binary to modified do
    begin
check(11,'T');
      startime:=curclock;
      for i:=1 to Areps do
        A(n,s,stat[s].iterations);
      endtime:=curclock;
      if Areps<>0 then stat[s].time:=(endtime-startime)/Areps
      else stat[s].time:=0;
    end;
check(12,'T');

  {** algorithm B }
  startime:=curclock;
  for i:=1 to Breps do B(n);
  endtime:=curclock;
  if Breps<>0 then stat[Bsieve].time:=(endtime-startime)/Breps
  else stat[Bsieve].time:=0;
{writeln('   Start time = ',startime:10:5);}
{writeln('     End time = ',endtime:10:5);}
{flush(output);}

  {** algorithm C }
  Cdivisor:=false;
  startime:=curclock;
  for i:=1 to Creps do
    begin
      C(n,Cdivisor);
    end;
  endtime:=curclock;
  if Creps<>0 then stat[Csieve].time:=(endtime-startime)/Creps
  else stat[Csieve].time:=0;
  if Cdivisor then stat[Csieve].divisorcount:=stat[Csieve].divisorcount+1;
{writeln('   Start time = ',startime:10:5);}
{writeln('     End time = ',endtime:10:5);}
{flush(output);}
end;
