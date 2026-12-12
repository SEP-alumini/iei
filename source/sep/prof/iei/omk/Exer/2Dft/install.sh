#!/bin/csh -fx
cd /homes/sep/prof/284
set users = `cat /home/oas/sep/prof/284/classlist`
foreach u ($users)
echo $u
cd $u
mkdir Comp5
chown $u Comp5
chmod 700 Comp5
cp /homes/sep/prof/iei/omk/Exer/2Dft/cakefile Comp5/.
cp /homes/sep/prof/iei/omk/Exer/2Dft/ft.r Comp5/.
cp /homes/sep/prof/iei/omk/Exer/2Dft/assignment.tex Comp5/.
chown $u Comp5/*
chmod 600 Comp5/*
cd ..
end
