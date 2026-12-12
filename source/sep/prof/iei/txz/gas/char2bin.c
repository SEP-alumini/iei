#include <stdio.h>
main ()
{
        int i,j,n1,n2;
	int c;
	float one[1], zero[1];
	zero[0]=0.;
	 one[0]=1.;

        n1 = 30; n2 = 96;
        n1 = 50; n2 = 96;
	i=0;
	j=0;
	while( (c=getchar()) != EOF ) {
		if( c == '\n') {
			while( i < n1) {
				printf(" 0");
				i++;
				}
			printf("\n");
			i=-1;
			j++;
			}
		else {
			if( c == '#' )
				printf(" 1");
			else
				printf(" 0");
			}
		i++;
		}
	for( ; j<n2; j++)
		for(i=0;i<n1;i++)
				printf(" 0");
	exit(0);
}
