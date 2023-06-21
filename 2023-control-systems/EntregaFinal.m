clc 
clear 
close all 
Gp=tf([0 -1/3.5539],[1 1.68 47.28]);
Gc=pidtune(Gp,'PID');
pidTuner(Gp,Gc)

