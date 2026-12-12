include ${SEPINC}/SEP.top
UF77LIBS = ${IEILIB}
RESULTSER = gas

default: view

plot = Byte pclip=99 gainpanel=every | Ta2vplot fastplot=20 title=" " transp=0 > junk.H

${RESDIR}/gas.v3 ${RESDIR}/gas.v : char2bin.x jfc.x banner.x makefile
	banner.x -w40 ' G A S'  > junk.char
	<junk.char char2bin.x > junk99
	<in.h Dd esize=4 | Reverse which=1 > see.H
#	< see.H Transp plane=12 > tra.H
#	< see.H Contour | Tube
#	< tra.H Contour | Tube
#	< tra.H jfc.x vel=2.0 > gas.H
	< see.H jfc.x vel=2.0 > gas.H
	< gas.H ${plot}				 out=${RESDIR}/gas.v3
	< gas.H Window n3=1 f3=24 | ${plot} out=last.v
	< gas.H Window n3=1 f3=12 | ${plot} out=midd.v
	< gas.H Window n3=1 f3=6  | ${plot} out=frst.v
	vp_OverUnderAniso last.v midd.v frst.v	  >   ${RESDIR}/gas.v

clean: jclean

include ${SEPINC}/SEP.bottom

