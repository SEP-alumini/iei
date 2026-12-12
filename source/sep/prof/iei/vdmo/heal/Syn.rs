# Syn -- Synthetic data of heal figure.
#%
integer nt,nx,esize
from par:	integer n1:nt=150, n2:nx=80
from par:	integer esize=4
allocate:	real data(nt,nx), diff(nt,nx)

subroutine doit( nt,nx, data, diff)
integer it,nt, ix,nx
real data( nt,nx), diff(nt,nx)
real t, t0,dt, x0, dx, pi, phase
real o1,o2,d1,d2,vel
t0 = 0;		x0= 0;
dt = 1.;	dx= 1.
pi = 3.14159

from par: real o1=0, o2=0, d1=1, d2=1, vel=1

call hclose()

call zero( nt*nx, data)
do ix= 1, nx { 
	t0 = nt*dt*( 1/4. +  .02 * cos( 8.*pi*((ix-1.) /nx)) )
	do it= 1, nt { t = (it-1)*dt
		data(it,ix) = exp( -.1* (t-t0)**2 )
		}
	}
do ix=1,nx {
	diff(1,ix) = 0.
	do it=2,nt
		diff(it,ix) = data(it,ix) - data(it-1,ix)
	}
call srite('out', diff, 4*nt*nx)
return; end
