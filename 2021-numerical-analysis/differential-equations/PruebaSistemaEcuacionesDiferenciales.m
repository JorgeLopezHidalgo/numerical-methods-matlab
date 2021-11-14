clc %Limpia command window 
clear %Limpia variables 
close all %Cierra ventana de figuras 

%% Definicion de funcion vectorial 
%x es un escalar 
%u es un vector renglon 
%f resulta en un vector columna
f= @(x,u) [u(2) ; ...
            u(3);...
            1/3*( u(3)+5*u(2)+3*u(1)+exp(-x/2 ))]
        
 xp= 0:0.1:1%Dominio de interes
u0=[0 -1 1]'%Condicion Inicial
    
%Evaluando funcion en x0 y u0 => f(xo,u0)
fs=f(xp(1),u0)

%%Resolviendo el sistema de ecuaciones diferenciales 
 u= HeunSEDO(f,xp,u0)
 
 %%Dibujar las graficas de solucion del SEDO
 figure %Generar una ventana de figura 
 plot(xp,u(1,:), '-db',...
     xp, u(2,:),'-dr',...
     xp,u(3,:),'-dk') %Dibujar la grafica
 legend({'u_1' 'u_2' 'u_3'})
 
 xlabel('x')
 ylabel('u_1, u_2 ,u_3')