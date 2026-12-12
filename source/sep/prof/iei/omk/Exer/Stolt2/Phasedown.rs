# < Hin Phasedown detph=0. [vel=] > Hout
#
# Phase Shift Downward continuation
#
# conj=0	migration
# conj=1	diffraction
# vel=		constant velocity
# depth=0.      depth 
#
#
# Program for Jon's IEI, subroutines are included in there.
#%
#
# Keyword: phase-shift downward continuation
#
# Martin Karrenbach      3-16-91
# Lin Zhang		 4-29-91


integer ntin, ntout, ntinp, nxin, nxout, nxinp, junk, esize

from history:	integer n1:ntin
from history:	integer n2:nxin

from par:	integer n1:ntout=ntin
from par:	integer n2:nxout=nxin
call powtwo(ntin,ntinp)		# ntin is padded
call powtwo(nxin,nxinp)		# nxin is padded

call putch('n1','i',ntout)		# output will not be padded
call putch('n2','i',nxout)

allocate:	real rp(ntin*nxin), rq(ntout*nxout)
allocate:	complex cp(ntinp*nxinp), cq(ntinp*nxinp)

subroutine phase(ntin,ntout,ntinp,nxin,nxinp,nxout,rp,rq,cp,cq)
integer ntin,ntinp,ntout,nxin,nxinp,nxout,it,ix
integer input, output, infd, outfd
real  rp(ntin,nxin), rq(ntout,nxout),v,x0,t0,dx,dt,vel,depth
complex  cp(ntinp,nxinp), cq(ntinp,nxinp)
real sig1,sig2

from history:	real d1:dt
from history:	real d2:dx
from either:	real vel=1.
from either:	real depth=0.

infd = input();	 outfd = output()
call putch('d1','f',dt)
call putch('d2','f',dx)
call putch('o1','f',t0)
call putch('o2','f',x0)
call hclose()

vel=vel/2.			# half the velocity

call reed(infd, rp, 4*ntin*nxin)

# make data complex
do ix=1,nxin
	do it=1,ntin
		cp(it,ix)=cmplx(rp(it,ix),0.)

sig1 = +1.		#sign for the t axis
sig2 = -1.		#sign for the x-axis

call phasedown(cp,ntinp,nxinp,dt,dx,cq,vel,depth)  #new	

# write real part
do ix=1,nxout
	do it=1,ntout
		rq(it,ix)=real(cq(it,ix))

call rite( outfd, rq, ntout*nxout*4 )


return;		end

subroutine phasedown(u,nt,nx,dt,dx,unew,v,depth)
integer	nt,nw,nx, iw,ikx
real	dt,dx, w,w0,dw, kx,kx0,dkx, kzkz, v,depth, sig1,sig2,pi, signum
complex	u(nt,nx), unew(nt,nx), c
			pi = 3.14159265;	sig1 =+1.;  sig2 =-1.
write(0,*) depth
call ft1axis( 0, sig1, nt, nx, u)   
call ft2axis( 0, sig2, nt, nx, u)

w0  = -pi/dt;	dw = 2.*pi/(nt*dt);	nw = nt
kx0 = -pi/dx;	dkx= 2.*pi/(nx*dx)

call zero( nt*nx, unew)
do ikx  = 2, nx   {        kx = kx0 + (ikx-1) * dkx
do iw = 2, nw     {        w  = w0  + (iw-1)  * dw
	    kzkz = w*w - v*v * kx*kx
	    if (kzkz >0) { c = cexp(cmplx(0., -signum(w)*depth/v*sqrt(kzkz))) }
	    else         { c = 0.                                           }
	    unew(iw,ikx) = u(iw,ikx) * c
	    }}
call ft1axis( 1, sig1, nt, nx, unew)   
call ft2axis( 1, sig2, nt, nx, unew)
return; end
