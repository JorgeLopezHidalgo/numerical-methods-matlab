clc % limpiar command window 
clear % Limpia variable (workspace)
format long  

A=[15, -3, -1;-3, 18, -6; -4, -1, 12];

bb=[3300;950;2350]

b=[3800; 1200; 2350];
A1= inv(A);

%Calcula cs con respecto a la inversa (Seccion a y b del ejercicio)
[L,U]= factorizacionDoolittle(A1);

x = metodoDoolittle(A1, b);

[L,U]= factorizacionDoolittle(A);

x = metodoDoolittle(A, b);

%Mediante el metodo de Crout 
[L, U] = desCrout(A);


[x, y] = metodoCrout(A,b)

%apartado d del problema

[x, y] = metodoCrout(A,bb);



