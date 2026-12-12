include ${SEPINC}/SEP.top
RESULTSER = intvel2

default  : view

${RESDIR}/intvel2.v: intvel2.x
	intvel2.x
	vppen intvel2.v rotate=90 | vppen align=lb > ${RESDIR}/intvel2.v

clean: jclean

include ${SEPINC}/SEP.bottom
