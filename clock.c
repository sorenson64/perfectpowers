/* clock function */

#include <sys/time.h>
#include <sys/resource.h>

double curclock()
{
  double curtime;
  struct rusage r;

  getrusage(RUSAGE_SELF,&r);
  curtime=1.0*r.ru_utime.tv_usec/1000000.0;
  curtime=curtime+r.ru_utime.tv_sec;
 /* printf("Current Time = %10.5f\n",curtime); */
  return(curtime);
}
