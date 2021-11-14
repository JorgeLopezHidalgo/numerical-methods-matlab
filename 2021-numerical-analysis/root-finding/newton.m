function [raiz, numiter] = Newton(x1,f,df,eps,kmax)
2 %x1 - es el punto inicial cercano a la raiz
3 %f - es la función a resolver para encontrar sus raíces
4 %df - la derivada de la funcion f
5 %eps - valor de la tolerancia
6 %kmax - es el número máximo de iteraciones
7 %raiz - valor que satisface f(x)=0
8 %numiter - número de iteraciones
9 %Sera el punto siguiente mas proximo a la raiz
10
11
12 %Este ciclo se va a repetir mientras no se cumpla la tolerancia o el
13 %numero maximo de iteraciones.
14 for i=1 : kmax %i=1, Va a ser nuestro iterador del ciclo
15 %xaux -Ayuda guardar el valor de xn una vez modificado
16 xn = x1 - (f(x1)/df(x1));% Calculamos el punto cerca a la raiz
17 if abs(xn-x1)< eps %Verifica la tolerancia
18 raiz = xn; %Se le asigna la a la raiz con la tolerancia establecida
19 numiter = i;% Se le asigna el numero de iteracion en la que quedo
20
21 return;%Se termina la funcion si se cumple la tolerancia
22 else %Si todavia no llega a la toleracia seguira ejecutandose
23 x1=xn; %Tomamos el valor anterior de xn
24 end
25 end
26 % No se determinó la raíz en el número de iteraciones establecidas
27 raiz = xn;%Se le asigna la a la raiz el numero mas cercano a ella
28 numiter= i;% Se le asigna el numero de iteracion en la que quedo
29
30 end