#include "ep.h"
#include "defs.h"

program powers(input,output);
{
Perfect Powers

This program takes as input the starting point and the length of
an interval.  It then runs the three perfect power recognition algorithms
A,B, and C on each number in this interval.  It accumulates the total
CPU time used by each and reports the totals when it's finished.
}
var
  stats:statarr;
  Areps,Breps,Creps:integer;
  n,lim,ten,zero:ep;
  j,trials:integer;
  s:algtype;

  decimal,num,filelen:integer;
  numout,runout,specin:text;

begin
  epget(n); epget(lim);
  rewrite(numout,'numbers.out');
  rewrite(runout,'run.out');
  reset(specin,'specs.in');
  readln(specin,filelen);
  for trials:=1 to filelen do
    begin
      writeln(numout);
      readln(specin,decimal,num,Areps,Breps,Creps);
      writeln(numout,
        '--------------------------------------------------------------');
      writeln(numout,decimal:1);
check(decimal,'D');
      epget(ten); epget(zero);
      epset(ten,10); epset(zero,0);
      eppowers(ten,decimal,zero,lim);
      epfree(ten); epfree(zero);
      writeln(runout,decimal:1,' decimal digits ',num:1,' inputs.');
      flush(runout);
      for s:=binary to Csieve do
        with stats[s] do
          begin
            totaltime:=0; time:=0; iterations:=0; divisorcount:=0;
          end;
      for j:=1 to num do
        begin
          {** Generate random number **}
          eprand(n,lim);
          epwrite(numout,n);
          flush(numout);

          {** Do the timing **}
check(1,'M');
          timeit(n,Areps,Breps,Creps,stats);
check(2,'M');
          {** Output results **}
          write(runout,j:5,': ');
          for s:=binary to Csieve do
            with stats[s] do
              begin
                write(runout,time:12:4);
                totaltime:=totaltime+time/num;
              end;
          writeln(runout); flush(runout);
        end;
      writeln(runout);
      write(runout,'Times: ');
      for s:=binary to Csieve do write(runout,stats[s].totaltime:12:4);
      writeln(runout);
      write(runout,'Iter.: ');
      for s:=binary to modified do 
        if Areps >0 then
          write(runout,stats[s].iterations/(num*Areps):12:2)
        else
          write(runout,' ':12);
      write(runout,' ':12,stats[Csieve].divisorcount:12);
      writeln(runout); flush(runout);
    end;
  epfree(n); epfree(lim);
end.
