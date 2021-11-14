function y = RK4Clasico(f,x1,y0)
% y es un vector con la solución de la ED
% x es un vector con la partición de la variable independiente
% y0 es la condición inicial y(x0)=y0

y=0*x1;      % Determina tamaño de vector y
y(1)= y0; % Asigna a primer elemento de y la condición inicial y0
h=x1(2)-x1(1); % Determina el paso en la variable independiente
n=length(x); % Determina el tamaño de vector x
for i=1:n-1
    k1 = f( x1(i) , y(i));
    k2 = f( x1(i)+1/2*h , y(i)+1/2*k1*h);
    k3 = f( x1(i)+1/2*h , y(i)+1/2*k2*h );
    k4 = f( x1(i)+h , y(i)+k3*h); 
    y(i+1) = y(i)+1/6*h*(k1+2*k2+2*k3+k4);
end

end