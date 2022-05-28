clc
clear
n=[1];
a=0.000001;

b=0.9953;

c=5;
de=0.2;
ecv=0.5;

d=[a b]

B=tf(n,d)




step(B)



