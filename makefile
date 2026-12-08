OBJS = timeit.o clock.o primes.o epcode.o check.o
POBJS = main.o sets.o A.o B.o C.o roots.o binary.o newton.o misc.o
powers: $(POBJS) $(OBJS) defs.h primes.h ep.h
	pc $(POBJS) $(OBJS) -lm -o powers
	strip powers
sets.o A.o B.o C.o : primes.h
sets.o C.o : sets.h
roots.o : roots.h
roots.h : binary.p newton.p
	grep "function mnroot" newton.p > roots.h
	echo "external;" >> roots.h
	grep "function mbroot" binary.p >> roots.h
	echo "external;" >> roots.h
$(POBJS) : defs.h ep.h
timeit.o : timeit.p defs.h ep.h clock.h
	pc -O0 -c timeit.p
clock.o : clock.c
	cc -O0 -c clock.c
ep.h epcode.o:
	cp /var/home/sorenson/lib/epp/$@ .
