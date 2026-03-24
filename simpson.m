function I=simpson(x,Ts)
%  function I=simpson(x,Ts)
%
%  Calculeaza integrala numerica a semnalului x, esantionat cu perioada Te,   
%  folosind formula generalizata a lui Simpson
%
%	intrari:
%      x         - semnalul pentru care se calculeaza valoarea integralei
%      Ts        - perioada de esantionare a semnalului
%
%   iesire:
%      I         - valoarea numerica a integralei
%		
%     Bibliografie:
%        V.Horga, T.Ganciu, Identificarea sistemelor continue. Teorie si aplicatii
%        Editura Politehnium, Iasi,2009, IV.2. Metoda integrarii numerice
%

%*** Calcul numar esantioane semnal	
N=length(x);
%    size(x,1) - determina numarul de linii
%    size(x,2) - determina numarul de coloane 
if size(x,1)<size(x,2),
    % x este vector linie
	x=x';
    % x este vector coloana
end

if     N==1,
    % nu se pune problema calcularii integralei
	p=0;
elseif N==2,
    % calcul integrala folosind metoda trapezului
	p=Ts/2*[1 1];
elseif N==3,
    % calcul integrala folosind metoda Simpson tip 1/3
	p=Ts/3*[1 4 1];
elseif N==4,
    % calcul integrala folosind metoda Simpson tip 3/8
    p=Ts*3/8*[1 3 3 1];
elseif N>4,
    % calcul integrala folosind formula generalizata Simpson tip 1/3
	if round(N/2)==N/2   % Test daca N este numar par
        % formula generalizata Simpson se aplica numai pentru N impar, 
        % deci se va renunta la ultimul punct
   		N=N-1;
		x=x(1:N);
	end
	n1=(N-3)/2;
	n2=2*n1;
	pi=zeros(1,n2);
	pi(1:2:n2)=2*ones(1,n1);
	pi(2:2:n2)=4*ones(1,n1);
	
	p=Ts/3*[1 4 pi 1];
end
%*** Calcul valoare numerica integrala folosind factorii de ponderare p
I=p*x;
