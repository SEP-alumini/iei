#
# This assignment is on Velocity Analysis and Dip-Moveout (DMO)
# There are no programs to modify; you only need to run standard programs
# with the correct parameters.
#
#	A) Velocity analysis
#
#	Hsyndmo is a pre-stack data-set with a flat and
#	a dipping reflector. The velocity of the medium is constant.
#	
#	Look at the movie of the data by
#		Taplot <Hsyndmo >Htemp
#		Movie <Htemp
#	Pleae remember to delete the movie file after you looked at it, by
#		Rm Htemp
#
#	1A) Plot the zero-offset section by the command
#		Window <Hsyndmo n2=1 |Wiggle poly=yes | Tube
#	   Make an hard copy by
#		Window <Hsyndmo n2=1 |Wiggle poly=yes | Ipen
#
#	2A) Window the 10th Common Midpoint Gather (CMP) by the command
#		Window <Hsyndmo n3=1 f3=10 >Hcmp
#	   and plot it by the command
#		Wiggle <Hcmp  poly=yes | Tube
#	   Make an hard copy by
#		Wiggle <Hcmp  poly=yes | Ipen
#
#	Which is the reflection from the dipping bed ?
#	Why?
#	
#	3A) Compute a stacking velocity panel corresponding to the windowed CMP
#	   using the program Velan in the following way
#		Velan nv=50 v0=2 dv=.1 ntout=64 <Hcmp >Hvel
#	   Plot the velocity panel using the Contour program
#		Contour <Hvel label2="Velocity (m/s)" |Tube
#	   and make an hard copy by
#		Contour <Hvel label2="Velocity (m/s)" |Ipen
#	  
#	What is the medium velocity?
#	What is the dip of the dipping bed?
#	
#	4A) Bandpass the CMP gather using the program Bandpass by
#		Bandpass <Hcmp >Hcmp.band fhi=30
#	   Compute and plot the velocity panel corresponding to
#	   Hcmp.band
#
#	   How does the frequency of the data affect the resolution
#	   of the velocity analysis?
#	
#	5A) Truncate the far offset of the CMP by
#		Window <Hcmp >Hcmp.trun n2=16
#	   Compute and plot the velocity panel corresponding to
#	   Hcmp.trun
#
#	   How does the cable length affect the resolution of the velocity
#	   analysis?
#
#	6A) Apply NMO with the correct velocity and stack the data by
#		NMO vel=??? <Hsyndmo |Stack >Hstack
#
#	    Plot Hstack and comment on the result.
#
#
#	B) DMO
#	Hsyndmo1 is the data-set Hsyndmo after: 
#	NMO with the correct velocity, DMO and inverse NMO.
#
#	1B) Window the 10th Common Midpoint Gather (CMP) by the command
#		Window <Hsyndmo1 n3=1 f3=10 >Hcmp1
#	   and plot it by the command
#		Wiggle <Hcmp1  poly=yes | Tube
#	   Make an hard copy by
#		Wiggle <Hcmp1  poly=yes | Ipen
#
#	What are the differences with respect to the plot in 2A ?
#	Why?
#	
#	2B) Compute a stacking velocity panel corresponding the windowed CMP
#	   using the program Velan in the following way
#		Velan nv=50 v0=2 dv=.1 ntout=64 <Hcmp1 >Hvel1
#	   Plot the velocity panel using the Contour program
#		Contour <Hvel1 label2="Velocity (m/s)" |Tube
#	   and make an hard copy by
#		Contour <Hvel1 label2="Velocity (m/s)" |Ipen
#	  
#	What are the differences with respect to the plot in 3A ?
#	Why?
#
#	3B) Apply NMO with the correct velocity and stack the data by
#		NMO vel=??? <Hsyndmo1 |Stack >Hstack1
#
#	    Plot Hstack1 and compare the plot with the one got in 6A
#	    Which is the best result ? Why ?
#
#
