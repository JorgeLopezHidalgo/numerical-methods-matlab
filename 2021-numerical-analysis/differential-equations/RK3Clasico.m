function y= RK3Clasico(f,x,y0)
%y es un vector con la solucion de la ED 
%x es un vector con la particion de la variable independiente 
%y0 es la condicion inicia y(x0)=y0

y= 0*x; % inicia o determina el tamaño de vector y 
y(1)=y0; %Asigna al primer vector de y la condicion incial y0 
h=x(2)-x(1); %Determina el paso en la variable independiente 
n= length(x); %Determina el tamaño del vector x 
for i=1:n-1
    k1= f(x(i),y(i)); 
    k2= f(x(i)+1/2*h,y(i)+1/2*k1*h);
    k3= f(x(i)+h,y(i)-k1*h+2*k2*h);
    y(i+1) = y(i)+1/6*h*(k1+4*k2+k3);
end 



end

%%Funcion Plot genera una grafica d- 