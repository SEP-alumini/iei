integer outfd, output, getpar
character out(30)
real v,t,z,sqrt,x
v=.7

call initpar()
#outfd = output()
#if ( getpar('out','s',out) == 0 )
#	call vpfilep (outfd)
#else
#	call vpfile (out)
#call hclose()

#call vpstyle(1)
call vpfile ('hyptronic.v')
call vpuorig (-.5,-2.5)
call vpuclip (0.,-2.01,3.,2.)
call vpumove (0.,-2.);  call vpudraw (0.,2.)
call vpumove (0.,0.);   call vpudraw (3.,0.)

call vpumove (0.,-2.);  call vpudraw (0.,+2.);  call vpudraw (3.,+2.);  call vpudraw (3.,-2.)
call vpudraw (0.,-2.)
call vpuclip (0.,-2.,2.3,2.)
#for( z=.15; z<4.; z=z+.15) {
z=.15
while( z<4.) {
	call vppenup ()
	#for( x=-2.; x<2.; x=x+.01) {
	x=-2.
	while( x<2. ) {
		t = sqrt(z*z+x*x)/v
		call vpupendn (t,x)
		x=x+.01
		}
	z=z+.15
	}

call vpendplot ()
call exit(0)
end
