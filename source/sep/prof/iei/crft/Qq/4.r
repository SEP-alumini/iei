implicit complex (c)
integer output,outfd,iw,nt,lag
real w,dt,pi,dw, rho, gamma
complex f(1024),ii,z, cz
call initpar()

# Fetch and check parameters
nt = 64;	call fetch('n1 nt','i',nt)
if( nt > 1024 ) call erexit('dimension statement too small')

# Open output file
outfd = output()

# Set some constants
dt = 1; ii = cmplx(0.,1.); pi = 3.14159265; dw = 2*pi/nt*dt

# These routines write on the header file.
call putch('nt','i',nt)
call putch('dw','f',dw)
call putch('esize','i',8)
call hclose()

#	this loop specifies a complex vector in the frequency domain.
pi = 3.141592654
t0=nt/3
call getpar('t0','f',t0)
#call getpar('gamma','f',gamma)
do it = 1,nt {
	omega =  2.*pi*(it-1.)/nt + 1.e-10
	if (omega > pi )
		omega = omega - 2*pi
        comega=(0.,-1.)*omega
	gamma= .97
	f(it)= cexp(-t0 * comega**gamma)	# works
	gamma = .94
	f(it)= cexp(-t0 * comega**((gamma+1)/2.))
	}
f(1) = .5* ( f(1) + conjg( f(1) ) )
iom=nom/2+1
f(iom) = .5 * ( f(iom) + conjg(f(iom)) )

do iw = 1,nt
	call rite( outfd, f, 8*nt)
call exit(0)
end
