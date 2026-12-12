#
#% end of self documentation
integer nt,nx
from history:	integer n1:nt, n2:nx
allocate:	real flip(nt,nx), pp(nx,nt)

subroutine doit(nt,nx, flip,pp)
integer ix,nx, iz,nz, it,nt
real	flip(nt,nx), pp(nx,nt)
real 	u(1000),w(1000),v(1000),y(1000),e(1000),f(1000),d(1000)
real alfa, beta, apb, amb, diag, offdi, dd
call putlin('Make IEI fig p226 from prog like p 136')
from par:	integer n3:nz=4
call hclose()					#close header, no more putch
call sreed( 'in', flip, 4*nt*nx)
do it=1,nt
	do ix= 1, nx
		pp(ix,it) = flip(it,ix)
# Time Domain 15-degree Diffraction Movie
# Star:		w=p(t  ,z)	y=p(t  ,z+1)
# Star:		u=p(t+1,z)	v=p(t+1,z+1)
alfa = .125
beta = .140
apb = alfa+beta;	amb = alfa-beta	
diag = 1.+2.*amb;   offdi = -amb
do iz = 1,nz {
	do it=1,nt
		do ix= 1, nx
			flip(it,ix) = pp(ix,it)
	call srite( 'out', flip, 4*nx*nt )

	do ix=1,nx	
		{ u(ix) = pp(ix,1);	v(ix) = u(ix) }
	do it=1,nt {
		do ix=1,nx 	#update the differencing star
			{ w(ix) = u(ix);  y(ix) = v(ix);  v(ix) = pp(ix,it) }
		dd = (1.-apb)*(v(1)+w(1))+apb*(v(2)+w(2))
		d(1) = dd-diag*y(1)-offdi*(y(1)+y(2))
		do ix=2,nx-1 {
			dd    = (1.-2.*apb)*(v(ix)+w(ix))
			dd    = dd + apb*(v(ix-1)+w(ix-1)+v(ix+1)+w(ix+1))
			d(ix) = dd-diag*y(ix)-offdi*(y(ix-1)+y(ix+1))  
			}
		dd = (1.-apb)*(v(nx)+w(nx))+apb*(v(nx-1)+w(nx-1))
		d(nx) = dd-diag*y(nx)-offdi*(y(nx)+y(nx-1))
		call rtris(nx,diag+offdi,offdi,diag,offdi,diag+offdi,d,u,e,f)
		do ix=1,nx 
			pp(ix,it) = u(ix)
		}
	}
call exit(0);	end

# real tridiagonal equation solver
subroutine rtris(n,endl,a,b,c,endr,d,q,e,f)
integer i,n
real q(n),d(n),f(n),e(n),a,b,c,den,endl,endr
e(1) = -a/endl;   f(1) = d(1)/endl
do i = 2,n-1 {
	den = b+c*e(i-1);   e(i) = -a/den;   f(i) = (d(i)-c*f(i-1))/den }
q(n) = (d(n)-c*f(n-1))/(endr+c*e(n-1))
do i = n-1,1,-1
	q(i) = e(i)*q(i+1)+f(i)
return;		end
