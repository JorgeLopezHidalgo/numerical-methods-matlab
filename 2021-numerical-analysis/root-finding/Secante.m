function  [rz, numi, arx, areps] = Secante(xuno, xdos, kmax, f,epsilon)

E(1)=xuno;
E(2)=xdos;

for n=1:kmax
    E(n+2)= E(n+1)-((E(n+1)-E(n))/(f(E(n+1))-f(E(n))))*f(E(n+1))
    c(n)=abs(E(n+2)-E(n+1))
    if c(n)< epsilon;
        rz=E(n+2);
        numi=n;
        return
    end 
    arx=E;
areps=c;
end
