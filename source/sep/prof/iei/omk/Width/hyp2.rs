
# final picture to be (256,64)
integer input, output, reed, rite, fetch, infd, outfd, count
integer it,nt,ix,nx,t0
real data(512,100), wavlet(512), v1, v2, z1, z2
#infd = input()
outfd= output()
count = fetch('n1','i',nt)
if( count == 0 )
	call erexit('nt is required')
if( nt > 512 )
	call erexit('dimension statement too small')
count = fetch('n2','i',nx)
if( count == 0 )
	call erexit('nx is required')
if( nx > 100 )
	call erexit('dimension statement too small')
count = fetch ('v1','f',v1)
count = fetch ('v2','f',v2)
call putlin('Here is a test from fortran')
call putch('n1','i',nt);	call putch('n2','i',nx)
call hclose()					#close header, no more putch
#do ix=1,nx
#	count = reed( infd, data(1,ix), 4*nt )
do it=1,nt
	wavlet(it) = 0.
do it=1,10
	wavlet(it) = sin(2.*3.14*it/10.)
do it=1,nt
	do ix=1,nx
		data(it,ix) = 0.
z1 = .2 * nt
z2 = .35 * nt
do ix=1,nx {
	t0 = sqrt( z1**2 + ((-.5+ix-nx/5.)/v1)**2 )
	do it=1,nt {
		if (it+t0 <= nt)
			data(it+t0,ix) = wavlet(it)/t0
		}
	}
do ix=1,nx {
	t0 = sqrt( z2**2 + ((-.5+ix-nx/5.)/v2)**2 )
	do it=1,nt {
		if (it+t0 <= nt)
			data(it+t0,ix) = data(it+t0,ix) + wavlet(it)/t0
		}
	}
do ix=1,nx
	count = rite( outfd, data(1,ix), 4*nt )
call exit(0)
end
