include ${SEPINC}/SEP.top
UF77LIBS = ${IEILIB}
plot = Byte | Ta2vplot fastplot=20 > junk.H 
frames = junk1.v junk2.v junk3.v junk4.v junk5.v junk6.v

RESULTSER = heal

default: view

heal.action: ${RESDIR}/heal.A
	<${RESDIR}/heal.A X11movie color=clipped

heal.H ${RESDIR}/heal.A : Syn.x Heal.x heal.p
	 Syn.x par=heal.p >syn.H
	 <syn.H Heal.x par=heal.p > heal.H
	 < heal.H Window j3=4 > junk.H
	 < junk.H Byte gainpanel=all > junk1.H
	 Cp junk1.H  ${RESDIR}/heal.A  out=stdout

${RESDIR}/heal.v ${RESDIR}/heal.v3 : heal.H 
	<heal.H Window n3=1 f3=000  | ${plot} out=junk1.v
	<heal.H Window n3=1 f3=020  | ${plot} out=junk2.v
	<heal.H Window n3=1 f3=040  | ${plot} out=junk3.v
	<heal.H Window n3=1 f3=060  | ${plot} out=junk4.v
	<heal.H Window n3=1 f3=080  | ${plot} out=junk5.v
	<heal.H Window n3=1 f3=100  | ${plot} out=junk6.v
	vp_OverUnderAniso ${frames} > ${RESDIR}/heal.v
	vp_Movie          ${frames} > ${RESDIR}/heal.v3

clean: jclean

include ${SEPINC}/SEP.bottom
