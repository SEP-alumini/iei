integer outfd, output, nfat
real v,p,t,z,sqrt,x
nfat = 6
v=1.
call initpar()
#outfd = output()
#call vpfilep (outfd)
#call hclose()
#call vpstyle(1)

call vpfile ('sstt.v')

call vpuorig (0.,-2.)
call vpuclip (-.05,-2.,4.,2.)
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
	while(  x<2. ) {
		t = sqrt(z*z+x*x)/v
		call vpupendn (t,x)
		x=x+.01
		}
	z=z+.5
	}
call vpuorig (0.,-7.)
call vpuclip (-.05,-2.,4.,2.)
call vpfat (nfat)
call vpumove (0.,-2.);  call vpudraw (0.,2.)
call vpumove (0.,0.);   call vpudraw (4.,0.)
call vpfat (0)
call vputext( 0.2, 1.8,  5, 90, 'p')
call vputext( 3.97, 0.10,  5, 90, 'tau')
#for( z=.5; z<4.; z=z+.5) {
z=.5;
while( z<4. ) {
	call vppenup ()
	#for( p=-.99; p<1.; p=p+.01) {
	p=-.99
	while( p<1. ) {
		t = z / v * sqrt(1. - p*p*v*v)
		call vpupendn (t,p)
		p=p+.01
		}
	z=z+.5
	}
call vpendplot ()
call exit(0)
end
