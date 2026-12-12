include ${SEPINC}/SEP.top
UF77LIBS = ${IEILIB}

args = gridsize=6.4,1.8 size=a xcenter=0 ycenter=0

#thplotfigs = freqhyp fdvrso huygens hypnoise sixth5
#rasterfigs = hyp15 hyp45 aniso45 cxfreq bigdz
#RESULTSNR = thplotfigs rasterfigs

RESULTSER = cxfreq

default: view

${RESDIR}/cxfreq.v : 4620.vi 4621.vi
	vp_SideBySideAniso 4620.vi 4621.vi > ${RESDIR}/cxfreq.v

%.vi : %.A
	<$*.A Ta2vplot > junk.V out=$*.vi

%.H: Allhyp.x hype.p % 
	<$* Allhyp.x par=hype.p > fk.H
	<fk.H Ft3d sign1=-1 sign2=-1  > $*.H
	echo label1=sec  label2=kilometers >> $*.H

%.A:	%.H
	<$*.H Real > real.H
	<real.H Byte gpow=.5 pclip=100  > $*.A

clean: jclean
	-/bin/rm -f *.v2 *.vi

include ${SEPINC}/SEP.bottom
