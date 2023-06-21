clc 
clear 
close all 

%Raices del denominador de la funcion transferencia 
%roots([1 1.68 47.28]);

%Funcion Transferencia 
G=tf([0 -1/3.55],[1 1.68 47.28]);
%Z=zero(G); %ceros
%P=pole(G); %polos

%bode(G); %diagrama de bode
%step(G);
%pzmap (G);
nyquist(170*G)

%rlocus(G);

