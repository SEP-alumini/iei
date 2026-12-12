include ${SEPINC}/SEP.top
RESULTSER = cmpnmo
DATA = ../../Data

default: view

${RESDIR}/cmpnmo.v : ${DATA}/hale.H
	<${DATA}/hale.H    Window n1=500 n3=1 > wind.H
	<${DATA}/halevel.H Window n1=500      > v.H
#	<wind.H Nmo Xsmute=1000 v=v.H > nmo.H
	<wind.H NMO rule=nmo velfile=v.H > nmo.H
	<wind.H Byte | Ta2vplot >junk.H out=raw.v
	<nmo.H  Byte | Ta2vplot >junk.H out=nmo.v  title=NMOed
	vp_SideBySideAniso raw.v nmo.v > ${RESDIR}/cmpnmo.v

clean: jclean
include ${SEPINC}/SEP.bottom
