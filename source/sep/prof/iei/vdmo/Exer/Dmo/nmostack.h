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



Stack:   lin@hanauma   Sun Jun  2 21:30:11 1991
#	input history file /sep/prof/iei/vdmo/Exer/Dmo/nmo.h
		input() :    in ="/scr/lin/_nmo.h@"
		output() : sets next in="/scr/lin/_nmostack.h@"
		n1=256
		n2=64
		d2=0.02
		o2=0
		label2="km"
		n3=1
		d3=1
		o3=0
		label3=" "
		#norm="yes"

