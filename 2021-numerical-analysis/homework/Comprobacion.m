
clc % limpiar command window 
clear % Limpia variable (workspace)
format short
a=1;
b=2;
x1=0.5;
eps= 0.001; % Valor para la tolerancia 
kmax= 20; %Numero maximo de iteraciones 
ef1= @(x) 216*x^3+108*x^4+18*x^5+x^6-(400/9.81)*24-(400/9.81)*8*x;
g= 648*x^2+432*x^3+90*x^4+6*x^5-326.1977

[raiz, numiter] = Newton(x1,ef1,g,eps,kmax)