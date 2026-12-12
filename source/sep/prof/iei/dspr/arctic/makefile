include ${SEPINC}/SEP.top
DATA = ../../Data
RESULTSER = arctic

default: view

${RESDIR}/arctic.v:	${DATA}/wz.24.H
	< ${DATA}/wz.24.H Window n1=1250 > win1.H
	<win1.H Byte tpow=2 gpow=1.0 | Ta2vplot >junk.H out=left.v
	<win1.H Byte tpow=2 gpow=0.4 | Ta2vplot >junk.H out=rite.v
	vp_SideBySideAniso left.v rite.v > ${RESDIR}/arctic.v

clean: jclean

include ${SEPINC}/SEP.bottom
