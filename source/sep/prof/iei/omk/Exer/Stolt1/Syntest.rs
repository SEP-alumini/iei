# Syntest -- Generate synthetic data
#
# 	Syntest n1=128 n2=32 o1=0 d1=0.0025 o2=0 d2=0.01 > out.h
# 
#% end of self doc
#

integer nz, nx

from par:	integer n1:nz=128, n2:nx=32

allocate:	real data(nz*nx)

subroutine submain(nz,nx,data)
integer nz,nx,iz,ix
integer output, outfd
real z0,dz,x0,dx
real z,x
real data(nz,nx)

from par:	real d1:dz,d2:dx
from par:	real o1:z0=0.,o2:x0=0.

outfd = output()

call hclose()

do ix=1,nx 
	do iz=1,nz
		data(iz,ix)=0.
data(40,16)=1.
do ix=1,nx {
	x = (-0.5*(nx-1)+ix-1)/nx
	z = z0+0.4*(nz-1)*dz + 0.04*cos(2.*3.14*x)
	iz = (z-z0)/dz+0.5
	data(iz,ix) = 1.
	}
call rite( outfd, data, nz*nx*4 )
return;		end

