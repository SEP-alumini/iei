include ${SEPINC}/SEP.top
raster2vplot = Byte qclip=100 pclip=100 | Ta2vplot fastplot=20
wiggle =  Wiggle yreverse=1 transp=y pclip=100 fastplot=20
RESULTSER = dip storm2

default: view

${RESDIR}/storm2.v : a.H  b.H
	<a.H ${raster2vplot} crowd=.9 > junk.H out=a.v
	<b.H ${raster2vplot} crowd=.9 > junk.H out=b.v
	vp_OverUnderAniso a.v b.v > ${RESDIR}/storm2.v

${RESDIR}/dip.v :	7ab.v 7c.v 7d.v 
	vp_SideBySideAniso 7c.v 7d.v > junk.v
	vp_OverUnderAniso 7ab.v junk.v > ${RESDIR}/dip.v

7ab.v : 7ab.x 
	7ab.x top=3.2 c1=.9 c2=6.8
	<7ab.v vppen xscale=.57 yscale=1.2> junk
	cp junk 7ab.v

%.v :	%.H 
	< $*.H ${raster2vplot} > junk.H out=$*.v

a.H b.H : 3.x syn.p
	-/bin/rm -f a.H b.H
	3.x par=syn.p a.H=a.H b.H=b.H > 3.H

7c.H: 7c.x
	-/bin/rm -f plot7c
	7c.x - > 7c.H

7d.H: 7d.x
	-/bin/rm -f plot7d
	7d.x - > 7d.H

clean: jclean

include ${SEPINC}/SEP.bottom
