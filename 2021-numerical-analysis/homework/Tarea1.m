clc % limpiar command window 
clear % Limpia variable (workspace)
format long
%puedo usar short o long 
% EJEMPLO BISECCION 
%%Definicion de constantes
ae1=1;
be1=2;
epse1= 0.0001; % Valor para la tolerancia 
kmaxe1= 20; %Numero maximo de iteraciones 
%%Definicion de funciones 
ef1= @(x) x^2+exp(x/2)-5%El arroba sirve para dicerle a matlab una funcion y entre 

%%Operaciones 
% raiz= biseccion()
[raize1, itermaxe1]= biseccion (ae1,be1,ef1,epse1,kmaxe1);


clear
ae2=0;
be2=1;
epse2= 0.0001; % Valor para la tolerancia 
kmaxe2= 20; %Numero maximo de iteraciones 
%%Definicion de funciones 
ef2= @(x) -cos(x)+x*exp(x) 
[raize2, itermaxe2]= biseccion(ae2,be2,ef2,epse2,kmaxe2);


%Punto fijo 
clear
xe3= 2;
epse3= 0.0001;
kmaxe3= 20;
ge3= @(x) sqrt(5-exp(x/2));
[raiz, iteraciones] = puntofijo(ge3, xe3, epse3, kmaxe3)


