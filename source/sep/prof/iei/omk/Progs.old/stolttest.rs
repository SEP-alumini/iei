#% Test case for Stolt migration.
integer esize,it,nt,ix,nx, three
real vdtodx;	complex cp(256,64)
esize=8;  nx = 64;  nt = 256;  vdtodx = 1./4.	  # vdtodx= v dt/dx
from par:	integer three=0
do it=1,nt {  do ix=1,nx { cp(it,ix) = 0.}}
cp(64,17)=2.;	if( three == 3 ) { cp(32,9)=1.; cp(128,33)=4.}
call stolt( nt, nx, cp, vdtodx)
to history: integer n1:nt, n2:nx, esize
call hclose()
call srite( 'out', cp, nt*nx*8)
call exit(0);	end
