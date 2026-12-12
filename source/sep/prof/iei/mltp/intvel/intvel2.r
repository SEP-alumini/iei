# Redo Alfonso's figure with LMOed peglegs.
integer outfd, output, bunch
real x,t,p,sqrt,sin1,sin2,cos1,cos2,tan1,tan2,z1,z2,v1,v2,v3,corn
v1=1.; v2=2.; v3=3.; z1=.4; z2=2.; corn=-1.5
call initpar()

#outfd = output()
#call vpfilep (outfd)
#call hclose()
#call vpstyle(1)

call vpfile ('intvel2.v')

#for( p=0.; p<1.5/v3; p=p+1./v3) {
p=0.
while( p<1.5/v3 ){
	call vpuorig (0.,corn)
	call vpuclip (-.01,-1.,3.71,2.502+p*v3)
	call vpfat (4)
	call vpumove (0.,-3.);     call vpudraw (0.,4.)
	call vpumove (0.,0.);      call vpudraw (6.,0.)
	call vpfat (0)
	do bunch=1,10 {                         # sea floor multiples
		call vppenup ()
		#for( sin1=-.995; sin1<=1.; sin1=sin1+0.01) {
		sin1=-.995
		while( sin1<=1. ) {
			cos1=sqrt(1.-sin1*sin1)
			tan1=sin1/cos1
			x=z1*tan1*bunch
			t=z1/v1/cos1*bunch
			t=t-p*x
			call vpupendn (t,.5*x)
			sin1=sin1+0.01
			}
		}
	#for( t= 0.; t<4.; t=t+.1 ) {
	t= 0.
	while(  t<4.) {
		call vpumove (t,-1.); call vpudraw (t,5.)
		t=t+.1
		}
	#for( x=-1.; x<5.; x=x+.5 ) {
	x=-1.; 
	while( x<5. ) {
		call vpumove (0.,x);  call vpudraw (5.,x)
		x=x+.5
		}
	do bunch=1,10 {                 # peglegs
		call vppenup ()
		#for( sin2=-.99; sin2<=1.; sin2=sin2+0.02) {
		sin2=-.99
		while(  sin2<=1. ) {
			cos2=sqrt(1.-sin2*sin2)
			sin1=v1*sin2/v2
			cos1=sqrt(1.-sin1*sin1)
			tan1=sin1/cos1
			tan2=sin2/cos2
			x = z1*tan1*bunch    + z2*tan2
			t = z1/v1/cos1*bunch + z2/v2/cos2
			t=t-p*x
			call vpupendn (t,.5*x)
			sin2=sin2+0.02
			}
		}

	corn=corn-4.5
	call vpuorig (0.,corn)
	p=p+1./v3
	}
call vpendplot ()
call exit(0)
end
