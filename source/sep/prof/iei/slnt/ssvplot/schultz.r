integer outfd, output, nlayer, i, l, datum, nfat
real p,sqrt,sini,sinl,cosi,tau,corn
real v(4), z(4)
data v/1.2,1.8,1.5,2.5/
data z/1.2,1.8,1.5,2.5/
call initpar()
nfat = 6
#outfd = output()
#call hclose()
#call vpfilep (outfd)
#call vpstyle(1)

call vpfile ('schultz.v')

nlayer=4;       corn=-.5
do i=1,nlayer
	z(i)=z(i)*.45
call vpuorig (0.,corn)
call vppenup ()
call vpfat (nfat)
call vpumove (0.,0.);  call vpudraw (0.,1.)
call vpumove (0.,0.);   call vpudraw (2.,0.)
call vpfat (0)
tau=0.
do i=1,nlayer {
	call vpupendn (tau,v(i)/3.)
	tau=tau+z(i)/v(i)
	call vpupendn (tau,v(i)/3.)
	}
corn=corn-1.3
do datum=1,nlayer {
	call vpuorig (0.,corn);    call vpuclip (-.03,-.03,2.,2.)
	call vpfat (nfat)
	call vpumove (0.,0.);  call vpudraw (0.,2.)
	call vpumove (0.,0.);   call vpudraw (2.,0.)
	call vpfat (0)
	do l=1,nlayer {
		call vppenup ()
		#for( sinl=0.0; sinl<=1.; sinl=sinl+0.002) {
		sinl=0.0
		while( sinl<=1. ) {
			p=sinl/v(l);    tau=0.
			do i=1,l {
				sini=v(i)*sinl/v(l)
				if ( sini>=1. )
#					break 2
					goto 899
				cosi=sqrt(1.-sini*sini)
				if(i>=datum)
					tau=tau+z(i)/v(i)*cosi
				else
					tau=tau+z(i)/v(i)
				}
			call vpupendn (tau,p*2)
			sinl=sinl+0.002
			}
899 		continue
		}
	corn=corn-2.3
	}
call vpendplot ()
call exit(0)
end
