#include <math.h>
#include <stdio.h>

static unsigned short x[32000]; /* sieve array (uses the bits) */
static int slimit;

/* macro for a mask for the nth bit from the left */
#define bit(n) (unsigned)(01 << (n-1))

/* macro for determining if the ith number is prime */
#define primecheck(i) ((x[(i)/16] & bit((i)%16)) != 0)

/* macro to set the ith number to not prime */
#define notprime(i) (x[(i)/16] &= ~bit((i)%16))

int sieve(limit)
int limit;
{
  int i,j,k;

  slimit= limit/16 > 32000?16*32000:limit;

  for(i=0;i<(slimit/16);i++)
    x[i]= ~0;
  notprime(1);
  k=(int) sqrt((double) slimit);

  for(i=2;i<=k;i++)
    if(primecheck(i))
      for(j=i*i;j<=slimit;j+=i)
        notprime(j);
  return(slimit);
}

int prime(n)
int n;
{
  int q,sqrtn;

  if(n<slimit)
    return(primecheck(n));

  sqrtn=(int) sqrt((double)n);
  if(n%2 == 0) return(0);
  for(q=3;q<=sqrtn;q+=2)
    if(n%q == 0) return(0);
  return(1);
}
