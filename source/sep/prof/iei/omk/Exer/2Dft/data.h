title="Bit of Alaska Data in Lecture on 2D-FFT"
nt=128
nx=64
in=/q2/cos/Dalaska
n1=128  n2=64
d1=.004 o1=0.5
d2=.05  o2=0.
label1=sec
label2=km
left=North
right=South
title="ALASKA DATA"


Swab:   joe@mazama   Sun Feb 16 00:32:42 1986
#	input history file /r3/q2/cos/Halaska
		input() :    in ="/q2/cos/Dalaska"
		output() : sets next in="/q2/cos/Dalaska_008152_Rcp"
		#ibs=8192
		#obs=8192

#
Rcp: joe Sun Feb 16 00:32:47 PST 1986
Copying from mazama:/r3/q2/cos/Halaska
to hanauma:/q2/cos/Halaska
in="/q2/cos/Dalaska"
#

vi: jon 1990
	esize=4

# david 4/17/91
  d1=.008 o1=3.0   ## "Realistic" parameters!
#


Smooth:   reinaldo@oas   Wed Apr 29 11:47:23 1992
		From par: rect1 = rect1=2
		From par: rect2 = rect2=1
		From par: tridiag = tridiag=0
		From par: scaleup = scaleup=1
		From par: diff1 = diff1=0
		From par: diff2 = diff2=0
		From par: absval = absval=0
	data smoothed with triangle()
		data smoothed with: rect1=2
		data smoothed with: rect2=1
		output() : sets next in="/scr/reinaldo/_data.h@"
		data_format="xdr_float"

poly=y pclip=85
