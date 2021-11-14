function [alpha,x,e_val,e_vec,k]= MetodoPotencias(A,x1,tol,kmax)

%Salidas 
%alpha es un vector con la evolucion del eigenvalor 
%x es una matriz cuyas columnas son la evolucion del eigenvector 
%e_val es el eigenvalor dominante 
%e_vec es el valor asociado al eigenvalor dominante 
%k es el número de iteraciones 

alpha=[]; %variavle alpha es un vector 
alpha(1)=0 %inicia el primer elemento de alpha_1=0

x(:,1) = x1./norm(x1,2) %Normaliza vector x1 y lo guarde en primera columna de vector x
for k=1:kmax
    x(:,k+1) = A*x(:,k); %Ecuacion de paso 2
    alpha(k+1)= x(:,k)'*x(:,k+1); %Ecuacion de paso 3
    x(:,k+1)= x(:,k+1)./norm(x(:,k+1),2); % Ecuacion paso 4 (reescribir columna con valor normal 
    if abs(alpha(k+1)-alpha(k)<tol 
        e_val=alpha(end); %El eigenvalor dominante es el ultimo
        e_vec= x(:,end); %El eigenvector es el ultimo elemento 
        
    end
    
end



end