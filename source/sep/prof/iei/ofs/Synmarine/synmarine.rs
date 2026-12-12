#% Synthetic marine data tape movie generation
integer esize,it,nt,ih,nh,is,ns,iz,nz,it0,iy
real p(512),b(512),refl(25,16),z(25),geol(25),rand01
nt = 512;	nh = 48;	ns = 10;	nz = 25;	esize=4
to history:	integer esize, n1:nt, n2:nh, n3:ns
call hclose()
write(0,*) "ok"
do iz= 1, nz				# Reflector depth
	z(iz) =  nt*rand01()		# rand01() is 0<random<1
write(0,*) "ok"
do iz= 1, nz				# Reflector strength with depth.
	geol(iz) = 2.*rand01()-1.
do is= 1, ns				# Give texture to the Geology
	do iz = 1,nz
		refl(iz,is) = (1.+rand01())*geol(iz)
do it= 1, nt					# Prepare a wavelet
	b(it) = exp(-it*.08)*sin(.5*it-.5)
do is= ns, 1, -1 {				# Shots. Run backwards.
	do ih= 1, nh {				# down cable h = (g-s)/2
		iy = (is-1)+(ih-1)		# y = midpoint
		iy = 1 + (iy-ns*(iy/ns))	# periodic with midpoint
		do it= 1, nt
			p(it) = 0.
		do iz= 1, nz {			# Add hyperbola for each layer
			it0 = sqrt( z(iz)**2 + 100.*(ih-1)**2 )	
			do it= 1, nt-it0 {	# Add in the wavelet
				p(it+it0) = p(it+it0) + refl(iz,iy)*b(it)	
				}
			}
		call srite( 'out', p, nt*4)
#		write(3,rec=kbyte) (p(it),it=1,nt);	kbyte = kbyte+nt*4
		}
	}
call exit(0);		end
