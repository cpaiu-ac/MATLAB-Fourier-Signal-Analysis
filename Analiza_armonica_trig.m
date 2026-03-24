% Aproximarea optima a unui semnal periodic folosind analiza Fourier 
%              (Seria Fourier trigonometrica)

close all
D=[];
for i=1:50
    [tn,P,C,Pa]=a_fourier_tr(x,Ts,i);
    d=distanta(x(1:length(tn)),Pa);
    D=[D d];
end
ordin_aprox=1:i;
figure
stem(ordin_aprox,D);
xlabel('Ordin aproximare ');
ylabel('Distanta');
grid

%Determinare automata a gradului optim de aproximare
[value,ordin_min_aprox]=min(D);
[tn,P,C,Pa]=a_fourier_tr(x,Ts,ordin_min_aprox);
figure
plot(tn,x)
grid
hold on
plot(tn,Pa,'r')
xlabel('Timp [s]')
ylabel('y - y_a [%]');
title(['Aproximantul de ordinul - ' num2str(ordin_min_aprox,3)]);
figure
subplot(211)
a=C(1);
b=0;
for i=1:ordin_min_aprox
  a=[a C(2*i)];
  b=[b C(2*i+1)];
end
f0=1/T;
frecventa=f0*(0:ordin_min_aprox);
stem(frecventa,a)
ylabel('Coeficientii spectrali a_i');
title(['Dezvoltare in serie Fourier trigonometrica de ordinul - ' num2str(ordin_min_aprox)]);
grid
subplot(212)
stem(frecventa,b)
xlabel('Frecventa [Hz]');
ylabel('Coeficientii spectrali b_i');
grid

