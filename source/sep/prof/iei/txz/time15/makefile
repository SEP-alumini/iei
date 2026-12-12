include ${SEPINC}/SEP.top
UF77LIBS = ${IEILIB}
RESULTSER = diffr

default : view

${RESDIR}/diffr.v time15.M: time15.x
	time15.x - > junk.H
	<junk.H Transp > transp.H
	<transp.H Byte > time15.M
	<transp.H Window n3=1 f3=47 > diffr.H
	<diffr.H Byte | Ta2vplot title=" "> junk1.H out=${RESDIR}/diffr.v

clean: jclean
	@-/bin/rm -f *.M

include ${SEPINC}/SEP.bottom
