function [yvec]=EulerMejorado(f,h,a,b,y0)
x=a:h:b;
n=length(x);
y(1)=y0;

for i=1:n-1
   k1= feval(f,x(i),y(i))%calcula k1
   k2= feval(f,(x(i)+1/2*h),y(i)+1/2*h*k1) %calculamos  k2 
   y(i+1)= y(i)+h*(k2) %Ecuacion de metodo de Euler

end

yvec=y';

end
