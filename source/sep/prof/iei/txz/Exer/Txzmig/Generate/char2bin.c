#include <stdio.h>
char c[100][40];
float x[100];
main ()
{
	int i,j,nc,nl;
	nc = 30; 
	nl = 96;
	for (j = 0; j < nl; j++)
		gets(&c[j][0]);
	for (i = 0; i < nc; i++) {
		for (j = 0; j < nl; j++) {
			x[j] = 0.;
			if (c[j][i] == '#') x[j] = 1.;
		}
		write (1,x,nl*4);
	}
	exit(0);
}
