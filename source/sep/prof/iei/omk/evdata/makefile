include ${SEPINC}/SEP.top
RESULTSER = evdata

default: view

#tiplot = Wiggle transp=y yreverse=1 title=" "
tiplot = Taplot|Ta2vplot title=" "

${RESDIR}/evdata.v:  ../../Data/Hm2.H
	< ../../Data/Hm2.H ${tiplot} > evdata.V out=${RESDIR}/evdata.v

clean: jclean

include ${SEPINC}/SEP.bottom
