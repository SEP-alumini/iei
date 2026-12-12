#
#% end of self documentation
integer nt,nx
from history:   integer n1:nt, n2:nx
allocate:       real flip(nt,nx), p(nx,nt)

subroutine doit(nt,nx, flip,p)
integer ix,nx, iz,nz, it,nt
real    flip(nt,nx), p(nx,nt)
real    u(nx),w(nx),v(nx),y(nx),e(nx),f(nx),d(nx),  z(nt)
real alfa, beta, apb, amb, diag, offdi, dd,  vel,  a, b
from par:       real    vel=1
nz = nt;
call putlin('Make IEI fig p226 from prog like p 136')
call putch('n1','i',nx+3)
call putch('n2','i',nt)   # transposing output
call putch('n3','i',nz/2)
call hclose()
#call sreed( 'in', p, 4*nt*nx)
call sreed( 'in', flip, 4*nt*nx)
do it=1,nt
        do ix= 1, nx
                p(ix,it) = flip(it,ix)
a = vel * .008*(2*.008) / ( 8. * .012*.012 ) # v*dz*dt/(8*dx*dx)
b = 0.          # accurate x derivative parameter; simplest case b=0.
apb = a+b;      amb = a-b                       # tridiagonal coefficients
diag = 1.+2.*amb;   offdi = -amb
do iz=nz,2,-2 {                         # Climb up in steps of 2 z-levels
        do it=1,nz
                z(it) = 0
        z(iz-1) = 1.
        do ix=1,nx {
                u(ix) = p(ix,iz-1);     v(ix) = u(ix)
                }
        do it=iz,nt {       # update the differencing star
                do ix=1,nx {
                        w(ix) = u(ix);  y(ix) = v(ix);  v(ix) = p(ix,it)
                        }
                # compute right-hand-side column vector; zero-slope b.c.'s
                dd = (1.-apb)*(v(1)+w(1))+apb*(v(2)+w(2))
                d(1) = dd-diag*y(1)-offdi*(y(1)+y(2))
                do ix=2,nx-1 {
                        dd    = (1.-2.*apb)*(v(ix)+w(ix))
                        dd    = dd + apb*(v(ix-1)+w(ix-1)+v(ix+1)+w(ix+1))
                        d(ix) = dd-diag*y(ix)-offdi*(y(ix-1)+y(ix+1))
                        }
                dd = (1.-apb)*(v(nx)+w(nx))+apb*(v(nx-1)+w(nx-1))
                d(nx) = dd-diag*y(nx)-offdi*(y(nx)+y(nx-1))
                # solve tridiagonal system; zero-slope boundary conditions
                call rtris(nx,diag+offdi,offdi,diag,offdi,diag+offdi,d,u,e,f)
                do ix=1,nx
                        p(ix,it) = u(ix)
                }
        do it=1,nt {
                call srite('out',   z(it),   4)
                call srite('out',   z(it),   4)
                call srite('out',   z(it),   4)
                call srite('out', p(1,it),nx*4)
                }
        }
return; end

#   venerable tridiagonal equation solver
subroutine rtris(n,endl,a,b,c,endr,d,t,e,f)
integer i,n
real t(n),d(n),f(n),e(n),a,b,c,den,endl,endr
e(1) = -a/endl;   f(1) = d(1)/endl
do i = 2,n-1 {
        den = b+c*e(i-1)
        e(i) = -a/den
        f(i) = (d(i)-c*f(i-1))/den
        }
t(n) = (d(n)-c*f(n-1))/(endr+c*e(n-1))
do i = n-1,1,-1
        t(i) = e(i)*t(i+1)+f(i)
return;         end

