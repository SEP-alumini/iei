include ${SEPINC}/SEP.top
UF77LIBS = ${IEILIB}
UTUBEFLAGS = -geometry 300x400
RESULTSER = synmarine

title = title="synthetic marine data"

default : view

${RESDIR}/synmarine.v3 ${RESDIR}/synmarine.v : synmarine.x synmarine.p
	  synmarine.x  - > junk3.H
	< junk3.H Smooth par=synmarine.p > junk.H
	< junk.H  Byte - > junk1.A
	< junk1.A Window n3=1 | Ta2vplot ${title}> junk1.H  out=${RESDIR}/synmarine.v
	< junk1.A               Ta2vplot ${title}> junk2.H  out=${RESDIR}/synmarine.v3

clean: jclean

include ${SEPINC}/SEP.bottom
