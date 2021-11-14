function y= Heun(f,h,a,b,y0)

%f es un vector columna de funciones 
%x es un vector renglon con los valores de el dominio de analisis 
x=a:h:b;
y(1)=y0; %los dos puntos representan todos los renglones 
n= length(x); %Determina el tamaño del vector x 

for i=1:n-1
   k1=f(x(i),y(i))%calcula el vector k1
   k2=f(x(i)+h,y(i)+h*k1) %calculamos el vector k2 
   y(i+1)= y(i)+1/2*h*(k1+k2) %Ecuacion de metodo de Heun (RK2


end


end
