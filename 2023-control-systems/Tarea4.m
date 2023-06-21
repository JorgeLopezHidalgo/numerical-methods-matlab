clc 
clear 
close all 
Hp1=tf([1 -2 2],[1 3 2]);
% nyquist(Hp1);
Hp2=tf([1 13/3 19/3 5/3],[1 1 -2 2 4])
nyquist(Hp2)
% g1=tf([1 -2 2],[1 3 2])
% 
% rlocus(g1);