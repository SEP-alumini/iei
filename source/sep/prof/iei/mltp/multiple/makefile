include ${SEPINC}/SEP.top
RESULTSER = multiple

default: view

DATA = ../../Data

${RESDIR}/multiple.v: ${DATA}/hard.H
	<${DATA}/hard.H Window n1=750 f2=47 n2=1 | Tpow tpow=1> trace.H
	<${DATA}/hard.H Window n1=750            | Tpow tpow=1> profile.H
	<trace.H Graph yreverse=y transp=y xinch=6.5 yinch=7.5 wantaxis2=0 >junk.H out=trace.v
	<profile.H Byte | Ta2vplot xinch=10.5 yinch=7.5   > junk1.H out=profile.v
	vp_SideBySideAniso profile.v trace.v > ${RESDIR}/multiple.v

clean: jclean

include ${SEPINC}/SEP.bottom
