clc %limpia el command window
clear %limpia variables del workspace
%incluir estas dos líneas siempre 
a1=0;
b1=1;
epsilon1=0.0001;
kmax1=10;
%punto y coma oculta el resultado de operación 
ef1 = @(x) -0.00000000001697*x^4+0.00000005271*x^3+0.000033960625*x^2+0.0970649*x+3.797179;
format long
[raiz, iteraciones] = reglafalsa(a1,b1,ef1,kmax1,epsilon1)