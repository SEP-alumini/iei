include ${SEPINC}/SEP.top
RESULTSER = schultz sslayer sstt

default: view

${RESDIR}/%.v: %.x
	$*.x
	vppen $*.v rotate=90 | vppen align=lb > junk.v  
# Don't try to eliminate junk.v, it seems vppen is amazing.
	mv junk.v  ${RESDIR}/$*.v

clean: jclean

include ${SEPINC}/SEP.bottom
