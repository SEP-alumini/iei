include ${SEPINC}/SEP.top

FULLSRCDIR := $(shell pwd)
WORKDIR     = ./Scr/${MTYPE}

default: 
	@echo "machine type is ${MTYPE}"
	@echo "source   dir is ${FULLSRCDIR}"
	@echo "work     dir is ${WORKDIR}"
	@echo 
	-cp Makefile.dir ${WORKDIR}/Makefile
	cd ${WORKDIR}; ${MAKE} SRCDIR=${FULLSRCDIR}
	-${RM} ${WORKDIR}/Makefile

clean:
	@-${TOUCH} ${WORKDIR}/${MTYPE}/junk.o         
	@-${RM}    ./Src/*/*.o 

include ${SEPINC}/SEP.bottom