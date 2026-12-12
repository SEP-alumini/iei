include ${SEPINC}/SEP.top
UF77LIBS = ${IEILIB}
RESULTSER = stolt stolt4
raster = Byte gpow=0.25 pclip=100 | Ta2vplot title=" " label1="z (km)" label2="x (km)" wheretitle=t xinch=10 yinch=10 color=I 

default : view

${RESDIR}/stolt.v : left.v rite.v
	vp_SideBySideIso left.v rite.v > ${RESDIR}/stolt.v

left.v : Stoltt.x 
	Spike n1=256 n2=64 n3=1 k1=63 k2=16 k3=0 mag=1. o1=0. d1=0.002 o2=0. d2=0.01 > junk1.H
	< junk1.H Stoltt.x conj=0 > junk2.H
	< junk2.H ${raster} out=left.v > left.V
	Rm junk1.H junk2.H

rite.v : Stoltt.x 
	Spike n1=256 n2=64 n3=1 k1=31,63,127 k2=8,16,32 k3=0,0,0 nsp=3 mag=4.,4.,4. o1=0. d1=0.002 o2=0. d2=0.01 > junk1.H
	< junk1.H Stoltt.x vel=2. conj=0 > junk2.H
	< junk2.H ${raster} out=rite.v > rite.V
	Rm junk1.H junk2.H

${RESDIR}/stolt4.v : Stoltt.x 
	Spike n1=256 n2=64 n3=1 k1=63 k2=16 k3=0 mag=1. o1=0. d1=0.002 o2=0. d2=0.01 > junk0.h
	< junk0.h Stoltt.x conj=0 > junk1.h
	Merge axis=1 space=n junk1.h junk1.h > junk2.h
	Merge axis=2 space=n junk2.h junk2.h > junk3.h
	< junk3.h ${raster} out=${RESDIR}/stolt4.v > junk.V
	Rm junk0.h junk1.h junk2.h junk3.h
	
clean: jclean

include ${SEPINC}/SEP.bottom
