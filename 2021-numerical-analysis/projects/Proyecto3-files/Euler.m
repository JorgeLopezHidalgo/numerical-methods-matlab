function [xvec, yvec] = Euler(f,h,a,b,y0)
x=a:h:b;
n=length(x);
y(1)=y0
for i=1:n-1
    y(i+1)=y(i)+h*(feval(f,x(i),y(i)))
end


xvec=x';
yvec=y';

end