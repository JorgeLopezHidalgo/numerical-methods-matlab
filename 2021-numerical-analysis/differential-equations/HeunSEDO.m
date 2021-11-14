function u= HeunSEDO(f,x,u0)
%u es la matriz que en cada renglo contiene la solucion de cada variable 
% de estado 
%f es un vector columna de funciones 
%x es un vector renglon con los valores de el dominio de analisis 
%u0 es un vector columna con las condiciones iniciales de las variables de 
%estado 

u(:,1)=u0; %los dos puntos representan todos los renglones 
% vector de condiciones iniciales se asgna a primera columna de vector u 
h=x(2)-x(1); %Determina el paso en la variable independiente 
n= length(x); %Determina el tamaño del vector x 

for i=1:n-1
   k1=f(x(i),u(:,i));%calcula el vector k1
   k2=f(x(i)+h,u(:,i)+h*k1); %calculamos el vector k2 
   u(:,i+1)= u(:,i)+1/2*h*(k1+k2); %Ecuacion de metodo de Heun (RK2


end


end