integer outfd, output, nfat
real x,t,p,sqrt,sin1,sin2,cos1,cos2,tan1,tan2,z1,z2,v1,v2,tau1,tau2
v1=1.; v2=2.; z1=1.; z2=2.25;
nfat = 6
call initpar()
outfd = output()
#call vpfilep (outfd)
#call hclose()
#call vpstyle(1)

call vpfile('sslayer.v')

call vpuorig (0.,-.5)
call vpuclip (-.02,-.02,3.,3.)
call vpfat (nfat)
call vpumove (0.,0.);  call vpudraw (0.,3.)
call vpumove (0.,0.);   call vpudraw (3.,0.)
call vpfat (0)

call vputext( 0.2, 2.8,  5, 90, 'x')
call vputext( 2.97, 0.10,  5, 90, 't')
call vputext( 1.2, 0.15,  5, 90, 'a')
call vputext( 1.8, 1.1,  5, 90, 'b')
call vputext( 2.0, 2.4,  5, 90, 'c')

call vpcolor(7);
#call vptext(1.,1.,5,0,'testing')
#call vpcolor(0);
#call vptext(2.,2.,5,0,'testing')

call vppenup ()
#for( sin1=0.; sin1<=1.; sin1=sin1+0.005) {
sin1=0.
while( sin1<=1.) {
	cos1=sqrt(1.-sin1*sin1)
	tan1=sin1/cos1
	x=z1*tan1
	t=z1/v1/cos1
	call vpupendn (t,x)
	sin1=sin1+0.005
	}
call vppenup ()
call vpupendn (0.,0.)
call vpupendn (100./v1,100.)
call vppenup ()
#for( sin2=0.; sin2<=1.; sin2=sin2+0.005) {
sin2=0.
while( sin2<=1.) {
	cos2=sqrt(1.-sin2*sin2)
	sin1=v1*sin2/v2
	cos1=sqrt(1.-sin1*sin1)
	tan1=sin1/cos1
	tan2=sin2/cos2
	x=z1*tan1+z2*tan2
	t=z1/v1/cos1+z2/v2/cos2
	call vpupendn (t,x)
	sin2=sin2+0.005
	}
call vppenup ()
sin1=v1/v2;     cos1=sqrt(1.-sin1*sin1);        tan1=sin1/cos1
call vpupendn (z1/cos1/v1,z1*tan1)
call vpupendn (z1/cos1/v1+10./v2 ,z1*tan1+10.)

call vpuorig (0.,-4.25)
call vpuclip (0.,0.,3.,3.)
call vpfat (nfat)
call vpumove (0.,0.);   call vpudraw (0.,3.)
call vpumove (0.,0.);   call vpudraw (3.,0.)
call vpfat (0)
call vputext( 0.2, 2.8,  5, 90, 'p')
call vputext( 2.97, 0.10,  5, 90, 'tau')
call vputext( 1.2, 0.15,  5, 90, 'a')
call vputext( 0.9, 2.0,  5, 90, 'b')
#call vputext( 1.6, 1.9,  5, 90, 'c')
call vputext( 1.0, 1.2,  5, 90, 'c')

call vppenup ()
#for( sin1=0.; sin1<=1.; sin1=sin1+0.005) {
sin1=0.;
while( sin1<=1. ) {
	cos1=sqrt(1.-sin1*sin1)
	p=sin1/v1
	tau1=z1*cos1/v1
	call vpupendn (tau1,p*2.4)
	sin1=sin1+0.005
	}
call vppenup ()
#for( sin2=0.; sin2<=1.; sin2=sin2+0.005) {
sin2=0.
while( sin2<=1. ) {
	p=sin2/v2
	cos2=sqrt(1.-sin2*sin2)
	sin1=v1*sin2/v2
	cos1=sqrt(1.-sin1*sin1)
	tau2=z1/v1*cos1+z2/v2*cos2
	call vpupendn (tau2,p*2.4)
	sin2=sin2+0.005
	}

call vpendplot ()
call exit(0)
end

