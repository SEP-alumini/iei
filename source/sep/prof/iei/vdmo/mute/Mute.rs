# 
# Ratfor main program for use with seplib
# This is Ratfor
#
#% end of self documentation
# Author - JFC
#
#define SOURCE "/sep/usr/generic/rmain.r"
#define MAXNT 1500
#define MAXNX 96
integer MAXNT,MAXNX
MAXNX=96; MAXNT=1500
allocate: real data(MAXNT,MAXNX)
subroutine doit(data,MAXNX,MAXNT)
#integer input, output, infd, outfd
integer fetch
integer it,nt,ix,nx, count,MAXNX,MAXNT,sreed
real rmin,rmax,xst,x
real data(MAXNT,MAXNX)
call initpar()

#call doc("/sep/usr/generic/rmain.r")
#infd = input(); outfd = output()

count = fetch("n1 nt","i",nt)
if( count == 0 )
	call erexit("nt is required")
if( nt > MAXNT )
	call erexit("dimension statement too small")
count = fetch("n2 nx","i",nx)
if( count == 0 )
	call erexit("nx is required")
if( nx > MAXNX )
	call erexit("dimension statement too small")
call putlin("Here is a test from fortran")
call putch("nt","i",nt)	
call putch("nx","i",nx)
rmin=.03;	count= fetch("rmin","f",rmin)
rmax=.09;	count= fetch("rmax","f",rmax)
xst=12.;	count= fetch("xst","f",xst)
call hclose()					#close header, no more putch
do ix=1,nx
	count = sreed( "in", data(1,ix), 4*nt )
do it=1,nt {
	do ix=1,nx {
		x= ix - 24.5
		x=abs(x)
		if( x>it*rmax)
			data(it,ix) = 0.0
		if( x<it*rmin && x < xst )
			data(it,ix) = 0.0
		}
	}
		
do ix=1,nx
	call srite( 'out', data(1,ix), 4*nt )
stop
end
