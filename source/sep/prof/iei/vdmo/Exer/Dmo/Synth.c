/*
 * synthetic flat and dipping bed multiple offsets
 * synth n1= d1= n2= d2= n3= d3= v= dip= lwavelet= t01=
 * v is the constant medium velocity
 * n2,o2,d2 refers to the HALF-offset dimension
 *
 *
# This marks the end of the self documentation.
to compile: cc synth.c -g -lsep -lm -DSOURCE=\"/sep/paul/synth/synth1.c\" -o synth1
*/
#ifndef SOURCE
#define SOURCE "/sep/paul/synth/synth1.c"
#endif
#include <sep.main>
/*
   sets up infd, outfd, instream, outstream, doc (SOURCE), pi, and 
   #include <stdio.h>
   #include <math.h>
   #include <seplib.h>
*/
float **pdata, *data;
MAIN()
{
	int nt,nh,ny,lwave,ih,it,iy,it1,it2,dip,iy0;
	float h,theta,dt,dh,dy,t1,t2,t01,t02,v,slow,t0,h0,y0;
	float *wavelet;

	if(!fetch("n1","d",&nt))
		{
/*		 if(!fetch("nt","d",&nt))  err("Can't find nt=%d\n",nt); */
		} 
	if(!fetch("n2","d",&nh))
		{
/*		 if(!fetch("nh","d",&nh))  err("Can't find nh=%d\n",nh); */
		} 
	if(!fetch("n3","d",&ny))
		{
/*		 if(!fetch("ny","d",&ny))  err("Can't find ny=%d\n",ny); */
		} 
	if(!fetch("d1","f",&dt))
		{
/*		 if(!fetch("dt","f",&dt))  err("Can't find dt\n"); */
		} 
	if(!fetch("d2","f",&dh))
		{
/*		 if(!fetch("dh","f",&dh))  err("Can't find dh\n"); */
		} 
	if(!fetch("d3","f",&dy))
		{
/*		 if(!fetch("dy","f",&dy))  err("Can't find dy\n"); */
		} 
        if(!fetch("o1","f",&t0) ) t0=0.0;
        if(!fetch("o2","f",&h0) ) h0=0.0;
        if(!fetch("o3","f",&y0) ) y0=0.0;

	putch("n1","d",&nt);
	putch("n2","d",&nh);
	putch("n3","d",&ny);
	putch("d1","f",&dt);
	putch("d2","f",&dh);
	putch("d3","f",&dy);
	putch("o1","f",&t0);
	putch("o2","f",&h0);
	putch("o3","f",&y0);

	dip = 30;
	fetch("dip","d",&dip);
	theta = dip*pi/180.0;
	putch("dip","d",&dip);

	lwave = nt/20;
   	fetch("lwavelet","d",&lwave);
   	putch("lwavelet","d",&lwave);

	v = 1.5;
	fetch("v","f",&v);
	putch("v","f",&v);
	slow = 1.0/v;

	t01 = nt*dt/2.0;
	fetch("t01","f",&t01);
	putch("t01","f",&t01);

	hclose(); /* before writing output data */

	data = (float *) alloc( (nt+1)*nh * sizeof(float) );
        pdata = ( float ** ) (data+nt*nh);
	wavelet = (float *) alloc( lwave*sizeof(float));
        reed( infd, wavelet, lwave*sizeof(float) );

	for(ih=0;ih<nh; ih++)
		pdata[ih] = data + ih*nt;

	iy0 =(int)(t01/(2*slow*dy*sin(theta)))-ny/3;
fprintf(stderr,"t01=%f, iy0=%d \n",t01,iy0);
	for( iy = 0; iy<ny; iy++ )
	{
           t02 = 2*slow*(( iy + iy0 ) *dy * sin( theta ));
		 if(t02<=0)  err("t02 is negative\n");
/*fprintf(stderr,"t02=%f \n",t02);*/
	   for(ih=0;ih<nh;ih++)
	   {
	      for (it=0;it<nt;it++)
		 pdata[ih][it] = 0.0;
	      h = ih*dh+h0;
	      t1 = sqrt(t01*t01 + 4.0*slow*slow*h*h );
	      t2 = sqrt(t02*t02 + 4.0*slow*slow*h*h*cos(theta)*cos(theta) );
	      it1 = floor(t1/dt);
	      it2 = floor(t2/dt);
	      for(it=it1; (it<it1+lwave)&&(it<nt); it++ )
		if(it>=0) pdata[ih][it] += wavelet[it-it1];
	      for(it=it2; (it<it2+lwave)&&(it<nt); it++ )
		if(it>=0) pdata[ih][it] += wavelet[it-it2];
	   }
           rite( outfd, data, nh*nt*sizeof(float) );
	}
}
