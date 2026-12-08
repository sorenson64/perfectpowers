{ EP.H - type and variable declarations for extended precision numbers }

const
  epbase = 32768;          { base }
  epindx = 2;              { number of digits that fit in an integer }
  epmaxlen = 510;          { max. number of digits per register }
  epmax = 24;              { number of registers available }
  epnodesz = 11;           { number of integers per node }

  epiobase = 10;           { base used for input/output }
  epioblock = 5;           { digit block size used when writing }
  epiobpl = 10;            { number of blocks per line when writing }
  epiosign = true;         { output sign when positive }

  epless = -1;
  epequal = 0;             { comparison results }
  epgreater = 1;

{*******************************************************************}
type
  real = double;

{ register declarations }

  epvalue = array [1..epmaxlen] of integer;
  epregister = record
    inuse : boolean;
    pos   : boolean;
    len   : 0..epmaxlen;
    val   : epvalue;
  end;

{ register bank }

  ep = 0..epmax;
  epbank = array [ep] of epregister;

{ comparison result type }

  epcomptype = epless..epgreater;

{ ep linked list representation }

  epnodeval = array [1..epnodesz] of integer;
  epptr = ^epnode;
  epnode = record
    val : epnodeval;
    next: epptr;
  end;

  eplist = record
    pos : boolean;
    len : integer; { length as stored in a register }
    valptr : epptr;
  end;

{*******************************************************************}
{ declare global variables }

var  epr : epbank;             { register bank }
     eptotinuse : integer;     { number of registers in use }

{*******************************************************************}
{ functions and procedures }

{*}
{*  Variable allocation routines }
{*}
procedure epinit;
external;    { initializes the entire register bank }
procedure epget(var x:ep);
external;    { allocates a register to x }
procedure epfree(x:ep);
external;    { frees up register x }
{*}
{*  Arithmetic routines }
{*}
procedure epadd(a,b:ep; var c:ep);
external;    { c:=a+b; }
procedure epsub(a,b:ep; var c:ep);
external;    { c:=a-b; }
procedure epmult(a,b:ep; var c:ep);
external;    { c:=ab }
procedure epdiv(u,v:ep; var q,r:ep);
external;    { computes q,r st. u=qv+r, 0<=r<|v| (w aux.) }
procedure epgcd(u,v:ep; var g:ep);
external;    { g:=gcd(|u|,|v|) using binary algorithm }
procedure epexgcd(u,v:ep; var g,inv:ep);
external;    { extended gcd - returns inv:=g/u mod v }
procedure eppowers(x:ep; p:integer; m:ep; var y:ep);
external;    { y:=x^|p| mod m }
procedure epabs(var x:ep);
external;    { x:=|x| }
procedure epneg(var x:ep);
external;    { x:=-x }
function  eplog(x:ep):real;
external;    { returns ln(x) (natural logarithm) }
{*}
{*  Arithmetic routines for use with short (single precision) numbers }
{*}
procedure epadds(var r:ep; x:integer);
external;    { r:=r+x }
procedure epsubs(var r:ep; x:integer);
external;    { r:=r-x }
procedure epmults(r:ep; x:integer;var t:ep);
external;    { t:=x*r }
procedure epdivs(u:ep; d:integer;var q:ep; var r:integer);
external;    { u=qd+r, u=q OK }
procedure epmods(x:ep;m:integer; var r:integer);
external;    { computes r:=x mod m }
{*}
{*  Comparison Routines }
{*}
function  epcmp(r,s:ep):epcomptype;
external;    { compares r to s }
function  epodd(x:ep):boolean;
external;    { returns true if x is odd }
function  epzero(r:ep):boolean;
external;    { returns true if r=0, false otherwise }
{*}
{*  IO routines }
{*}
procedure epread(var f:text;var x:ep);
external;    { reads x from test file f }
procedure eprd(var x:ep);
external;    { reads x from input }
procedure epwrite(var f:text; x:ep);
external;    { writes x to file f }
procedure epwr(x:ep);
external;    { prints x to file output }
{*}
{*  Miscellaneous Routines }
{*}
procedure epset(var r:ep; x:integer);
external;    { r:=x }
procedure epcopy(r:ep; var s:ep);
external;    { copies r to s }
procedure eprand(var r:ep; lim:ep);
external;    { generates random r in 0..lim-1 }
procedure epclr(var r:ep; l:integer);
external;    { set r:=0 with length l }
procedure epshift(var r:ep; k:integer);
external;    { r:=r*(epbase^k) truncated }
procedure epshrink(var r:ep);
external;    { reduces the len field of r to its correct value }
procedure epdump(r:ep);
external;    { dumps r to the screen }
procedure epdumpall;
external;    { dumps the entire register bank }
{*}
{*  EP list routines }
{*}
procedure epload(x:eplist;var r:ep);
external;    { loads x into r }
procedure epstore(var x:eplist; r:ep);
external;    { stores r in x }
procedure epclrlist(var x:eplist);
external;    { x:=0 and clears x's linked list }
procedure epsetlist(var x:eplist; n:integer);
external;    { sets x:=n }
procedure epcopylist(x:eplist; var y:eplist);
external;    { copies x to y }
procedure epdumplist(x:eplist);
external;    { dumps x to output }
