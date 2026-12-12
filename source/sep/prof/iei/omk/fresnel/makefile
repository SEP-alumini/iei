include ${SEPINC}/SEP.top
RESULTSER = fresnel

default: view

${RESDIR}/fresnel.v : fresnel.x
	fresnel.x
	vppen fresnel.v rotate=90 > junk1.v
	vppen junk1.v align=lb > junk.v
	mv junk.v ${RESDIR}/fresnel.v

clean: jclean

include ${SEPINC}/SEP.bottom
