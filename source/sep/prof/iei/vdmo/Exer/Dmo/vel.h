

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


Window:   lin@hanauma   Sun Jun  2 21:36:22 1991
#	input history file /sep/prof/iei/vdmo/Exer/Dmo/synth.h
		input() :    in ="/scr/lin/_synth.h@"
		output() : sets next in="/scr/lin/_cmp.h@"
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



Velan:   lin@hanauma   Sun Jun  2 21:36:24 1991
#	input history file /sep/prof/iei/vdmo/Exer/Dmo/cmp.h
		input() :    in ="/scr/lin/_cmp.h@"
		output() : sets next in="/scr/lin/_vel.h@"
		ntin=256
		dtin=0.004
		t0in=0
		nfin=32
		dfin=0.08
		f0in=0
		nv= n2=50
		dv= d2=0.1
		v0= o2=2
		dg= d3=1
		g0= o3=0
		ng= n3=1
		n1=64
		d1=0.016
		o1=0
		tsmoo=0.032
		smute=2

