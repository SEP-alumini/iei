#
#%
integer nx,nt,nw
from par:	integer n2:nx, n1:nt, nw
allocate:	real p(nt),q(nt), filt(nt),amp(nx)

subroutine dummy(nt,nx,nw, p, filt, amp, q )
integer kb3,kb4,nt,nx,nw,it,ix,jx,iw,it0,interv
real p(nt), q(nt), filt(nt), amp(nx)
real scale,vdtodx,freq

from par:	integer n2:nx, n1:nt, nw
from par:	real    vdtodx, freq

#call getch('n2','d',nx)
#call getch('n1','d',nt)
#call getch('nw','d',nw)
#call getch('vdtodx','f',vdtodx)
#call getch('freq','f',freq)

call auxputch('n1','d',nt,'a.H')
call auxputch('n2','d',nx,'a.H')
call auxputch('n3','d',1,'a.H')
call auxputch('esize','d',4,'a.H')

call auxputch('n1','d',nt,'b.H')
call auxputch('n2','d',nx,'b.H')
call auxputch('n3','d',1,'b.H')
call auxputch('esize','d',4,'b.H')
call hclose()
do ix=1,nx
	amp(ix)=0
interv=sqrt(160.)
ix=1;
while( ix<=nx) {
	amp(ix)=interv+3
	ix =ix+interv
	if( interv>1)
		interv=interv-1
	}
do it = 1,nw
	filt(it) = exp(-it*freq*.2) * sin(freq*it-.5)         #wavelet

do ix = 1,nx {                                          # Compute seismograms
	do it = 1,nt
		q(it) = 0.
	if( amp(ix)==0 )
		 do it=1,20
			q(nt/2+it)=1.  				#input space
	call srite( 'a.H', q, 4*nt)

	#output space after Kirchhoff like process
	do it= 1, nt
		p(it) = 0.
	do jx= 1, nx {
		if( amp( jx)==0 ) next                     #no contribution
		it0 = sqrt((nt/2.)**2+((ix-jx)/vdtodx)**2)
		scale = amp( jx)/it0
		do it = 1, nw
			if( it+it0 < nt)
				p(it+it0) = p(it+it0) + scale * filt(it)
		}
	call srite( 'b.H', p, 4*nt)
	}
call exit(0)
end
