#
#%
# final picture to be (256,64)
		integer	n1, n2
from either:	integer	n1=256, n2=64
allocate:	real	data(n1,n2), wavlet(n1)

subroutine dummy( n1, n2, data, wavlet)
integer i1,n1,i2,n2,t0
real data(n1,n2), wavlet(n1)
real v1, v2, z1, z2
from par:	real v1
call hclose()					#close header, no more putch
do i1=1,n1
	do i2=1,n2
		data(i1,i2) = 0
do i1=1,n1
	wavlet(i1) = 0.
do i1=1,10
	wavlet(i1) = sin(2.*3.14*i1/10.)
do i1=1,n1
	do i2=1,n2
		data(i1,i2) = 0.
z1 = .2 * n1
do i2=1,n2 {
	t0 = sqrt( z1**2 + ((-.5+i2-n2/2.)/v1)**2 )
	do i1=1,n1 {
		if (i1+t0 <= n1)
			data(i1+t0,i2) = wavlet(i1)/t0
		}
	}
call srite('out', data, 4*n1*n2)
call exit(0)
end
