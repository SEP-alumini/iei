integer output,outfd,iw,nt,lag
real w,dt,pi,dw, rho
complex f(1024),ii,z, cz

# Fetch and check parameters
call initpar()
nt = 64;	call fetch("n1 nt","i",nt)
if( nt > 1024 ) call erexit("dimension statement too small")
rho=.92
call getpar("rho","f",rho)

# Open output file
outfd = output()

# Set some constants
dt = 1; ii = cmplx(0.,1.); pi = 3.14159265; dw = 2*pi/nt*dt

# These routines write on the header file.
call putch("nt","i",nt)
call putch("dw","f",dw)
call putch("esize","i",8)
call hclose()

#	this loop specifies a complex vector in the frequency domain.
do it = 1,nt {
         omega=2.*pi*(it-1.)/nt
         cz=cexp(cmplx(0.,omega))
         f(it)=(1.+rho*cz)/(1-rho*cz)
	}

do iw = 1,nt
	call rite( outfd, f, 8*nt)
stop
end
