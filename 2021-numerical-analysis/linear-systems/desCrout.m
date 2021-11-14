function [L, U] = desCrout(A)
%Esta rutina calcula la descomposición de Crout
n = size(A,1); %Se determina el tamaño de la matriz
L = zeros(n); % Se genera una matriz identidad de dimensión n
U = eye(n); % Se genera una matriz con ceros de dimensión n

for i = 1:n
    if i == 1
    L(1,1) = A(1,1);
        for j =2:n
            L(j,1) = A(j,1);
            U(1,j) = A(1,j)/L(1,1);
        end
    else
        L(i,i) = A(i,i) - L(i,1:i-1)*U(1:i-1,i);
        for j = i+1:n
            L(j,i) = A(j,i) - L(j,1:i-1)*U(1:i-1,i);
            U(i,j) = (A(i,j) - L(i,1:i-1)*U(1:i-1,j))/L(i,i); 
        end
    end
end
end

