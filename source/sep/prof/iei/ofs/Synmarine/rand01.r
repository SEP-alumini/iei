real function rand01(iseed)
integer ia, ic, im, iseed
parameter(ia = 7141,ic = 54773,im = 259200)
iseed = mod(iseed*ia+ic,im)
rand01 = float(iseed)/float(im)
return
end
