# plot of travel times up thru a dipping bed.
integer outfd, output
real vs,vf,yb0,t1(200),sqrt,t,tm,yb,zb,sc,slope,bot,zhit,yhit,dz
integer iy,ny,iy0,iz0,iz,ih,is,ig
ny=100; sc=4./ny; slope=.45; bot=4.; dz=.5
iy0=.33*ny;     iz0=.48*ny      # coords of point scatterer
vs=1.0  ;       vf=2.0          # velocities
yb0=1.1*ny                      # outcrop location
call initpar()

outfd = output()
call vpfilep (outfd)
call hclose()

call vpstyle(1)
call vpfat (3)
call vpuorig (-.5,-.5)
call vpuclip (0.,0.,bot,4.)
call vpumove (0.,0.);  call vpudraw (0.,4.) #horiz
call vpumove (bot,0.);  call vpudraw (bot,4.) #horiz
call vpumove (0.,0.);   call vpudraw (bot,0.) #vert
call vpumove (0.,4.);   call vpudraw (bot,4.) #vert
call vppenup ()
do iz=0,ny {            # iz is the depth of a point on the dipping bed
	yb = yb0 -iz/slope              # surface location of the point
	call vpupendn (iz*sc , yb*sc)
	}
do iy=1,ny,10 {         # draw some rays
	call vppenup ()
	call vpupendn (iz0*sc, iy0*sc)    # go to point source
	if( iy < yb0 ) {        # go to bed
		tm=1.e20        # very long time
		#for( zb=0.; zb<iz0; zb=zb+dz) {  #zb is on bed
		zb=0.
		while( zb<iz0 ) {  #zb is on bed
			yb = yb0 -zb/slope      # surface location of the point
			t=sqrt ( (iy-yb) * (iy-yb) + zb*zb    +0.0     )/vs +
			  sqrt ( (yb-iy0)*(yb-iy0) + (zb-iz0)*(zb-iz0) )/vf
			if(t<tm) {
				tm=t; zhit=zb; yhit=yb
				}
			zb=zb+dz
			}
		call vpupendn (zhit*sc, yhit*sc)  # draw to bed
		}
	call vpupendn (0.*sc, iy*sc)      # draw to surface
	}

call vpuorig (-.5,-5.5)
call vpuclip (0.,0.,bot,4.)
call vpumove (0.,0.);  call vpudraw (0.,4.) #horiz
call vpumove (bot,0.);  call vpudraw (bot,4.) #horiz
call vpumove (0.,0.);   call vpudraw (bot,0.) #vert
call vpumove (0.,4.);   call vpudraw (bot,4.) #vert
call vpfat (0)
call vppenup ()
do iy=1,200 {                           #draw travel time curves
	if( iy>=yb0) {
		t1(iy) = sqrt (0.0 + iz0*iz0 + (iy-iy0)**2 )/vf  #path on fast side
		}
	else {
		tm=1.e20        # very long time
		#for( zb=0.; zb<iz0; zb=zb+dz) {  #zb is on bed
		zb=0.
		while( zb<iz0 ) {  #zb is on bed
			yb = yb0 -zb/slope      # surface location of the point
			t=sqrt ( (iy-yb) * (iy-yb) + zb*zb    +0.0     )/vs +
			  sqrt ( (yb-iy0)*(yb-iy0) + (zb-iz0)*(zb-iz0) )/vf
			if(t<tm) {
				tm=t; zhit=zb; yhit=yb
				t1(iy) = tm
				}
			zb=zb+dz
			}
		}
	call vpupendn (t1(iy)*sc , iy*sc)
	}
do ih=0,24,24 {
	call vppenup ()
	do iy=1+ih,ny-ih {
		is=iy-ih
		ig=iy+ih
		tm = t1(is) + t1(ig)
		call vpupendn (tm*sc , iy*sc)
		}
	}

call vpendplot ()
stop
end
