include ${SEPINC}/SEP.top
RESULTSER = lineint

default : view

${RESDIR}/lineint.v : lineint.x makefile
	lineint.x nv=1 > lineint.V 
	Cp lineint.V junk.V out=${RESDIR}/lineint.v

clean: jclean

include ${SEPINC}/SEP.bottom
