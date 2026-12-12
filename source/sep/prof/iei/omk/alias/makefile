include ${SEPINC}/SEP.top
#cube2vplot = Wiggle transp=y yreverse=1 title=" " fastplot=17
cube2vplot = Taplot pclip=100 | Ta2vplot title=" " xll=1 yll=1 xur=10 yur=10
RESULTSER = alias

default : view

${RESDIR}/alias.v : low.v high.v
	vp_SideBySideAniso low.v high.v > ${RESDIR}/alias.v
#	vppen low.v high.v gridnum=2,1 gridsize=4.125,3.75 xcenter=3.0 ycenter=3.0 scale=3 > ${RESDIR}/alias.v

low.v: Alias.x
	Alias.x cycles=13 > junk.H
	<junk.H ${cube2vplot} > junk1.H out=low.v

high.v: Alias.x
	Alias.x cycles=30 > junk.H
	<junk.H ${cube2vplot} > junk1.H out=high.v

clean: jclean

include ${SEPINC}/SEP.bottom
