include ${SEPINC}/SEP.top
RESULTSER =

# warning:  the book includes the file heatex.r   Do not remove or change it.

printout: heatex.2tex heatim.2tex

heatex.2tex heatim.2tex: heatex heatim 
	heatex - > heatex.2tex
	heatim - > heatim.2tex
	cat heatex.2tex
	cat heatim.2tex

clean: jclean
	@-/bin/rm -f heatex heatim

include ${SEPINC}/SEP.bottom
