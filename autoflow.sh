#!/bin/bash
#SBATCH -J VPSC-flow
#SBATCH -n 1
#SBATCH -p 192c

count=0

for var1 in 298 323 373 473 573
do
for var2 in 1e-4 1e-3 1e-2 1e-1
do
for var3 in 10000
do
for var4 in 5e-2
do
for var5 in 0.0 0.1 0.5
do
for var6 in 0.0 0.1 0.5
do
for var7 in 0.0 0.1 0.5
do

awk -v val="$var1" 'NR==1 { $4=val } 1' tens_rf1.20 > tens_rf1_temp && mv tens_rf1_temp tens_rf1.20

awk -v val="$var2" 'NR==7 { $1=val } 1' tens_rf1.20 > tens_rf1_temp && mv tens_rf1_temp tens_rf1.20
awk -v val="$var2" 'NR==8 { $2=-val/2.0 } 1' tens_rf1.20 > tens_rf1_temp && mv tens_rf1_temp tens_rf1.20
awk -v val="$var2" 'NR==9 { $3=-val/2.0 } 1' tens_rf1.20 > tens_rf1_temp && mv tens_rf1_temp tens_rf1.20

awk -v val="$var3" 'NR==44 { $2=val } 1' Al.MTS-mod > Al.MTS-mod_temp && mv Al.MTS-mod_temp Al.MTS-mod
awk -v val="$var4" 'NR==44 { $3=val } 1' Al.MTS-mod > Al.MTS-mod_temp && mv Al.MTS-mod_temp Al.MTS-mod

awk -v val="$var5" 'NR==43 { $3=val } 1' Al.MTS-mod > Al.MTS-mod_temp && mv Al.MTS-mod_temp Al.MTS-mod
awk -v val="$var6" 'NR==43 { $2=val } 1' Al.MTS-mod > Al.MTS-mod_temp && mv Al.MTS-mod_temp Al.MTS-mod
awk -v val="$var7" 'NR==43 { $1=val } 1' Al.MTS-mod > Al.MTS-mod_temp && mv Al.MTS-mod_temp Al.MTS-mod

./vpsc7-mod

e1=0.00
e2=0.05
e3=0.10
e4=0.15
e=($e1 $e2 $e3 $e4)
 
str1=`awk 'NR==2 {print $2}'  STR_STR.OUT`
str2=`awk 'NR==7 {print $2}'  STR_STR.OUT`
str3=`awk 'NR==12 {print $2}'  STR_STR.OUT`
str4=`awk 'NR==17 {print $2}'  STR_STR.OUT`
str=($str1 $str2 $str3 $str4)

c1=$(expr $count + 1)
c2=$(expr $count + 2)
c3=$(expr $count + 3)
c4=$(expr $count + 4)
counter=($c1 $c2 $c3 $c4)

for flag in 0 1 2 3
do
echo "${counter[flag]},Al-${var7}wt%Cu-${var6}wt%Mg-${var5}wt%Si,温度${var1}K——应变速率${var2}/s——应变${e[flag]},$var1,$var2,$var3,$var4,$var5,$var6,$var7,${e[flag]},${str[flag]}" >> vpscdata-simple.csv
echo "${counter[flag]},Al合金拉伸应力,/,一定缺陷分布的Al-${var7}wt%Cu-${var6}wt%Mg-${var5}wt%Si在温度${var1}K以${var2}/s应变速率拉伸至${e[flag]}应变时的应力,Al、拉伸应力,自产,是,否,否,否,/,数据驱动的高强韧金属基复合材料集成设计(2022YFB3708900),上海交通大学,孙浩文,0年后公开,public" >> information.csv
done
count=$(expr $count + 4)

done
done
done
done
done
done
done

