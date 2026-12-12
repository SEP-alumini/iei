include ${SEPINC}/SEP.top
UF77LIBS = ${IEILIB}

args = gridsize=6.4,1.8 size=a xcenter=0 ycenter=0

RESULTSER =  freqhyp

default: view

# came from another directory.
#${RESDIR}/huygens.v: 1380.v2 1381.v2
#	vppen 1380.v2 1381.v2 gridnum=1,2 ${args} > ${RESDIR}/huygens.v

${RESDIR}/freqhyp.v : 2010.v2 2011.v2
	vppen 2010.v2 2011.v2 gridnum=1,2  ${args} > ${RESDIR}/freqhyp.v


%.v2:	%.vr
	vppen $*.vr big=n size=a style=r erase=once > junk.v
	vppen junk.v align=cc xsize=6 > $*.v2

%.H: Allhyp.x hype.p % 
	<$* Allhyp.x par=hype.p > fk.H
	<fk.H Ft3d sign1=-1 sign2=-1  > $*.H
	echo label1=sec  label2=kilometers >> $*.H

%.A:	%.H
	<$*.H Real > real.H
	<real.H Byte gpow=.5 pclip=100  > $*.A

%.V %.vr:  %.H thplot.p
	<$*.H Real | Reverse which=1 > rev.H
	< rev.H Thplot par=thplot.p fastplot=20 axis=n > $*.V
	Cp $*.V junk.V out=$*.vr

clean: jclean
	-/bin/rm -f *.v2 *.vr

include ${SEPINC}/SEP.bottom
