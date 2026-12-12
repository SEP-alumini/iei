Stretch rule=nmo vel=4. conj=1
Stretch rule=nmo vel=4


Spike:   lin@hanauma   Sun Jun  2 20:05:43 1991
		output() : sets next in="stdout"
		title="Impulsive_plane_wave"
		n1=256
		n2=1
		n3=1
		nsp=1
		esize=4
		k1=0
		k2=0
		k3=0
		mag=1
		o1=0
		o2=0
		o3=0
		d1=0.004
		d2=0.1
		d3=0.1
		label1="sec"
		label2="km"
		label3="km"
 

Synth:   lin@hanauma   Sun Jun  2 20:05:43 1991
		input() :    in ="stdin"
		output() : sets next in="/scr/lin/_synth.h@"
		n1=256
		n2=32
		n3=64
		d1=0.004
		d2=0.04
		d3=0.02
		o1=0
		o2=0
		o3=0
		dip=40
		lwavelet=10
		v=4
		t01=0.512

d2=.08


Stretch:   lin@hanauma   Sun Jun  2 20:17:56 1991
#	input history file /sep/prof/iei/vdmo/Exer/Dmo/synth.h
		From par: conj = conj=0
		From par: inv = inv=0
		n2q = n2=32
		input() :    in ="/scr/lin/_synth.h@"
		output() : sets next in="/scr/lin/_nmo.h@"
		From either: n3 = n3=64
		From par: conj = conj=0
		From par: inv = inv=0
		stretch rule="nmo"
		Operation is="itself"



Transp:   lin@hanauma   Sun Jun  2 20:21:08 1991
#	input history file /sep/prof/iei/vdmo/Exer/Dmo/nmo.h
		input() :    in ="/scr/lin/_nmo.h@"
		output() : sets next in="stdout"
#	Creating work file /scr/lin/_Transp024982
# Transp: input n1=256  n2=32  n3=64 esize=4
#		o2=0.000000 o3=0.000000
#		d2=0.080000 d3=0.020000
#		label2="km" label3="km"
Transp: output n1=256  n2=64  n3=32 esize=4
		o2=0.000000 o3=0.000000
		d2=0.020000 d3=0.080000
		label2="km" label3="km"
 

Pad:   lin@hanauma   Sun Jun  2 20:21:09 1991
		input() :    in ="stdin"
		output() : sets next in="stdout"
		n1=256
		n2=128
		n3=32
		esize=4
 

Hdmo:   lin@hanauma   Sun Jun  2 20:21:09 1991
		From either: nt = n1=256
		From either: ny = n2=128
		From either: nh = n3=32
		From either: dt = d1=0.004
		From either: dy = d2=0.02
		From either: dh = d3=0.08
		From either: t0 = o1=0
		From either: y0 = o2=0
		From either: h0 = o3=0
		From par: inv = inv=0
		From par: conj = conj=0
		dt = d1=0.004
		dy = d2=0.02
		dh = d3=0.08
		t0 = o1=0
		y0 = o2=0
		h0 = o3=0
		input() :    in ="stdin"
		output() : sets next in="/scr/lin/_temp2.h@"



Window:   lin@hanauma   Sun Jun  2 21:15:30 1991
#	input history file /sep/prof/iei/vdmo/Exer/Dmo/temp2.h
		input() :    in ="/scr/lin/_temp2.h@"
		output() : sets next in="stdout"
		compatible=0
		In:	float	Fortran (256,128,32,1)	C [1][32][128][256]
		Out:	float	Fortran (256,64,32,1)	C [1][32][64][256]
	 From History:
		 n4=1 n3=32 n2=128 n1=256 esize=4
	 From Par:
		 n1=256  #f1=0  #j1=1  #min1=0  #max1=1.02
		 n2=64  #f2=0  #j2=1  #min2=0  #max2=1.26
		 n3=32  #f3=0  #j3=1  #min3=0  #max3=2.48
		 n4=1  #f4=0  #j4=1  #min4=0  #max4=0
	 Make header useful for further processing:
		 n1=256 	 n2=64 	 n3=32 	 n4=1
		 o1=0 	 o2=0 	 o3=0 	 o4=0
		 d1=0.004 	 d2=0.02 	 d3=0.08 	 d4=1
		 label1="sec" 	 label2="km" 	 label3="km" 	 label4=""
 

Transp:   lin@hanauma   Sun Jun  2 21:15:30 1991
		input() :    in ="stdin"
		output() : sets next in="/scr/lin/_dmo.h@"
#	Creating work file /scr/lin/_Transp026079
# Transp: input n1=256  n2=64  n3=32 esize=4
#		o2=0.000000 o3=0.000000
#		d2=0.020000 d3=0.080000
#		label2="km" label3="km"
Transp: output n1=256  n2=32  n3=64 esize=4
		o2=0.000000 o3=0.000000
		d2=0.080000 d3=0.020000
		label2="km" label3="km"



Window:   lin@hanauma   Mon Jun  3 09:46:08 1991
#	input history file /sep/prof/iei/vdmo/Exer/Dmo/dmo.h
		input() :    in ="/scr/lin/_dmo.h@"
		output() : sets next in="/scr/lin/_temp.h@"
		compatible=0
		In:	float	Fortran (256,32,64,1)	C [1][64][32][256]
		Out:	float	Fortran (256,32,1,1)	C [1][1][32][256]
	 From History:
		 n4=1 n3=64 n2=32 n1=256 esize=4
	 From Par:
		 n1=256  #f1=0  #j1=1  #min1=0  #max1=1.02
		 n2=32  #f2=0  #j2=1  #min2=0  #max2=2.48
		 n3=1  #f3=10  #j3=1  #min3=0.2  #max3=0.2
		 n4=1  #f4=0  #j4=1  #min4=0  #max4=0
	 Make header useful for further processing:
		 n1=256 	 n2=32 	 n3=1 	 n4=1
		 o1=0 	 o2=0 	 o3=0.2 	 o4=0
		 d1=0.004 	 d2=0.08 	 d3=0.02 	 d4=1
		 label1="sec" 	 label2="km" 	 label3="km" 	 label4=""



Stretch:   lin@hanauma   Mon Jun  3 09:46:10 1991
#	input history file /sep/prof/iei/vdmo/Exer/Dmo/temp.h
		From par: conj = conj=1
		From par: inv = inv=0
		n2p = n2=32
		input() :    in ="/scr/lin/_temp.h@"
		output() : sets next in="/scr/lin/_dmocmp.h@"
		From either: n3 = n3=1
		From par: conj = conj=1
		From par: inv = inv=0
		stretch rule="nmo"
		Operation is="conjugate transpose"



Bandpass:   lin@hanauma   Mon Jun  3 09:49:02 1991
#	input history file /sep/prof/iei/vdmo/Exer/Dmo/dmocmp.h
		From either: n1 = n1=256
		From either: n2 = n2=32
		From either: n3 = n3=1
		From either: esize = esize=4
		From either: d1 = d1=0.004
		From par: flo = flo=2
		From par: fhi = fhi=125
		From par: nplo = nplo=6
		From par: nphi = nphi=6
		From par: phase = phase=0
		flo=0.008
		fhi=0.5
		nplo=6
		nphi=6
		phase=0
		output() : sets next in="/scr/lin/_temp.h@"

