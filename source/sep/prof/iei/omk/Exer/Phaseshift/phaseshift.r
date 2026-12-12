subroutine phaseshift(data,image,dt,nt,dx,nx,dz,nz,v,conj,add)
integer	   nt,nx,nz
complex	   data(nt,nx), image(nz,nx), phase
integer    iw,nw,ikx,iz,conj,add
real	   dt,dx,dz,w,w0,dw, kx,kx0,dkx,kz2,v
real       signum,signt,signx,pi,rv2
pi =  4.*atan(1.);	signt =+1.;     signx =-1.
w0  = -pi/dt;	dw = 2.*pi/(nt*dt);	nw = nt
kx0 = -pi/dx;	dkx= 2.*pi/(nx*dx);     rv2=1/(v*v)
if(conj == 0) {                           # if MIGRATION
  call conjnull(conj,add,data,2*nt*nx,image,2*nz*nx)
  call ft1axis( 0, signt, nt, nx, data)   # FFT over t  
  call ft2axis( 0, signx, nt, nx, data)   # FFT over x
  do iz   = 1, nz    {
  do ikx  = 2, nx    {       kx = kx0 + (ikx-1) * dkx
  do iw   = 2, nw    {       w  = w0  + (iw-1)  * dw
    kz2 = w*w*rv2 -  kx*kx
    if (kz2 >0)  {
       phase = cexp(cmplx(0., -signum(w)*dz*sqrt(kz2)))
       data(iw,ikx) =data(iw,ikx) * phase
       image(iz,ikx)=image(iz,ikx)+data(iw,ikx) } # imaging for t=0
                     }}}
  call ft2axis( 1, signx, nz, nx,image)    # inverse FFT in x
}
else {                                     # if MODELING
  call conjnull(conj,add,data,2*nt*nx,image,2*nz*nx)
  call ft2axis( 0, signx, nz, nx, image)   # FFT in x
  do iz  = nz, 1, -1 {
  do ikx = 2, nx     {  kx = kx0 + (ikx-1) * dkx
  do iw  = 2, nw     {  w  = w0  + (iw-1)  * dw     
    kz2 = w*w*rv2- kx*kx
    if (kz2 >0) {
       phase = cexp(cmplx(0., signum(w)*dz*sqrt(kz2)))
       data(iw,ikx) = data(iw,ikx) * phase   +  image(iz,ikx) }
	             }}}
call ft2axis( 1, signx, nt, nx, data)          # inverse FFT in x
call ft1axis( 1, signt, nt, nx, data)          # inverse FFT in t
}
return; end

