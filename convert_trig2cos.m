function [poly_cos,coefs_cos,faza_cos]=convert_trig2cos(T,Ts,coefs_tr)
% function [poly_cos,coefs_cos]=convert_trig2cos(T,Ts,coefs);
%
% Generarea setului de m+1 polinoame cosinusoidale modificate, definite
% pe intervalul [0,T]prin conversia unei serii Fourier trigonometrice
% intrari  
%    T         - intervalul de definire
%    Ts        - perioada de discretizare
%    coefs_tr  - coeficientii Fourier ai seriei trigonometrice 
% iesiri
%    poly_cos   - polinoamele cosinusoidale modificate
%    coefs_cos  - coeficientii Fourier ai seriei cosinusoidale
%
%     Bibliografie:
%      V.Horga, T.Ganciu, Identificarea sistemelor continue. Teorie si aplicatii
%          Editura Politehnium, Iasi,2009, IV.2. Metoda integrarii numerice

%*** Verificare sintaxa utilizare functie ***
if nargin<3,error('Numarul argumentelor incorect!'),return,end

N=T/Ts;             % Numar de esantioane
if (rem(T,Ts)~=0),error('Perioada de esantionare trebuie sa fie un submultiplu al intervalului de definire !'),return,end
%*** Determinare pulsatie fundamentala
w0=2*pi/T;	
%*** Calcul vector timp  
time=Ts*(0:N);
m=(length(coefs_tr)-1)/2;
%     initializare vector coeficienti
coefs_cos=zeros(1,m+1);
%     initializare vector faza
faza_cos=zeros(1,m+1);
%     parametrii pentru componenta continua
coefs_cos(1)=coefs_tr(1);
faza_cos(1)=0;

for i=1:m
	coefs_cos(i+1)=(coefs_tr(2*i)^2+coefs_tr(2*i+1)^2)^(1/2);
    faza_cos(i+1)=atan2(-coefs_tr(2*i+1),coefs_tr(2*i)); 
end

%*** Construirea setului de polinoame cosinusoidale Fourier si determinarea
%    valorilor in punctele de discretizare
%*** Initializare matrice polinoame 
poly_cos=zeros(m+1,N+1);
poly_cos(1,:)=ones(1,N+1);
for i=1:m,
   poly_cos(i+1,:)  =cos(i*w0*time+faza_cos(i+1));
end
