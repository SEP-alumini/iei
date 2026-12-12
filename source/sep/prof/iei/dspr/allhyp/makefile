include ${SEPINC}/SEP.top
UF77LIBS = ${IEILIB}

args = gridsize=6.4,1.8 size=a xcenter=0 ycenter=0

#thplotfigs = freqhyp fdvrso huygens hypnoise sixth5
#rasterfigs = hyp15 hyp45 aniso45 cxfreq bigdz
#RESULTSNR = thplotfigs rasterfigs

#RESULTSNR = hyp15 hyp45 aniso45 bigdz

RESULTSER = fdvrso hypnoise sixth5 hyp15 hyp45 aniso45 bigdz

default: view

${RESDIR}/fdvrso.v: 4342.v2 4343.v2 
	vppen 4342.v2 4343.v2 gridnum=1,2 ${args} > ${RESDIR}/fdvrso.v

${RESDIR}/hypnoise.v: 4010.v2 4011.v2
	vppen 4010.v2 4011.v2 gridnum=1,2 ${args} > ${RESDIR}/hypnoise.v

${RESDIR}/sixth5.v: 4360.v2 4361.v2 4362.v2 4363.v2 4364.v2
	vppen 4360.v2 4361.v2 4362.v2 4363.v2 4364.v2 gridnum=1,5 ${args}> ${RESDIR}/sixth5.v

${RESDIR}/bigdz.v : 4710.vi 4711.vi
	vp_SideBySideAniso 4710.vi 4711.vi > ${RESDIR}/bigdz.v

${RESDIR}/aniso45.v : 4240.vi 4241.vi
	vp_SideBySideAniso 4240.vi 4241.vi > ${RESDIR}/aniso45.v

${RESDIR}/hyp45.v : 4150.vi 4151.vi
	vp_SideBySideAniso 4150.vi 4151.vi > ${RESDIR}/hyp45.v

${RESDIR}/hyp15.v : 4140.vi 4141.vi
	vp_SideBySideAniso 4140.vi 4141.vi > ${RESDIR}/hyp15.v

%.v2:	%.vr
	vppen $*.vr big=n size=a style=r erase=once > junk.v
	vppen junk.v align=cc xsize=6 > $*.v2

%.vi : %.A
	<$*.A Ta2vplot > junk.V out=$*.vi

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
	-/bin/rm -f *.v2 *.vr *.vi

include ${SEPINC}/SEP.bottom
