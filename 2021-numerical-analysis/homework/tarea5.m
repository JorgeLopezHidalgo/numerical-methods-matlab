clear
clc
close all 

f = @(x,y) 3/625000*(30-x)^2;
a = 0;
b =20;
h = 0.5;
y0 = 0;

xk = 0:0.5:20;
[xvec, yvec] = Euler(f,h,a,b,y0);
[y] = Heun(f,h,a,b,y0);


plot(xvec,yvec,'r-*','MarkerEdgeColor','k')
grid on
xlabel('Eje z')
ylabel('Eje v')
text(.05,1.75,'Solución Aproximada');
title('Deflexion de mastil')
hold on 
plot(xk,y,'b-o','MarkerEdgeColor','g')

legend({'Solución aproximada con Euler h=0.5','Solución aproximada con Heun h=0.5'})
hold off


