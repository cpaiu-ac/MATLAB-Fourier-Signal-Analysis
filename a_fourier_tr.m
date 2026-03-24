function [time,polyorths,coefs_tr,polyaprox]=a_fourier_tr(x,Ts,m)
% function [time,polyorths,coefs_tr,polyaprox]=a_fourier_tr(x,Ts,m)
%
% Analiza armonica Fourier a semnalului x, esantionat cu perioada Ts
% intrari
%    x         - semnalul analizat
%    Ts        - perioada de esantionare
%    m         - numarul de perechi de polinoame trigonometrice utilizate in analiza armonica 
% iesiri
%    time       - durata semnalului analizat
%    polyorths  - polinoamele cos & sin modificate
%    coefs_tr   - coeficientii Fourier ai seriei trigonometrice
%    polyaprox  - aproximantul semnalului 
%  
%     Bibliografie:
%          V.Horga, T.Ganciu, Identificarea sistemelor continue. Teorie si aplicatii
%          Editura Politehnium, Iasi,2009, IV.1. Metoda caracterizarii
%          spectrale a semnalelor

%*** Verificare sintaxa utilizare functie ***
if nargin<3,error('Numarul argumentelor incorect!'),return,end
%    size(x,1) - determina numarul de linii
%    size(x,2) - determina numarul de coloane 
if size(x,1)>size(x,2),
    % x este vector coloana
	x=x';
    % x este vector linie
end
%*** Calcul numar esantioane semnal	
N=length(x);        
%*** Determinare orizont de timp pentru semnal
T=(N-1)*Ts; 
%*** Generare celor 2m+1 polinoame trigonometrice Fourier
[time,polyorths]=fourier(T,Ts,m);


%*** Calcul coeficienti Fourier - serie trigonometrica
%     initializare vector coeficienti
coefs_tr=zeros(1,2*m+1);
%*** Calcul coeficient pentru valoarea medie a0
coefs_tr(1)=1/T*simpson(x,Ts);
if abs(coefs_tr(1))<10*eps
    coefs_tr(1)=0;
end
%     initializare produs x(t)*Pi(t)
px=zeros(1,N);
for i=1:m
	px(1,:)=x.*polyorths(2*i,:);
    coefs_tr(2*i)=(2/T)*simpson(px(1,:),Ts);
    if abs(coefs_tr(2*i))<10*eps
        coefs_tr(2*i)=0;
    end
    px(1,:)=x.*polyorths(2*i+1,:);
    coefs_tr(2*i+1)=(2/T)*simpson(px(1,:),Ts);
    if abs(coefs_tr(2*i+1))<10*eps
        coefs_tr(2*i+1)=0;
    end
end

%*** Calcul aproximant 
polyaprox=zeros(1,N);
for i=1:2*m+1
   	polyaprox=polyaprox+coefs_tr(i)*polyorths(i,:);
end
