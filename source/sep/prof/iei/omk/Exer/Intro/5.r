########################################################################
#
#	GP284 Computer Assignment 1 
#

integer nt,nx,nz,it,ix,iz,its
real dt,dx,p(500),b(500)


nt = 500;	call fetch('nt','i',nt);	call putch('n1','i',nt);
nx = 24;	call fetch('nx','i',nx);	call putch('n2','i',nx);
dt = 0.004;	call fetch('dt','f',dt);	call putch('d1','f',dt);
dx = 50.0;	call fetch('dx','f',dx);	call putch('d2','f',dx);
nz = 5;		call fetch('nz','i',nz);
call putch('t0','i',0)
call putch('x0','i',0)
call putch('label1','s','time (sec)'); 
call putch('label2','s','distance (meters)');
call putch('title','s','Problem 5.r')
call hclose()

do it = 1,nt						# Prepare a wavelet
	{
	b(it) = exp(-(it-1)*.02)*sin(.5*(it-1))
	}
do ix = 1,nx {						# Compute seismograms
	do it = 1,nt
		{
		p(it) = 0.
		}
	do iz = 1,nt,nt/nz {
		its = sqrt(iz**2+400.*(ix-1)**2)	# Hyperbolic Arrivals
		do it = 1,nt-its
			{
			p(it+its) = p(it+its) + b(it)	# Superpose wavelets.
			}
		}
	call srite( 'out', p(1), nt*4) 			# Write a seismogram
	}
call exit(0)
stop; end






