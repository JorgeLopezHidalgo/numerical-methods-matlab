function[L,U]= factorizacionDoolittle(A)
%Esta rutina calcula la factorización LU de Doolittle 
n = size(A,1); %Se determina la dimensión de la matriz A
L = eye(n); %Se genera una matriz identidad de dimension n
U = zeros(n,n); %Se genera una matriz con ceros de dimension n 

for i = 1:n %i renglon j columna 
    if i==1
        U(1,1)= A (1,1);
        for j= 2:n
            U(1,j) = A(1,j);
            L(j,1) = A(j,1)/U(1,1); 
        end
    else
        U(i,i)= A (i,i)-L(i,1:i-1)*U(1:i-1,i);
        for j= i+1:n
            U(i,j)= A (i,j)-L(i,1:i-1)*U(1:i-1,j);
            L(j,i)= (A (j,i)-L(j,1:i-1)*U(1:i-1,i))/U(i,i);
        end 
        
    end
end

end

 