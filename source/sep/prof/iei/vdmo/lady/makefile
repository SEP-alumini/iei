include ${SEPINC}/SEP.top
UF77LIBS = ${VPLOTLIB}
RESULTSER = lady

default : view

${RESDIR}/lady.v : hyp.x
	hyp.x - > hyp.V
	Cp hyp.V junk.V out=${RESDIR}/lady.v

clean: jclean

include ${SEPINC}/SEP.bottom

