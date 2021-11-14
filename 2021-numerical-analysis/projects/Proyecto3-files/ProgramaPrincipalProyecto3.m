clear
clc
close all 
xp3=0:0.5:3;
yp3= ((27*xp3.^2)/12500)-((3*xp3.^3)/62500)+((xp3.^4)/2500000);


f = @(x,y) 3/625000*(30-x)^2;
a = 0;
b =3;
h = 0.5;
y0 = 0;

xk = 0:0.5:3;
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
hold on 
plot(xp3,yp3,'y-o', 'MarkerEdgeColor','k')
legend({'Solución aproximada con Euler h=0.5','Solución aproximada con Heun h=0.5','Solucion Real'})
hold off


