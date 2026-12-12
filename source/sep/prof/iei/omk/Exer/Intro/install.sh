#!/bin/csh -fx
cd /homes/sep/prof/284
set users = `cat classlist`
foreach u ($users)
echo $u
cd $u
mkdir Comp1
cp /homes/sep/prof/iei/omk/Exer/Intro/Cakefile Comp1/.
cp /homes/sep/prof/iei/omk/Exer/Intro/5.r Comp1/.
cp /homes/sep/prof/iei/omk/Exer/Intro/assignment.tex Comp1/.
chown $u Comp1 Comp1/*
chmod 600 Comp1 Comp1/*
cd ..
end
