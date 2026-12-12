real gmax, smax, z, s, g, x0, y, rand, h
real z2, xinc, ginc
integer ig, ih, iz
integer outfd, output, getpar
character out(30)
call initpar()
outfd = output()
if ( getpar('out','s',out) == 0 )
	call vpfilep (outfd)
else
	call vpfile (out)
call hclose()
call vpstyle(1)
call vpcolor (1)
call vpuorig (-.5,-7.)
call vpuclip (0.,-2.,3.,2.)
call vpumove (0.,-2.);  call vpudraw (0.,2.)
call vpumove (0.,0.);   call vpudraw (4.,0.)

x0 = 1.                         # x coordinate of point reflector
z = .10                         # Depth of point reflector
gmax = 2.*x0                    # Gives dimensions of g-s plane
smax = 2.*x0                    #
z2 = z**2
ginc = gmax / 100.              # Increment for ig loop
call vpcolor (2)
#
y=x0;   z2=0.
do iz = 1,40 {                  # Draw 30 scatterers
	do ih = 1,100 {
		h =  (ih-50) * ginc
		s =  y - h
		g =  y + h

		tv = sqrt(z2 + (s - x0)**2) + sqrt(z2 + (g - x0)**2) # DSR eq.

		if(ih==1) call vpumove(g,s)
		call vpudraw(g,s)
		}
	call rnd(rand)
	do ig=1,1+10*rand; call rnd(rand); y =x0+4*(rand-.5)**2
	y=x0 # temporary kludge
	do ig=1,1+10*rand; call rnd(rand); z2 = (2*rand)**2
	}
call vpendplot()
return;   end
