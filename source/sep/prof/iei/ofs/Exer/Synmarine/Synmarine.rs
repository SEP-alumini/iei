# Synmarine -- generate synthetic marine data
#
# 	Synmarine > out.h
# 
#% end of self doc
#
# KEYWORD Synthetic marine data
#

integer nt,nh,ns,ny,nz

from par:	integer ns=10,ng=48,nz=10,nt=256
ny=ns
nh=ng

allocate:	real pp(nt),bb(nt),refl(ny,nz),zz(nz),geol(nz)

subroutine synmarine(ns,ng,nz,nt,ny,nh,pp,bb,refl,zz,geol)
integer ns,is, ng,ig, nz,iz, nt,it, ny,iy, nh,ih
integer it0,output,outfd
real os,ds, og,dg, oz,dz, ot,dt, oy,dy, oh,dh
real s,g,z,t,y,h,vel,distance, rand, dummy
real pp(nt),bb(nt),refl(ny,nz),zz(nz),geol(nz)

from par:	real os=0, ds=0.003
from par:	real og=0, dg=0.006
from par:	real oz=0, dz=0.0256
from par:	real ot=0, dt=0.001
from par:	real vel=2.
oy=0.;	dy=0.5*dg
oh=0.;	dh=0.5*dg

to history:     integer n1:nt,n2:nh,n3:ns
to history:     real o1:ot, o2:oh, o3:os
to history:     real d1:dt, d2:dh, d3:ds

call hclose()

outfd = output()

dummy = rand(1)				# Initialize the random number generator
do iz=1,nz 				# Reflector depths
	zz(iz) = oz+(nz-1)*dz*rand(0)	# rand() lies in the interval (0.,1.)
do iz=1,nz				# Reflector strengths
	geol(iz) = 0.01*(rand(0)*2.-1.)
do iy = 1,ny				# Prepare a random earth:  refl(y,z)
	do iz = 1,nz
		refl(iy,iz) = (1.+rand(0))*geol(iz)
do it = 1,nt {				# Prepare a wavelet
	t = ot+(it-1)*dt
	bb(it) = exp(-80.*t)*sin(500*t)
	}
do is = ns,1,-1 {				# ship sails right to left
	s = os+(is-1)*ds			# shot position
	do ih = 1,nh {				
		h = oh+(ih-1)*dh		# half-offset = h = (g-s)/2
		y = s+h	        		# midpoint
		iy = y/dy+0.5
		iy = (iy-ny*(iy/ny))+1  	# earth periodic in y
		do it = 1,nt
			pp(it) = 0.
		do iz = 1,nz {				# for each reflector
			distance = sqrt(zz(iz)**2+h**2)	
			t = 2.*distance/vel
			it0 = (t-ot)/dt+1.5
			do it = 1,nt-it0 {
				pp(it+it0) = pp(it+it0) + refl(iy,iz)*bb(it)	
				}
			}
		call rite(outfd, pp, nt*4)
		}
	}
return;		end
