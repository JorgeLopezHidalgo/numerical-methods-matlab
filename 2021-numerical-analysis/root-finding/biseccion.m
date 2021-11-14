
function [raiz , numiter]=biseccion(a,b,f,eps,kmax)
 % a - es el limite inferior del dominio 
 % b - es el limite superior del dominio 
 % f - es la funcion a resolver 
 % eps - es el valor de la tolerancia 
 % kmax - es el numero maximo de iteraciones
 % raiz - el valor que satisface f(x)=0
 % numiter- es el numero de iteraciones requeridas para obtener una raiz 
    for i= 1:kmax
        if f(a)*f(b)<0; %Pregunta si la raiz esta en el intervalo (a,b)
           c = (a+b)/2 % Calcula el punto intermedio entre (a,b) 
           if f(c) == 0
               % Pregunta si c es la raiz exacta de f
               raiz = c; %La variable c es la raiz de f 
               numiter = i; % Regresa numero de iteraciones 
               return 
           else 
               if f(a)*f(c) < 0 % Preguntamos si raiz esta en el intervalo (a,c) 
                   b=c % Actualizamos limite superior
               else % La raiz esta en intervalo (c,b) 
                   a = c
               end 
               if (b-a)/2 <= eps % Pregunta si alcanzo tolerancia 
                   raiz = c;
                   numiter = i;
                   return
               end 
           end 
        else 
            return 
        end 
 
    end 
    % No se determino la raiz en el número de interaciones 
   raiz = c;
   numiter = i;

end
