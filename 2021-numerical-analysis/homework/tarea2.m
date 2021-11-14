clc % limpiar command window 
clear % Limpia variable (workspace)
format long
%puedo usar short o long 
% EJEMPLO BISECCION 
%%Definicion de constantes
xuno=-2;
ep= 0.0001; % Valor para la tolerancia 
kmax= 20; %Numero maximo de iteraciones 
%%Definicion de funciones 
fu= @(x) sin(x)-(x^3)-5.3;%El arroba sirve para dicerle a matlab una funcion y entre 

%%Operaciones 
% raiz= biseccion()
[raiz, vx, veps,num]= newton(xuno, fu, ep, kmax)