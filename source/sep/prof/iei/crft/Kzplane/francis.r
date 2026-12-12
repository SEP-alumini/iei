integer outfd, output, isize, job, nfat, ncurve, ntheta
real x,y, rads, theta, real, aimag, rho, w0, size, k2
complex cs, cz
call initpar()
outfd = output()
call vpfilep (outfd)
call hclose()
call vpstyle(1)
rho = .9;       call getpar('rho' ,'f',rho)
k2 = 1.;        call getpar('k2'  ,'f',k2)
nfat= 5;        call getpar('nfat','i',nfat)
ncurve= 10;     call getpar('ncurve','i',ncurve)
ntheta= 271;    call getpar('ntheta','i',ntheta)
w0 = (1-rho)/(1+rho);           k2 = k2/(w0*w0)
do job= 1,4 {
	call vpuorig ( -1.75, -1.5-2.00*(job-1) )
	call vpuclip (-.90,-.90,+.90,.90)
	call vpfat (nfat)
	call vpumove (0.,-2.);  call vpudraw (0.,2.)
	call vpumove (-4.,0.);  call vpudraw (4.,0.)
	call vpfat (0)
	do isize = ncurve,0,-1 {
		size = .3**(isize*(10./ncurve))
		call vppenup ()
		for( theta = -180.; theta<180.1; theta=theta + 360./ntheta ) {
			rads = 2. * 3.14159265 * theta / 360.
			cz = cexp( cmplx(0.,rads) )
			cs = (1.- rho * cz ) / (1.+ rho * cz)
			cs = cs / w0
			if      (job == 1)
				cs = cs
			else if ( job == 2 )
				cs = cs * cs
			else if ( job == 3 )
				cs = cs*cs + k2
			else if ( job == 4)
				cs = csqrt( cs*cs + k2 )
			cs = cs * size *.5
			x = real(  cs ); y = aimag( cs )
			call vpupendn (-x,-y)
			}
		}
	}
do job= 1,4 {
	call vpuorig ( -4.00, -1.5-2.00*(job-1) )
	call vpuclip (-.90,-.90,+.90,.90)
	call vpfat (nfat)
	call vpumove (0.,-2.);  call vpudraw (0.,2.)
	call vpumove (-4.,0.);  call vpudraw (4.,0.)
	}
call vpendplot ()
call exit(0)
end
