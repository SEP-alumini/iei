c	muir.f
c  	the program provides data for plotting Muir fraction expansions
c  	input: n -- number of points for each plot;
c              m -- number of plots; (e.g., m=1 for R1, m=2 for R2, ...)
c	       mm1 -- the index of plot (for single curve)
c	       sita -- initial value for R0=cos(sita)	
c	       xx -- maximum X in plot;


c	dimension r(15,1001),r1(15,1001),x(1001),x1(1001)
	real xx,  r(15,1001),r1(15,1001),x(1001),x1(15,1001),sita,pi
	real xc(801),rc(801)
	integer ip,ix,n,m,n1(15),mm1

c	assign parameters
	mm1=1
	write(*,*) "* input the number of points for each plot (max 1000)"
	read(*,*) n
	write(*,*) "** plot R1 to Rm (0) OR plot just one Ri (1) (type 0 or 1) ?"
	read(*,*) mm
	if (mm .eq. 0) goto 3 
	write(*,*) "*** which one (i in Ri) ?"
	read(*,*) mm1
	m=mm1
	goto 5
3	write(*,*) "*** input the maximum number of plots (R1 to Rm), m = ?"
	read(*,*) m
5	write(*,*) "**** input the maximum X coordinate in plotting."
	read(*,*) xx

c	calculate x coordinate and initilize R0 = 1
	write(*,*) "***** input sita (in degrees) for R0 = cos(sita)"
	read(*,*) sita
	pi=4.*atan(1.)
	do 10 ix=1,n+1
	x(ix)=-xx+2.*xx*(ix-1)/n
10	r(1,ix)=cos(sita*pi/180.)

c	count the number of points that have no singularities
	do 15 ip=mm1+1,m+1
15	n1(ip)=0

	do 20 ix=1,n+1
	do 30 ip=2,m+1
	if (abs(1.+r(ip,ix)) .lt. .000001) then 
	goto 20
	else
	r(ip,ix)=1.-x(ix)*x(ix)/(1.+r(ip-1,ix))
	n1(ip)=n1(ip)+1
	x1(ip,n1(ip))=x(ix)
	r1(ip,n1(ip))=r(ip,ix)
	endif
30	continue
20	continue

	open(1,file="muir.dat")

c	plot the circle	
	write(*,*) "****** also plot the circle R=1 ? (0 for yes; 1 for no)"
	read (*,*) nn
	if (nn .eq. 1) goto 100
	write(1,*) 801
	do 55 i=1,401
	xc(i)=-1.+2.*(i-1)/400.
	rc(i)=sqrt(1.-xc(i)*xc(i))
	xc(i+400)=1.-2.*(i-1)/400.
	rc(i+400)=-sqrt(1.-xc(i)*xc(i))
55	continue
	do 56 i=1,801
56	write(1,*) xc(i),rc(i)

100	do 40 ip=mm1+1,m+1
c	write(1,*) n1(ip)
	do 40 ix=1,n1(ip)
	write(1,50) x1(ip,ix),r1(ip,ix)
40	continue
50	format(f8.2,f12.3)
	stop
	end

