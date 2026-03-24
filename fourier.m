 function [time,polyorths]=fourier(T,Ts,m)
% function [time,polyorths]=fourier(T,Ts,m)
%
% Generarea setului de 2m+1 polinoame ortogonale Fourier modificate, definite
% pe intervalul [0,T]
% intrari  
%    T  - intervalul de definire
%    Ts - perioada de discretizare
%    m  - numarul de perechi de polinoame trigonometrice generate 
% iesiri
%    time       - vectorul timp asociat intervalului de definire
%    polyorths  - valorile polinoamelor trigonometrice Fourier modificate
%
%     Bibliografie:
%          V.Horga, T.Ganciu, Identificarea sistemelor continue. Teorie si aplicatii
%          Editura Politehnium, Iasi,2009, IV.2. Metoda integrarii numerice

%*** Verificare sintaxa utilizare functie ***
if nargin<3,error('Numarul argumentelor incorect!'),return,end

N=T/Ts+1;             % Numar de esantioane
if (rem(T,Ts)~=0),error('Perioada de esantionare trebuie sa fie un submultiplu al intervalului de definire !'),return,end
%*** Determinare pulsatie fundamentala
w0=2*pi/T;	
%*** Calcul vector timp  
time=Ts*(0:N-1);
%*** Construirea setului de polinoame trigonometrice Fourier si determinarea
%    valorilor in punctele de discretizare

%*** Initializare matrice polinoame 
polyorths=zeros(2*round(m)+1,round(N));
polyorths(1,:)=ones(1,round(N));
for i=1:m,
   polyorths(2*i,:)  =cos(i*w0*time);
   polyorths(2*i+1,:)=sin(i*w0*time);
end
