########################################################################
#
#	GP284 Computer Assignment 5 
#

integer nt,nx,it,ix,conj
integer output,outfd,infd,input
real t0,dt,x0,dx
real f0,df,k0,dk
real sig1,sig2
real rp(128,64)
complex cp(128,64)

nt = 128;	call fetch('n1','i',nt);	call putch('n1','i',nt);
nx = 64;	call fetch('n2','i',nx);	call putch('n2','i',nx);
dt = 0.004;	call fetch('d1','f',dt)
ot = 0.5;	call fetch('o1','f',t0)
dx = 0.05;	call fetch('d2','f',dx)
ox = 0.0;	call fetch('o2','f',x0)

#modify following lines to change the titles and lables

df = 1./(nt*dt);	call putch('d1','f',df);	
f0 = -1./(2.*dt);	call putch('o1','f',f0);
dk = 1./(nx*dx);	call putch('d2','f',dk);
k0 = -1./(2.*dx);	call putch('o2','f',k0);
call putch('label1','s','(1/sec)'); 
call putch('label2','s','(1/km)');
call putch('title','s','2-D amplitude spectrum')

#end here

infd = input()
outfd= output()
call hclose()

call reed( infd, rp, nt*nx*4 )			#read in data

sig1 = +1.;     sig2 = -1. 			#define sign convention

do ix=1,nx
        do it=1,nt
                cp(it,ix)=cmplx(rp(it,ix),0.)	#copy to complex array

#modify following lines to generate new data

conj = 0.;
call ft1axis(conj,sig1,nt,nx,cp)		#FFT along time axis
call ft2axis(conj,sig2,nt,nx,cp)		#FFT along spatial axis

do ix=1,nx
        do it=1,nt
                rp(it,ix)=sqrt(real(cp(it,ix))**2+aimag(cp(it,ix))**2)
						#compute amplitude spectrum
#end here

call rite( outfd, rp, nt*nx*4 )			#write out data

stop;         end
