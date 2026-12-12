include ${SEPINC}/SEP.top

#tiplot = Wiggle transp=y yreverse=1
tiplot = Byte pclip=100 | Ta2vplot
# annotation missing on this version of hyp2
#RESULTSER = width hyp2	# THIS BREAKS A SCANNED FILE WHICH HAS ANNOTATION
RESULTSER = width

default : view

${RESDIR}/width.v :	width.x
	 width.x n1=160 n2=64 v1=.24 >junk.H
	 <junk.H ${tiplot} pclip=100 title=" " fastplot=20>width.V out=${RESDIR}/width.v

${RESDIR}/hyp2.v :	hyp2
	 hyp2 n1=160 n2=64 v1=.22 v2=.45 >junk.H
	< junk.H ${tiplot} pclip=100 title=" " fastplot=20 >hyp2.V out=${RESDIR}/hyp2.v

clean : jclean

include ${SEPINC}/SEP.bottom
