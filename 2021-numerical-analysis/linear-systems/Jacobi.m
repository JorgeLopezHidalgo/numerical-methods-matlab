function [x,k]= Jacobi(A,b),x0,tol,kmax)
%Salidas 
%x es el vector solucion del sistema de ecuaciones lineales
%k es el número de iteraciones realizadas 
%Entradas 
%A es la matriz de coeficientes (es una matriz dominante diagonal)
%b es el vector del sistema de ecuaciones lineales 
% x0 es la adivinanza inicial del S.E.L (vector columna)
%tol es la tolerancia estrablecida
%kmax es el número máximo de iteraciones 

x(:,1)=x0; %Define primer columna de matriz x como x0
%El : significa que no importa el valor del reglon 

for k=1: kmax
   for i=:length(x0)
       sumx=0; %Variable auxiliar para guardar resultado de sumatoria
       for j=1: length(x0)
           if i~=j
              sumx=sumx+A(i,j)*x(j,k); %Producto Punto (sumatoria)
           end
           
           
       end 
       x(i,k+1)= 1/A(i,i)*(-sumx+b(i)); %Formula del metodo de Jacobi
   end
   if norm(x(:,k+1)-x(:,k)<tol;
       vx=x(:,end); %Regresa solo el vector solucion x
       return
   end
   
end
vx=x(:,end); %Regresa solo el vector solucion 

end 