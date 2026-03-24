%Semnal "dinte de ferastrau"

% Definire semnal
Ts=0.01;
T=10;
t1=0:Ts:5-Ts;
t2=5;
t3=5+Ts:Ts:T;
t=[t1 t2 t3];
x1=t1/5;
x2=0;
x3=t3/5-2;
x=[x1 x2 x3];

% Reprezentare grafica semnal
close all
figure
plot(t,x)
xlabel('Timp [s]');
ylabel ('y [%]');
grid
hold on
