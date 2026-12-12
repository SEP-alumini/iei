#include <math.h>
rnd_(y)
float *y;
{
	float big;
	double junk;
	big=2147483647.;
	junk = rand();
	junk = junk/big;
	y[0]= junk;
	return(0);
	}

irnd_(i)
int *i;
{
	int seed,time();
	seed=time(0);
	srand(seed);
	*i=seed;
	}


srnd_(i)
int *i;
{
	int seed;
	seed= *i;
	srand(seed);
	}
