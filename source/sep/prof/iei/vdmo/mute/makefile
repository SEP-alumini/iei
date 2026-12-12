include ${SEPINC}/SEP.top
RESULTSER = mute

default: view

DATA = ../../Data

${RESDIR}/mute.v : Mute.x ${DATA}/wz.25.H
	<${DATA}/wz.25.H Window par=Pwind > wind.H
	<wind.H Mute.x par=Pmute   > mute.H
	<wind.H Byte par=Ptrplot |Ta2vplot>junk.H out=left.v
	<mute.H Byte par=Ptrplot |Ta2vplot>junk.H out=rite.v
	vp_SideBySideAniso left.v rite.v > ${RESDIR}/mute.v

clean: jclean

include ${SEPINC}/SEP.bottom
