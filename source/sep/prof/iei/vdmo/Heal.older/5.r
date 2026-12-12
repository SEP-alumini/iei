# 
#% end of self documentation
# Author - JFC
#
define SOURCE "/sep/usr/generic/process/rmain.r"
define MAXN1 36
define MAXN2 96
# BEWARE:  n1=nx, n2=nt|nz
integer output, rite, fetch, outfd, count
real p(MAXN1,MAXN2), b(MAXN2)
real u(MAXN1),w(MAXN1),v(MAXN1),y(MAXN1),e(MAXN1),f(MAXN1),d(MAXN1)
real alfa, beta, apb, amb, diag, offdi, dd
integer ix,nx,iz,nz,it,nt, it0,ib,nb,n1,n2
call initpar()
call doc(SOURCE)
call putlin("Make IEI fig p226 from prog like p 136")
outfd = output()
if ( fetch("n1 nx","i",nx) == 0 )
	nx=36
if( n1 > MAXN1 )
	call erexit("dimension statement too small")
if ( fetch("n2 nt","i",nt) == 0 )
	nt=96
if( n2 > MAXN2 )
	call erexit("dimension statement too small")
if ( fetch("n3 nz","i",nz) == 0 )
	nz=96
call putch("n1","i",nx); call putch("n2","i",nt); call putch("n3","i",nz)
call hclose()					#close header, no more putch
# Time Domain 15-degree Diffraction Movie
# Star:		w=p(t  ,z)	y=p(t  ,z+1)
# Star:		u=p(t+1,z)	v=p(t+1,z+1)
alfa = .125
beta = .140
do it=1,nt;  do ix=1,nx;  p(ix,it) = 0.
nb = nt
call wavlet(nt,b)
do ix=1,nx {
	do it=1,nt
		p(ix,it) = 0.
	it0 = nt/4 + 5.*cos((ix-.5)*4.*3.14159/nx)
	for ( ib=1; ib<=nb & it0+ib<=nt ; ib=ib+1)
		p(ix,it0+ib) = b(ib)
	}
apb = alfa+beta;	amb = alfa-beta	
diag = 1.+2.*amb;   offdi = -amb
do iz = 1,nz {
	do it=1,nt
		count = rite( outfd, p(1,it), 4*nx )
	do ix=1,nx	
		{ u(ix) = p(ix,1);	v(ix) = u(ix) }
	do it=1,nt {
		do ix=1,nx 	#update the differencing star
			{ w(ix) = u(ix);  y(ix) = v(ix);  v(ix) = p(ix,it) }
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
			p(ix,it) = u(ix)
		}
	}
stop;	end

# real tridiagonal equation solver
subroutine rtris(n,endl,a,b,c,endr,d,q,e,f)
real q(n),d(n),f(n),e(n),a,b,c,den,endl,endr
integer i,n
e(1) = -a/endl;   f(1) = d(1)/endl
do i = 2,n-1 {
	den = b+c*e(i-1);   e(i) = -a/den;   f(i) = (d(i)-c*f(i-1))/den }
q(n) = (d(n)-c*f(n-1))/(endr+c*e(n-1))
do i = n-1,1,-1
	q(i) = e(i)*q(i+1)+f(i)
return;		end
