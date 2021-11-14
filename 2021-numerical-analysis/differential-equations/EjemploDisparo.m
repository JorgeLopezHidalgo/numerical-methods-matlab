clc 
clear 
close all 

f= @(t,x) [x(2);...
    0.02*x(1)+1]; %Funcion del sistema de ED de primer orden 
u_0=10; %Condiciones en la frontera
u_10=100;

figure 
plot([0 10], [u_0 u_10], 'rd', 'MarkerSize', 8)
hold on %Mantiene la grafica para seguir dibujando en ella 
x0_first=[10;10]; % Vector de condiciones iniciales (x20 es una adivinanza) 
t=0:0.5:10; %Define vector de variable independiente 

x_first=HeunSEDO(f,t,x0_first)%Solucion para primera adiviinanza 
u_10_first=x_first(1,end) %Valor de u_10 con primera adivinanza 
plot(t,x_first(1,:)) %Grafica de solucion obtenida con primera adivinanza

x0_second=[10;0]; % Vector CI, adivinanza dos 
x_second =HeunSEDO(f,t,x0_second)%Solucion para segunda adiviinanza 
u_10_second = x_second(1,end) %Valor de u_10 con primera adivinanza 
plot(t,x_second(1,:)) %Grafica de solucion obtenida con primera adivinanza

yi = InterLagrange([u_10_first u_10_second],[10 0], 100)

x0_final= [10;yi]; %Vector de CI, Calculo final 

x_final=HeUnSEDO(f,t,x0_final); 
x_final(1,end)
plot(t,x_final(1,:), 'k', 'LineWidth', 2)

legend({'CF' 'Sol 1ra adiv' 'Sol 2da adiv' 'sol a PVF'})