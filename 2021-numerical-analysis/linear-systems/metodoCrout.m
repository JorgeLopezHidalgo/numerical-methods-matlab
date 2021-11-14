function [x, y] = metodoCrout(A,b)

[L, U] = desCrout(A);
n = size(A,1);

%Resolver el sistema Ly = b
y = zeros(n,1); %llena el vector y con puros ceros

y(1) = b(1)/L(1,1);

for i = 2:n
    y(i) = (b(i) - L(i,1:i-1)*y(1:i-1))/L(i,i);  
end

x = zeros(n,1);
x(n) = y(n);

for i = n-1:-1:1
    x(i) = y(i) - U(i,i+1:n)*x(i+1:n);    
end

end