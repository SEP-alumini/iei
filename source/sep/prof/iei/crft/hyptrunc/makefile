include ${SEPINC}/SEP.top
RESULTSER = hyptrunc

default: view

${RESDIR}/hyptrunc.v: hyptrunc.x
	hyptrunc.x 
	vppen hyptronic.v rotate=90 | vppen align=lb > junk.hyp
	mv junk.hyp ${RESDIR}/hyptrunc.v

clean: jclean

include ${SEPINC}/SEP.bottom
