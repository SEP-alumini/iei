implicit character (a-z)
integer outfd, output, fetch, getch
real dt,dx, xmax, tmax, x,t,z, x0,t0, v(2)
integer it,nt, ix,nx, i, itlast, iv, nv
call initpar()
outfd = output()
call vpfilep( outfd)
call hclose()




#
##%
#subroutine goodie()
#implicit character (a-z)
##integer outfd, output, fetch, getch

#call initpar()
##call hclose()
#outfd = output()
#call vpfilep( outfd)



nt = 60;	nx   =10
tmax = 9.5;	xmax = 4.
dt =  tmax / (nt-1)
dx =  xmax / (nx-1)
t0 = 0;		x0 = dx/2
z = tmax / 3 + dt/2.
v(1) = 1.01 * xmax/ sqrt( tmax*tmax - z*z)
v(2) = 1.4 * v(1)
call vpuorig( -1.-xmax, 0.)
call vpumove( -xmax, 9.5); 	call vpudraw( xmax, 9.5)
call vpumove(    0., 9.5); 	call vpudraw( 0., 9.5-tmax)
call vputext( xmax-.35, 9.5-.45, 12, 0, 'x')
call vputext( .25     ,  .2    , 12, 0, 't')
if( getch('nv','i',nv) == 0 ) nv=1
#from either:	integer nv
do iv=1,nv {
	itlast = 1 + z / dt
	do ix=1,nx {
		x = x0 + (ix-1)*dx
		t = sqrt( z*z + (x/v(iv))**2)
		it = 1 + t / dt
		t = t0+(it-1)*dt
		do i = min0(itlast+1,it), it {
			t = t0+(i-1)*dt
			if( t < tmax ) {
				call onebox(  x, 9.5-t, dx/2, dt/2 )
				call onebox( -x, 9.5-t, dx/2, dt/2 )
				}
			}
		itlast = it
		}
	}

call vpendplot(); call exit(0); end

subroutine onebox( x, y, dx, dy )
real x,y, dx,dy, vx(4),vy(4), edge
edge = .95
vx(1) = x-edge*dx;	vy(1) = y-edge*dy;
vx(2) = x+edge*dx;	vy(2) = y-edge*dy;
vx(3) = x+edge*dx;	vy(3) = y+edge*dy;
vx(4) = x-edge*dx;	vy(4) = y+edge*dy;
call vpumove( vx(4), vy(4))
call vpudraw( vx(1), vy(1))
call vpudraw( vx(2), vy(2))
call vpudraw( vx(3), vy(3))
call vpudraw( vx(4), vy(4))
return;	end
