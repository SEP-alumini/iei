# < Hin Phase [vel=]  [conj=0 ] > Hout
#
# Phase Shift Migration and Diffraction
#
# conj=0	migration
# conj=1	diffraction
# vel=		constant velocity
#
#
# Program for Jon's IEI, subroutines are included in there.
#%
#
# Keyword: phase-shift migration modeling
#
# Martin Karrenbach      3-16-91


integer conj,inv nt,ntau, ntin,ntin1,ntout,ntout1
integer nx,nxin,nxout,junk,esize, pad2

from par:	integer conj=0
from par:	integer inv=0
from conj:	integer n1 : nt=ntau : ntau=nt
from history:	integer n2:nxin

to history:     integer esize=4

if (conj == inv)			# migration
	{
	ntin1=nt			# ntin1 is unpadded
#	call powtwo(ntin1,ntin)		# ntin is padded
	ntin = pad2( ntin1)
	ntout=ntau
	ntout1=ntau
	}
else					# modeling
	{
	ntin1=ntau
	ntin=ntau
	ntout1=nt			# ntout1 is unpadded
#	call powtwo(ntout1,ntout)	# ntout is padded
	ntout = pad2( ntout1)
	}
call putch('n1','i',ntout1)		# output will not be padded
# If the x-axis length is not a power of two, make it so
call powtwo(nxin,nx)
# If the x-axis length was padded in a previous run, truncate it on output
nxout=nxin;	junk=tetch('n2','i',nxout)
call putch('n2','i',nxout)

allocate:	real rp(ntin1*nxin), rq(ntout1*nxout)
allocate:	complex cp(ntin*nx), cq(ntout*nx)

subroutine phase(conj,ntin,ntin1,ntout,ntout1,nx,nxin,nxout,rp,rq,cp,cq,ntau)
integer it,ntin,ntin1,ntout,ntout1,ntau, ix,nx,nxin,nxout, reed,
	input, output, infd, outfd, conj,inv, ntnyq, nxnyq
real  rp(ntin1,nxin), rq(ntout1,nxout),v,dx,dt, dtau, dtin, dtout, vel, ftfac
complex  cp(ntin,nx), cq(ntout,nx)
real sig1,sig2

from conj:	real d1 : dt=dtau : dtau=dt
from history:	real d2:dx
from either:	real vel=0.

infd = input();	 outfd = output()
if (conj == inv)	call putch('d1','f',dtau)
else			call putch('d1','f',dt)
call putch('d2','f',dx)
call hclose()

vel=vel/2.			# half the velocity

if(reed(infd, rp, 4*ntin1*nxin) != 4*ntin1*nxin)  call erexit('read input failed')



# make data complex
do ix=1,nxin
	do it=1,ntin1
		cp(it,ix)=cmplx(rp(it,ix),0.)

sig1 = +1.		#sign for the t axis
sig2 = -1.		#sign for the x-axis

if (conj == inv)
	{
	ftfac=1.	# fft scale

	dtin=dt;	dtout=dtau

        call phasemig(cp,ntin, nx,dtin,dx,cq,ntout,dtout,vel)  #new	
	}
else
	{

	dtin=dtau;	dtout=dt

        call phasemod(cp,ntin, nx,dtin,dx,cq,ntout,dtout,vel)  #new	

	ftfac=1./ntout	# fft scale

	}

# write real part
do ix=1,nxout
	do it=1,ntout1
		rq(it,ix)=real(cq(it,ix))*ftfac

call rite( outfd, rq, ntout1*nxout*4 )


return;		end


