#
# 10.r
#
integer output, outfd,infd,input
integer iw,nt,it
real dt,shift,in(512)
double precision pi
complex arg,f(512)

### parameter setting
nt=512;		call fetch('n1 nt','i',nt);	call putch('n1','i',nt)
dt=.004;	call fetch('d1 dt','f',dt);	call putch('d1','f',dt)
shift=0.;	call fetch('shift','f',shift);	call putch('shift','f',shift)
call putch('esize','i',8)	# Specifies output is Complex
pi = 3.14159265358979323846264338327950288419716939937510
infd = input()
outfd= output()
call hclose()
### end parameter setting

### Read a real seismogram and fill up complex array f
call reed( infd, in, nt*4 )
do it=1,nt
	{
	f(it) = cmplx( in(it), 0. )
	}

### Fourier transform input seismogram, see Chapter 2 page 48.
call ftu (+1., nt, f)

### Shift  (Your changes should be here)
### the variable "shift" is the number of seconds to shift
do iw=1, nt
{
	arg = cmplx( 0., shift )     
	f(iw) = cexp(arg) * f(iw)      ### Delay seismogram
}

###  Inverse Fourier transform
call ftu (-1., nt, f)
 
###  Output
call rite( outfd, f, nt*8 )

call exit(0) # Stop the Convex from printing out 'STOP'
stop
end

