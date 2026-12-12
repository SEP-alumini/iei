#
#% Test case for two-dimensional Fourier Transformation
integer i1

subroutine doit()
integer it,nt,ix,nx
complex cp(64,64), cwork(64)
#bob changed b(3) to b(4)
real b(4)
integer nb, i
nb=4
b(1) = 1.
b(2) = 3.
b(3) = 3.
b(4) = 1.
nx = 64;	nt = 64
call putch('n1','i',nt)
call putch('n2','i',nx)
call putch('esize','i',8)
call putch('label1','s','time') 
call putch('label2','s','space')
call hclose()
do it=1,nt
	do ix=1,nx
		cp(it,ix)=0.
do ix=33,64{
	do i=1,4 {
		it = (ix-32)*2 + i-1
		if( 0 < it && it <= nt)
			cp(it,ix) = b(i)
		}}
do ix =1,32{
	do i=1,4 {
		it = (32-ix)*2 + i-1
		if( 0 < it && it <= nt)
			cp(it,ix) = b(i)
		}}
do ix=1,nx
	call srite( 'out', cp(1,ix), 8*nt )
call exit(0);	end
