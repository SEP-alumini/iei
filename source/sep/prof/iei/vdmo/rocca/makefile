include ${SEPINC}/SEP.top
RESULTSER = rocca

default: view

data = ../../Data

${RESDIR}/rocca.v : ${data}/r1.H
	< ${data}/r1.H Byte pclip=100 allpos=y | Ta2vplot title=" " label1=t label2=x >junk.H out=${RESDIR}/rocca.v

clean: jclean
include ${SEPINC}/SEP.bottom
