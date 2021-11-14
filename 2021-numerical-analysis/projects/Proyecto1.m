clc % limpiar command window 
clear % Limpia variable (workspace)
format short

%puedo usar short o long 
% EJEMPLO BISECCION 
%%Definicion de constantes
a=1;
b=2;
x1=0.5;
eps= 0.001; % Valor para la tolerancia 
kmax= 20; %Numero maximo de iteraciones 
%%Definicion de funciones 
ef1= @(x) 216*x^3+108*x^4+18*x^5+x^6-(400/9.81)*24-(400/9.81)*8*x;
g= @(x) 0.662175*x^3+0.3310875*x^4+0.05518125*x^5+0.003065625*x^6-3;
[raiz , numiter]=biseccion(a,b,ef1,eps,kmax);
[raiz, numiter] = Newton(x1,ef1,g,eps,kmax)
[raiz, iteraciones] = reglafalsa(a,b,ef1,kmax,eps);

x= 0:0.01:2;
y= 216*x^3+108*x^4+18*x^5+x^6-(400/9.81)*24-(400/9.81)*8*x;
plot(x,y);