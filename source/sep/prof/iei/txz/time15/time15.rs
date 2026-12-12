# Time Domain 15-degree Diffraction Movie
# Star:		w=p(t  ,z)	y=p(t  ,z+1)
#%Star:		u=p(t+1,z)	v=p(t+1,z+1)
subroutine test()
real p(37,96),u(36),w(36),v(36),y(36),e(36),f(36),d(36),z(96),alfa,beta
real apb, amb, diag, offdi, dd
integer i,ix,nx,iz,nz,it,nt,esize
nx = 36;   nz = 96;   nt = 96;	esize=4
to history:	integer esize, n1:nx+1, n2:nz, n3:nz/2
call hclose()
alfa = .125		# v*dz*dt/(8*dx*dx)
beta = .140		# accurate x derivative parameter; simplest case b=0.
do iz = 1,nz { do ix=1,nx { p(ix,iz) = 0.}}
do iz = nz/5, nz, nz/4			# Set up initial model
	do it= 1,15			# of 4 band limited
		do ix= 1,4		# "point" scatterers.
			p(ix,it+iz) = (5.-ix)*(8-it)*exp(-.1*(it-8)**2)
apb = alfa+beta;	amb = alfa-beta	# tridiagonal coefficients
diag = 1.+2.*amb;   offdi = -amb
do iz= nz, 2, -2 {			# Climb up in steps of 2 z-levels
	do i=1,nz{ p(nx+1,i)=0}; p(nx+1,iz)=1.  # Pointer to current z-level
	call srite('out', p, nz*(nx+1)*4)
	do ix= 1, nx	
		{ u(ix) = p(ix,iz-1);	v(ix) = u(ix) }
	do it= iz, nt {
		do ix= 1, nx 		#update the differencing star
			{ w(ix) = u(ix);  y(ix) = v(ix);  v(ix) = p(ix,it) }
		dd = (1.-apb)*(v(1)+w(1))+apb*(v(2)+w(2))
		d(1) = dd-diag*y(1)-offdi*(y(1)+y(2))
		do ix= 2, nx-1 {
			dd    = (1.-2.*apb)*(v(ix)+w(ix))
			dd    = dd + apb*(v(ix-1)+w(ix-1)+v(ix+1)+w(ix+1))
			d(ix) = dd-diag*y(ix)-offdi*(y(ix-1)+y(ix+1))   }
		dd = (1.-apb)*(v(nx)+w(nx))+apb*(v(nx-1)+w(nx-1))
		d(nx) = dd-diag*y(nx)-offdi*(y(nx)+y(nx-1))
		call rtris(nx,diag+offdi,offdi,diag,offdi,diag+offdi,d,u)
		do ix= 1, nx 
			p(ix,it) = u(ix)
		}
	}
return;	end
