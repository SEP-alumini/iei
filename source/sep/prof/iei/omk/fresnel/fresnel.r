integer outfd, output, getpar
character out(30)
real v,t,z,sqrt,x,r,theta,arg
v=1.
call initpar()

#outfd = output()
#if ( getpar('out','s',out) == 0 )
#	call vpfilep (outfd)
#else
#	call vpfile (out)
#call hclose()
#
#call vpstyle(1)

call vpfile('fresnel.v')

call vpfat(2)

call vpuorig (-.5,-7.)
call vpuclip (0.,-2.,3.,2.)
call vpumove (0.,-2.);  call vpudraw (0.,2.)
call vpumove (0.,0.);   call vpudraw (4.,0.)
#for( z=2.; z<2.15; z=z+.1) {
z=2.
while( z<2.15 ) {
	call vppenup ()
	#for( x=-2.; x<2.; x=x+.01) {
	x=-2.
	while(  x<2. ) {
		t = sqrt(z*z+x*x)/v
		call vpupendn (t,x)
		x=x+.01
		}
	z=z+.1
	}
call vppenup ()
t=2.1/v
call vpupendn (t,-2.)
call vpupendn (t,+2.)

theta=acos(2./2.1)
x=2.*tan(theta)
t=2./cos(theta)
call vppenup ()
call vpupendn (0.,x)
call vpupendn (t,x)

#circle
call vpuorig (-.5,-2.5)
call vpuclip (0.,-2.,3.,2.)
call vpumove (0.,-2.);  call vpudraw (0.,2.)
call vpumove (0.,0.);   call vpudraw (4.,0.)
#for( r=1.8; r<1.95; r=r+.1) {
r=1.8
while(  r<1.95 ) {
	call vppenup ()
	#for( x=-2.; x<2.; x=x+.01) {
	x=-2.
	while(  x<2. ) {
		arg = r*r-x*x
		if( arg > 0 )
			z = sqrt(arg)/v
		else
			z = 0
		call vpupendn (z,x)
		x=x+.01
		}
	r=r+.1
	}
call vppenup ()
r=1.8
call vpupendn (r,-2.)
call vpupendn (r,+2.)
theta=acos(1.8/1.9)
x=1.9*sin(theta)
call vppenup ()
call vpupendn (0.,0.)
call vpupendn (r,x)

call vpendplot ()
call exit(0)
end
