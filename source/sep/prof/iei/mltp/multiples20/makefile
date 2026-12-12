include ${SEPINC}/SEP.top
RESULTSER = multiples20
DATA = ../../Data

default: view

${RESDIR}/multiples20.v : ${DATA}/wz.33.H
	<${DATA}/wz.33.H Window n1=760 > junk.H
	<junk.H Byte tpow=2 | Ta2vplot > junk1.H out=${RESDIR}/multiples20.v

clean: jclean

include ${SEPINC}/SEP.bottom

