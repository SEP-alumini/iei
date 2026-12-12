subroutine wavlet(n,y)
real x(1000),y(1000), a(3), degree, rho
integer i,n
degree=15.
rho=.7
a(1) = 1.
a(2) = - 2. * rho * cos( 2. * 3.14159265 * degree / 360.)
a(3) = rho * rho
x(1) = 1.
x(2) = 0.
x(3) = -1.
call poldiv(3,x,3,a,n,y)
do i=1,n
	x(i) = y(i)
call poldiv(n,x,3,a,n,y)
return
end

subroutine poldiv(nx, x, na, a, ny, y)
real x(nx), a(na), y(ny)
integer nx,ia,na,iy,ny
do iy = 1,ny {
	if( iy<=nx)
		y(iy) = x(iy)
	else
		y(iy) = 0.0
	for( ia=2; ia<=na & ia<=iy; ia=ia+1 )
		y(iy) = y(iy) - a(ia) * y(iy-ia+1)
	y(iy) = y(iy) / a(1)
	}
return
end
