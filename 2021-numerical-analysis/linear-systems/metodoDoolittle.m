function x = metodoDoolittle(A, b)

[L,U] = factorizacionDoolittle(A); % Calcula la factorizacion LU
n= size(A,1); %Tamaño de matriz A => Número de ecs para cada SEL

%% Resolver el sistema Ly=b
y=zeros (n,1); %Llena un vector con ceros 
y(1)= b(1); 
for i=2:n
   y(i) =b(i)-L(i,1:i-1)*y(1:i-1) 
end

%% Resolver el sistema Ux=y
x= zeros(n,1);
x(n)=y(n)/U(n,n);
for i=n-1:-1:1 %Va desde n-1, retrocediendo, hasta 1
    x(i) = (y(i) - U(i,i+1:n)*x(i+1:n))/U(i,i);
    
    
    
end




end 