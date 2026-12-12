include ${SEPINC}/SEP.top
UF77LIBS = ${IEILIB}
UTUBEFLAGS = -geometry 220x350

RESULTSER = Mfocus15 Mdipplane Mexpandsphere Mzeroslope Mfortyfive Mlateralvel Mcompart Mabsorbside trick

plot = Byte | Ta2vplot crowd=1 crowd1=.75 fastplot=20 >/dev/null

default : view

${RESDIR}/%.v ${RESDIR}/%.v3: %.x
	 $*.x hello > $*.H
	<$*.H Window n3=1 >junk.H; < junk.H ${plot} out=${RESDIR}/$*.v
	<$*.H                               ${plot} out=${RESDIR}/$*.v3

M%.x : Wavemovie.o %.o
	${F77_LN}

${RESDIR}/trick.v:         junk.6a.v junk.6b.v
	vp_SideBySideAniso junk.6a.v junk.6b.v > ${RESDIR}/trick.v

junk.%.v :	%.x
	$*.x - > junk.V
	<junk.V Taplot| Ta2vplot transp=y yreverse=y fastplot=20 out=junk.$*.v > junk2.V

clean	: jclean

include ${SEPINC}/SEP.bottom

