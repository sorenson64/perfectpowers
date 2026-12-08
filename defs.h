type
  algtype=(newton,binary,modified,Bsieve,Csieve);

  statrec=record
    time:real;
    totaltime:real;
    iterations:integer;
    divisorcount:integer;
  end;

  statarr=array [algtype] of statrec;


procedure A(n:ep; s:algtype; var iterations:integer); external;
procedure B(n:ep); external;
procedure C(n:ep;var Cdivisor:boolean); external;

function eroot(n:ep;k:integer;s:algtype;var i:integer):boolean; external;

function elg(n:ep):integer; external;
function power(x,p,m:integer):integer; external;
procedure timeit(n:ep;Areps,Breps,Creps:integer; var stat:statarr); external;

procedure check(i:integer;c:char); external;
