# Stoltt -- Stolt Migration and Diffraction
#
# 	<in.h Stoltt [vel=2 conj=0] > out.h
# 
#	conj	=0	migration;	=1: diffraction
#	vel	  	velocity (in km/s)
#	n1=default	desired output sample number
#	d1=default  	desired output sample rate
#
#
#% end of self doc
#
# Jos van Trier - July 1986.
# Simplified to linear interpolation by Lin Zhang - March 1991
#
# KEYWORD Stolt migration and diffraction 
#

integer nt,nz, n1in,n1out, n1inp,n2outp, nx,nxp, pad2

from history:	integer n1:n1in,n2:nx
from par:	integer n1:n1out=n1in

n1inp = pad2(n1in);	n1outp = pad2(n1out)
nxp = pad2(nx)

allocate:	real rp(n1in*nx), rq(n1out*nx)
allocate:	complex cp(n1inp*nxp), cq(n1outp*nxp)

subroutine stolt(n1in,n1out,nx,n1inp,n1outp,nxp,rp,rq,cp,cq)
integer conj,inv,n1in,n1out,nx,i1in,i1out,ix
integer n1inp,n1outp,nxp
integer input,output,infd,outfd
real d1in,d1out,dx,vel
real sig1,sig2
real  rp(n1in,nx),rq(n1out,nx)
complex  cp(n1inp,nxp), cq(n1outp,nxp)

from history:	real d1:d1in,d2:dx
from par:	integer conj:conj=0,inv:inv=0
from par:	real vel=2.
from conj:      real d1 : d1out=2.*d1in/vel : d1out= vel*d1in/2.

infd = input();	outfd = output()

call hclose()

if(conj == 0) { sig1 = +1.; 	sig2 = -1. }
else 	      { sig1 = -1.;	sig2 = -1. }

call reed(infd, rp, 4*n1in*nx )
do ix=1,nxp 
	do i1in=1,n1inp
		cp(i1in,ix)=cmplx(0.,0.)
do ix=1,nx 
	do i1in=1,n1in
		cp(i1in,ix)=cmplx(rp(i1in,ix),0.)
call ft2axis(0,sig2,n1inp,nxp,cp)
call ft1axis(0,sig1,n1inp,nxp,cp)
if(conj == 0)
	call stoltmig(n1inp,n1outp,nxp,d1in,d1out,dx,vel,cp,cq)
else
	call stoltmod(n1inp,n1outp,nxp,d1in,d1out,dx,vel,cp,cq)
call ft1axis(1,-sig1,n1outp,nxp,cq)
call ft2axis(1,sig2,n1outp,nxp,cq)
do ix=1,nx
	do i1out=1,n1out
		rq(i1out,ix)=real(cq(i1out,ix))
call rite( outfd, rq, n1out*nx*4 )
return;		end

