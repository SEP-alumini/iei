#% Wave field extrapolation program
subroutine test()
complex cd(48), pp(48), aa, a, b, c, cshift
real ppp(96,48,12), phase, pi2, dx, dz, v, z0, x0, dt, dw, lambda, w, wov, x
integer it, nt, ix, nx, iz, nz, iw, nw, itnt, esize;  esize=4

nt=12; nx=48; nz=96; dx=2; dz=1; pi2=2.*3.141592
v=1; lambda=nz*dz/4; dw=v*pi2/lambda; dt=pi2/(nt*dw); nw=2

do iz= 1,nz { do ix=1,nx { do it=1,nt { ppp(iz,ix,it) = 0. }}}
do iw= 1, nw {				# superimpose nw frequencies
	w =  iw*dw;      wov = w/v	# frequency / velocity
	x0 = nx*dx/3; z0 = nz*dz/3
	do ix= 1, nx {			# initial conditions for a
		x = ix*dx-x0;		# collapsing spherical wave
		phase = -wov * sqrt( z0**2+x**2)
		pp(ix) = cexp( cmplx( 0., phase))
		}
	aa = dz/(4.*(0.,-1.)*wov*dx**2)	# tridiagonal matrix coefficients
	a = -aa;      b = 1.+2.*aa;      c = -aa
	do iz= 1, nz {			# extrapolation in depth
		do ix= 2, nx-1		# diffraction term
			cd(ix) = aa*pp(ix+1) + (1.-2.*aa)*pp(ix) + aa*pp(ix-1)
		cd(1) = 0.;      cd(nx) = 0.
		call ctris( nx, -a, a, b, c, -c, cd, pp)
		cshift = cexp( cmplx( 0., wov*dz))
		do ix= 1, nx			# shifting term
			pp(ix) = pp(ix) * cshift
		do it=1, nt {			# evolution in time
			cshift = cexp( cmplx( 0.,- w*it*dt))
			do ix= 1, nx
				ppp(iz,ix,it) = ppp(iz,ix,it) + pp(ix)*cshift
			}
		}
	}
to history:	integer n1:nz, n2:nx, n3:nt, esize
call hclose();	call srite('out', ppp, nt*nx*nz*4)
call exit(0);	end
