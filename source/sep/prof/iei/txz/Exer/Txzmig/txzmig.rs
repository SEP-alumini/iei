# 15 degree migration in the time and space domain
#%
real vel, dz,dt,dx
integer nx,nz,nt,izstep,np
from history:	integer n2:nt=300
from history:	integer n1:nx=300
from history:	real d2:dt=0.008
from history:	real d1:dx=0.012
dz=dt
nz = nt; izstep=2;  np = nz/izstep + 1
to history:	integer n3:np
to history:	integer n2:nx
to history:	integer n1:nz
to history:	real d2:dx
to history:	real d1:dz

from par:	real vel:vel=1.0
call hclose()

allocate:	real p(nx,nt),prite(nt),u(nx),w(nx),v(nx),y(nx),e(nx)
allocate:	real f(nx),d(nx),z(nt)


subroutine txzmig(vel,nx,nz,nt,dx,dz,dt,p,prite,u,w,v,y,e,f,d,z,izstep,np)
integer ix,nx,iz,nz,it,nt,i,infd,input,outfd,output,izstep,np
real p(nx,nt),prite(nt),u(nx),w(nx),v(nx),y(nx)
real e(nx),f(nx),d(nx),z(nt)
real alpha,diag,offdi,dd,vel, dz,dt,dx

infd = input();		outfd=output()

# Read data
do iz = 1 , nz
{
	call reed(infd,p(1,iz),4*nx)
}

alpha = vel*(izstep*dz)*dt/(8.*dx*dx)
# tridiagonal coefficients
diag = 1.+2.*alpha;   offdi = - alpha
#do iz=nz,2,-izstep    # REVERSE THIS LOOP FOR MIGRATION 
do iz=2,nz,izstep    # REVERSE THIS LOOP FOR MIGRATION 
	{			# Climb up in 'izstep' steps of z-levels
	do i=1,nz;   z(i)=0.;   z(iz)=1.  # Pointer to current z-level
#	call rite(outfd,z,nt*4)	# output the pointer's position
	do ix=1,nx	# ouput intermediate results	
		{
		do i=1,nz
			{
			prite(i) = p(ix,i)	
			}
		call rite(outfd,prite,nt*4)
		}
	
	do ix=1,nx  # finite-difference grid boundary conditions 
		{   # CHANGE FOR MIGRATION w(ix) = 0.  and u(ix) = w(ix)
		u(ix) = p(ix,iz-1)
		v(ix) = u(ix)
		w(ix) =0.
		u(ix) =w(ix)
		}

	#do it=iz,nt {  # REVERSE THIS LOOP FOR MIGRATION
	do it=nt,iz,-1 {  # REVERSE THIS LOOP FOR MIGRATION
		# update the differencing star
		# Differencing star:	w=p(t,z)	y=p(t,z+1)
		#			u=p(t+1,z)	v=p(t+1,z+1)
                # CHANGE THE UPDATE OF THE STAR FOR MIGRATION TO
		#                	y(ix) = w(ix)
                #                       v(ix) = u(ix)
                #                       w(ix) = p(ix,it)
		#			
		do ix=1,nx {
			#w(ix) = u(ix)
			#y(ix) = v(ix)
			#v(ix) = p(ix,it)
			y(ix) = w(ix)
			v(ix) = u(ix)
			w(ix) = p(ix,it)
			}
		# compute right-hand-side column vector; zero-slope b.c.'s
		dd = (1.-alpha)*(v(1)+w(1))+alpha*(v(2)+w(2))
		d(1) = dd-diag*y(1)-offdi*(y(1)+y(2))
		do ix=2,nx-1 {
			dd    = (1.-2.*alpha)*(v(ix)+w(ix))
			dd    = dd + alpha*(v(ix-1)+w(ix-1)+v(ix+1)+w(ix+1))
			d(ix) = dd-diag*y(ix)-offdi*(y(ix-1)+y(ix+1))
			}
		dd = (1.-alpha)*(v(nx)+w(nx))+alpha*(v(nx-1)+w(nx-1))
		d(nx) = dd-diag*y(nx)-offdi*(y(nx)+y(nx-1))
		# solve tridiagonal system; zero-slope boundary conditions
		call rtris(nx,diag+offdi,offdi,diag,offdi,diag+offdi,d,u,e,f)
		do ix=1,nx 
			p(ix,it) = u(ix)
		}
	}

do ix=1,nx	# ouput final modeled surface record 
		{
		do i=1,nz
			{
			prite(i) = p(ix,i)	
			}
		call rite(outfd,prite,nz*4)
		}
call exit(0)
stop;	end

