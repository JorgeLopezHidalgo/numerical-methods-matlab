function [raiz, iteraciones] = puntofijo(g, x1, epsilon, kmax)

%Entradas al metodo 
% d es la funcion de iteracion 
% x1 es el punto de partida 
% epsilon es la tolerancia (distancia entre xn+1 y xn) 
%kmax es el numero maximo de iteraciones 

%Salidas del metodo 
%raiz- es la raiz buscada (punto fijo) 
%interaciones- es el numero maximo de iteraciones que le tomo al metodo



    % Se asigna x1 a primera posicion de vextor x 
    x(1) = x1;  %x es un vector que guarda los puntos fijos 
    for n=1 : kmax
        x(n+1)= g(x(n)) %Metodo de punto fijo (calculo de punto fijo) 
        if abs(x(n+1)-x(n))< epsilon % Verifica si cumple con tolerancia 
            raiz = x(n+1);   % Regresa el valor de la raiz
            iteraciones= n; %numero de iteraciones 
            return
        end 
     
    end 
    raiz = x(n+1); %Regresa el valor de la raiz 
    iteraciones= n; %numero de iteraciones 
     
end 