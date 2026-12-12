include ${SEPINC}/SEP.top
#RESULTSER = francis try
RESULTSER = try
default: view

${RESDIR}/francis.v : francis.x
	francis.x > junk.V
	Cp junk.V /dev/null out=${RESDIR}/francis.v

${RESDIR}/try.v : try.x
	try.x > junk.V
	Cp junk.V /dev/null out=${RESDIR}/try.v

clean: jclean

include ${SEPINC}/SEP.bottom
