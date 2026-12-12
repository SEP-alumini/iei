include ${SEPINC}/SEP.top
DATA = ../../Data
RESULTSER = sword

default: view

${RESDIR}/sword.v : ${DATA}/m2.H ${DATA}/m2.chuck.H
	<${DATA}/m2.H       Byte | Ta2vplot  > junk.H  out=left.v
	<${DATA}/m2.chuck.H Byte | Ta2vplot  > junk1.H out=rite.v
	vp_SideBySideAniso left.v rite.v > ${RESDIR}/sword.v
clean: jclean

include ${SEPINC}/SEP.bottom
