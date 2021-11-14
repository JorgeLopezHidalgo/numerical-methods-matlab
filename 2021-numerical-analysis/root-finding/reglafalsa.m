function [raiz, iteraciones] = reglafalsa(a,b,f,kmax,epsilon)
A(1)=a;
B(1)=b;
    if f(A)*f(B)<0 %se asegura que se cumpla la condición inicial 
        for n=1:kmax %se realizan las iteraciones correspondientes desde n hasta kmax
            c(n)=(A(n)*f(B(n))-B(n)*f(A(n)))/(f(B(n))-f(A(n)))
                if n>1
                    if abs(c(n)-c(n-1))<epsilon
                        raiz=c(n)
                        iteraciones=n
                        return
                    end 
                end
                 
                if f(A(n))*f(c(n))<0
                 B(n+1) = c(n)
                 A(n+1) = A(n)
                elseif f(A(n))*f(c(n))>0
                  A(n+1) = c(n)
                  B(n+1) = B(n)
                else 
                    raiz=c(n)
                    iteraciones=n;
                    return
                end
            
                    
         end
    else 
        disp('La raíz no se encuentra entre estos límites, defínalos de nuevo')
    end
end
