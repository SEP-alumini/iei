# Synthetic generator for 15-degree Diffraction Movie

real p(30,96)
integer ix,nx,iz,nz,it,outfd,output

outfd = output()
nz = 96;	call putch('n2','i',nz)
nx = 30;	call putch('n1','i',nx)
#plotting parameters:
call putch('xras','i',16);	call putch('tras','i',8);
call putch('gpow','i',1);	call putch('qclip','i',100);
call hclose()

do iz=1,nz				 	# Set up initial model
	do ix=1,nx				# of 3 bandlimited
		p(ix,iz) = 0.			# 'point' scatterers
do iz=nz/5,nz-15,nz/4
	do it=1,15
		do ix=1,4
			p(ix,it+iz) = (5.-ix)*(8-it)*exp(-.1*(it-8)**2)

call rite(outfd,p,nx*nz*4)

stop;	end
