function [time,poly_cos,coefs_cos,faza_cos,polyaprox]=a_fourier_cos(x,Ts,m)
% function [time,polycos,coefs_cos,polyaprox]=a_fourier_cos(x,Ts,m)
%
% Analiza armonica Fourier a semnalului x, esantionat cu perioada Te
% intrari
%    x         - semnalul analizat
%    Ts        - perioada de esantionare
%    m         - numarul de polinoame trigonometrice tip cos( ) utilizate in analiza armonica 
% iesiri
%    time       - durata semnalului analizat
%    polycos    - polinoamele cosinusoidale modificate
%    coefs_cos  - coeficientii Fourier ai seriei cosinusoidale
%    faza_cos   - fazele seriei Fourier cosinusoidale
%    polyaprox  - aproximantul semnalului 
%  
%     Bibliografie:
%       V.Horga, T.Ganciu, Identificarea sistemelor continue. Teorie si aplicatii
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

%*** Calcul coeficienti Fourier -serie trigonometrica
%     initializare vector coeficienti
coefs=zeros(1,2*m+1);
%*** Calcul coeficient pentru valoarea medie a0
coefs(1)=1/T*simpson(x,Ts);
%     initializare produs x(t)*Pi(t)
px=zeros(1,N);
for i=1:m
	px(1,:)=x.*polyorths(2*i,:);
    coefs(2*i)=(2/T)*simpson(px(1,:),Ts);
    if abs(coefs(2*i))<4*eps
        coefs(2*i)=0;
    end
    px(1,:)=x.*polyorths(2*i+1,:);
    coefs(2*i+1)=(2/T)*simpson(px(1,:),Ts);
    if abs(coefs(2*i+1))<4*eps
        coefs(2*i+1)=0;
    end
end
%*** Calcul coeficienti Fourier -serie cosinusoidala
[poly_cos,coefs_cos,faza_cos]=convert_trig2cos(T,Ts,coefs);
%*** Calcul aproximant 
polyaprox=zeros(1,N);
for i=1:m+1
   	polyaprox=polyaprox+coefs_cos(i)*poly_cos(i,:);
end
