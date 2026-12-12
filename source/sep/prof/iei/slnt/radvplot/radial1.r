integer outfd, output, count, getpar, nfat
character out(30)
real v,r,t,z,sqrt,x
nfat= 6
v=1.
call initpar()

#outfd = output()
#if ( getpar('out','s',out) == 0 )
#	call vpfilep (outfd)
#else
#	call vpfile (out)
#call hclose()
#call vpstyle(1)
call vpfile ('radial1.v')

call vpuorig (-.5,-2.5)
call vpuclip (-.03,-2.,4.,2.)
call vpfat (nfat)
call vpumove (0.,-2.);  call vpudraw (0.,2.)
call vpumove (0.,0.);   call vpudraw (4.,0.)
call vpfat (0)
call vputext( 0.2, 1.8,  5, 90, 'x')
call vputext( 3.97, 0.10,  5, 90, 't')
#for( z=.5; z<4.; z=z+.5) {
z=.5
while( z<4. ) {
	call vppenup ()
	#for( x=-2.; x<2.; x=x+.01) {
	x=-2.
	while( x<2. ) {
		t = sqrt(z*z+x*x)/v
		call vpupendn (t,x)
		x=x+.01
		}
	z=z+.5
	}

call vpuorig (-.5,-7.5)
call vpuclip (-.03,-2.,4.,2.)
call vpfat (nfat)
call vpumove (0.,-2.);  call vpudraw (0.,2.)
call vpumove (0.,0.);   call vpudraw (4.,0.)
call vpfat (0)
call vputext( 0.2, 1.8,  5, 90, 'r')
call vputext( 3.97, 0.10,  5, 90, 't')
#for( z=.5; z<4.; z=z+.5) {
z=.5
while(  z<4. ) {
	call vppenup ()
	#for( r=-.995; r<1.; r=r+.01) {
	r=-.995
	while(  r<1. ) {
		t = z / sqrt(v*v-r*r)
		call vpupendn (t,r)
		r=r+.01
		}
	z=z+.5
	}
call vpendplot ()
call exit(0)
end
