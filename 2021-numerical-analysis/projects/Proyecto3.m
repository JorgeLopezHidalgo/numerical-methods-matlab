% RK2
%clear all, f=60
%z(1)=0, y(1)=0, v(1)=0, h=0.5
%for i=1:3
 %k1=h*v(i),l1=h*f, k2=h*(v(i)+l1), l2=h*f+h
 %z(i+1)=z(i)+h, y(i+1)=y(i)+0.5*(k1+k2), v(i+1)=v(i)+0.5*(l1+l2)
%end
x=0:1:10;
y= ((27*x.^2)/12500)-((3*x.^3)/62500)+((x.^4)/2500000);

plot(x,y,'b-o','MarkerEdgeColor','g') 