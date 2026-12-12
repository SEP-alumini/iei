integer outfd, output, job, nfat, ntheta
real x,y, rads, theta, real, aimag, rho, k2
complex cs, cz
		nfat= 5; ntheta= 271; ntheta=101
call initpar()
outfd = output()
call vpfilep (outfd)
call hclose()
			rho = .98;	k2 = .05
do job= 1,5 {
	call vpuorig ( -1.75-2.20*(job-1), -1.5 )
	call vpuclip (-1.,-1.,1.3,1.1)
	call vpfat (nfat)
	call vpumove (0.,-.9);  call vpudraw (0.,.9)
	call vpumove (-.5,0.);  call vpudraw (1.2,0.)
	call vputext( .1,  .9, 4,0, 'Im')
	call vputext( 1.05, -.2, 4,0, 'Re')
	if( job == 1) {
		call vputext( .15, -.7, 4,0, '\\F10 w=-p')
		call vputext( .15,  .6, 4,0, '\\F10 w=+p')
		}

	call vpfat (0)
	call vppenup()
	for( theta = -180.; theta<180.1; theta=theta + 360./ntheta ) {
		rads = 2. * 3.14159265 * theta / 360.
		cz = cexp( cmplx(0.,rads) )
		cs = (1.- rho * cz )/2.
		if      ( job == 1) cs = cmplx( .1, .8*theta/180.)
		if      ( job == 2) cs = cs
		else if ( job == 3) cs = cs * cs
		else if ( job == 4) cs = cs*cs + k2
		else if ( job == 5) cs = csqrt( cs*cs + k2 )
		x = real(  cs ); y = aimag( cs )
		call vpupendn ( x, -y)
		}
	}
call vpendplot ()
call exit(0)
end
