clc 
clear all
close all
%%
% DEFINICIÓN DE TÉRMINOS CONSTANTES E INICIADORES DE VARIABLES DEL CÓDIGO
T_i=15+273.15; %[K] Temperatura inicial del material
T_final=100+273.15; %[K] Temperatura requerida del nodo más frío

T_infinity=110+273.15; %[K] Temperatura del fluido de convección

Alto = 150;
Ancho = 150;

Temp_A=T_i*ones(Alto,Ancho); %Matriz inicial de temperaturas (Alto x Ancho) milímetros
Temp_B=Temp_A; % Temperaturas en el tiempo n+1
Volumen = Temp_A; % Volumen de cada nodo
Temp_alr = Temp_A; %Matriz que tendrá los valores de la temperatura inical

% PROPIEDADES DEL MATERIAL 

C_p=434; % [J/kgK] Calor específico a presión constante
rho=7832; % [kg/m^3] Densidad 
k=63.9; % [W/mK] Conductividad térmica 

h=1000; % [W/m^2*K] Coeficiente de convección del fluido

dx=0.001; %[m] División del nodo
dt=0.012; %[segundos] Tiempo establecido para la simulación, que cumple el criterio de estabilidad

alpha=k/(rho*C_p); % [m^2/s] Difusividad térmica del acero
tau=(alpha*dt)/dx^2; % Número de malla adimensional de Fourier, que rige el creiterio de estabilidad del problema

%%

T_menor_1=0; % [K] Temperatura nodo más frio 
T_mayor_1=0; % [K] Temperatura nodo más caliente 


i=1;
j=1;
r=1;
rr=1;
Cont=0;
f=1;

Tiempo_1=0; % [seg] Contador de tiempo

Iteracion=0;

%Delimitación de espacios vacíos

for r=1:1:Alto %(filas)
     for rr=1:1:Ancho %(columnas)

        if r>=81 && r<=139 && rr>=11 && rr<=69 
             Temp_A(r,rr)=0;
             Temp_B(r,rr)=0;
             Volumen(r,rr)=0;
             Temp_alr(r,rr)=0;
        end
        if r>=81 && r<=139 && rr>=81 && rr<=139
            Temp_A(r,rr)=0;
            Temp_B(r,rr)=0;
            Volumen(r,rr)=0;
            Temp_alr(r,rr)=0;
        end
        if r>=1 && r<=69 && rr>=11 && rr<=139
            Temp_A(r,rr)=0;
            Temp_B(r,rr)=0;
            Volumen(r,rr)=0;
            Temp_alr(r,rr)=0;
        end
    end
end

%%

%CICLO  

figure('Name','Mapa de Temperaturas');

while T_menor_1<=T_final

    for i=1:1:Alto % Recorre las filas de la matriz
        for j=1:1:Ancho % Recorre las columnas de la matriz 

            %NODO CASO 1

            if (i==1 && j==1) || (i==1 && j==140)

                T_mmn_i = Temp_A(i+1, j);
                T_mn_i = Temp_A(i, j);
                T_mnn_i = Temp_A(i, j+1);

                Temp_B(i,j) = 5.33333333333333*T_infinity*dx*h*tau/k + 2.0*T_mmn_i*tau + T_mn_i*(-5.33333333333333*dx*h*tau/k - 4.0*tau + 1.0) + 2.0*T_mnn_i*tau;
                Volumen(i,j) = 0.375*dx^3;

            elseif (i==1 && j==10) || (i==1 && j==150)

                T_mmn_i = Temp_A(i+1, j);
                T_mn_i = Temp_A(i, j);
                T_mnk_i = Temp_A(i, j-1);

                Temp_B(i,j) = 5.33333333333333*T_infinity*dx*h*tau/k + 2.0*T_mmn_i*tau + T_mn_i*(-5.33333333333333*dx*h*tau/k - 4.0*tau + 1.0) + 2.0*T_mnk_i*tau;
                Volumen(i,j) = 0.375*dx^3;

            % NODO CASO 2

            elseif (i==1 && j>1 && j<10) || (i==1 && j>140 && j<150) || (i==70 && j>10 && j<140) || (i==140 && j>10 && j<70) || (i==140 && j>80 && j<140)  

                T_mmn_i = Temp_A(i+1, j);
                T_mn_i = Temp_A(i, j);
                T_mnk_i = Temp_A(i, j-1);
                T_mnn_i = Temp_A(i, j+1);

                Temp_B(i,j) = 3.33333333333333*T_infinity*dx*h*tau/k + 2.0*T_mmn_i*tau + T_mn_i*(-3.33333333333333*dx*h*tau/k - 4.0*tau + 1.0) + 1.0*T_mnk_i*tau + 1.0*T_mnn_i*tau;
                Volumen(i,j) = 0.75*dx^3;

            elseif (i==80 && j>10 && j<70) || (i==80 && j>80 && j<140)

                T_mkn_i = Temp_A(i-1, j);
                T_mn_i = Temp_A(i, j);
                T_mnk_i = Temp_A(i, j-1);
                T_mnn_i = Temp_A(i, j+1);

                Temp_B(i,j) = 3.33333333333333*T_infinity*dx*h*tau/k + 2.0*T_mkn_i*tau + T_mn_i*(-3.33333333333333*dx*h*tau/k - 4.0*tau + 1.0) + 1.0*T_mnk_i*tau + 1.0*T_mnn_i*tau;
                Volumen(i,j) = 0.75*dx^3;

            elseif (i>1 && i<150 && j==1) || (i>80 && i<140 && j==70) || (i>1 && i<70 && j==140 ) || (i>80 && i<140 && j==140)

                T_mmn_i = Temp_A(i+1, j);
                T_mn_i = Temp_A(i, j);
                T_mnn_i = Temp_A(i, j+1);
                T_mkn_i = Temp_A(i-1, j);

                Temp_B(i,j) = 3.33333333333333*T_infinity*dx*h*tau/k + 2.0*T_mnn_i*tau + T_mn_i*(-3.33333333333333*dx*h*tau/k - 4.0*tau + 1.0) + 1.0*T_mmn_i*tau + 1.0*T_mkn_i*tau;
                Volumen(i,j) = 0.75*dx^3;

            elseif (i>1 && i<70 && j==10) || (i>80 && i<140 && j==10) ||  (i>80 && i<140 && j==80)  || (i>1 && i<150 && j==150)

                T_mmn_i = Temp_A(i+1, j);
                T_mn_i = Temp_A(i, j);
                T_mnk_i = Temp_A(i, j-1);
                T_mkn_i = Temp_A(i-1, j);

                Temp_B(i,j) = 3.33333333333333*T_infinity*dx*h*tau/k + 2.0*T_mnk_i*tau + T_mn_i*(-3.33333333333333*dx*h*tau/k - 4.0*tau + 1.0) + 1.0*T_mmn_i*tau + 1.0*T_mkn_i*tau;
                Volumen(i,j) = 0.75*dx^3;

            % NODO CASO 3

            elseif (i>1 && i<150 && j>1 && j<10) || (i>1 && i<150 && j>140 && j<150) || (i>79 && i<141 && j>70 && j<80) || (i>70 && i<80 && j>9 && j<141) || (i>140 && i<150 && j>9 && j<141) %Nodo caso 3

                T_mkn = Temp_A(i-1, j);
                T_mmn_i = Temp_A(i+1, j);
                T_mn_i = Temp_A(i, j);
                T_mnk_i = Temp_A(i, j-1);
                T_mnn_i = Temp_A(i, j+1);

                Temp_B(i,j) = 1.33333333333333*T_infinity*dx*h*tau/k + 1.0*T_mkn*tau + 1.0*T_mmn_i*tau + T_mn_i*(-1.33333333333333*dx*h*tau/k - 4.0*tau + 1.0) + 1.0*T_mnk_i*tau + 1.0*T_mnn_i*tau;
                Volumen(i,j)=1.5*dx^3;
            % NODO CASO 4

            elseif (i==150 && j==1)

                T_mkn = Temp_A(i-1, j);
                T_mn_i = Temp_A(i, j);
                T_mnn_i = Temp_A(i, j+1);

                Temp_B(i,j) = 3.33333333333333*T_infinity*dx*h*tau/k + 2.0*T_mkn*tau + T_mn_i*(-3.33333333333333*dx*h*tau/k - 4.0*tau + 1.0) + 2.0*T_mnn_i*tau;
                Volumen(i,j) = 0.375*dx^3;

            elseif (i==150 && j==150)

                T_mkn = Temp_A(i-1, j);
                T_mn_i = Temp_A(i, j);
                T_mnk_i = Temp_A(i, j-1);

                Temp_B(i,j) = 3.33333333333333*T_infinity*dx*h*tau/k + 2.0*T_mkn*tau + T_mn_i*(-3.33333333333333*dx*h*tau/k - 4.0*tau + 1.0) + 2.0*T_mnk_i*tau;
                Volumen(i,j) = 0.375*dx^3;

            % NODO CASO 5

            elseif (i==150 && j>1 && j<150) 

                T_mkn = Temp_A(i-1, j);
                T_mn_i = Temp_A(i, j);
                T_mnk_i = Temp_A(i, j-1);
                T_mnn_i = Temp_A(i, j+1);

                Temp_B(i,j) = 1.33333333333333*T_infinity*dx*h*tau/k + 2.0*T_mkn*tau + T_mn_i*(-1.33333333333333*dx*h*tau/k - 4.0*tau + 1.0) + 1.0*T_mnk_i*tau + 1.0*T_mnn_i*tau;
                Volumen(i,j) = 0.75*dx^3;
            % NODO CASO 6

            elseif (i==70 && j==10) || (i==70 && j==140) || (i==80 && j==10) || (i==80 && j==70) || (i==80 && j==80) || (i==80 && j==140) || (i==140 && j==10) || (i==140 && j==70) || (i==140 && j==80) || (i==140 && j==140)  

                T_mkn = Temp_A(i-1, j);
                T_mmn_i = Temp_A(i+1, j);
                T_mn_i = Temp_A(i, j);
                T_mnk_i = Temp_A(i, j-1);
                T_mnn_i = Temp_A(i, j+1);

                Temp_B(i,j) = 2.66666666666667*T_infinity*dx*h*tau/k + 0.666666666666667*T_mkn*tau + 1.33333333333333*T_mmn_i*tau + T_mn_i*(-2.66666666666667*dx*h*tau/k - 4.0*tau + 1.0) + 1.33333333333333*T_mnk_i*tau + 0.666666666666667*T_mnn_i*tau;
                Volumen(i,j) = 1.125*dx^3;

            end
        end
    end

    %Decisión para mostrar gráfico de campo de temperaturas cada 50 pasos

    Cont=Cont+1;

    if Cont==100


        Temp_mapa=flipud(Temp_B);
        surf(Temp_mapa)
        contourf(Temp_mapa)
        colormap(jet)

        title('Comportamiento de la Temperatura [K]','fontsize',11) % Título del gráfico 
        xlabel('Eje X [nodos]') % Eje X del gráfico
        ylabel('Eje Y [nodos]') % Eje Y del gráfico
        colorbar
        drawnow
        Cont=0;
    end


    T_menor_1=Temp_B(150,150/2);
    T_mayor_1=Temp_B(1,1);

    Iteracion=Iteracion+1; % Muestra las iteraciones que lleva el ciclo
    Tiempo_1=Tiempo_1+dt;
    Temp_A=Temp_B;

    Vec_Tmen1(f)=T_menor_1;
    Vec_Tmay1(f)=T_mayor_1;
    Vec_Tiempo1(f)=Tiempo_1;
   f=f+1;

end

%%

%_____________

% GRÁFICAS DE LAS TEMPERATURAS VS TIEMPO DE LOS NODOS MÁS FRIOS Y CALIENTES

figure('Name','Temperaturas');


subplot(2,1,1)
plot(Vec_Tiempo1,Vec_Tmen1,'b')
title('Temperatura [K] vs Tiempo [seg] - Nodo más frio')
xlabel('Tiempo [s]')
ylabel('Temperatura [K]')
grid on



subplot(2,1,2)
plot(Vec_Tiempo1,Vec_Tmay1,'r')
title('Temperatura [K] vs Tiempo [seg] - Nodo más caliente')
xlabel('Tiempo [s]')
ylabel('Temperatura [K]')
grid on

subtitle('Gráficas de Temperatura')

%%

%CALOR ABSORBIDO

expr_1 = Volumen*(rho*C_p/dt);
expr_2 = Temp_B-Temp_alr;
Q_abs_i = expr_1.*expr_2;   %Calor absorbido por cada nodo
Q_abs_vector = Q_abs_i(:);  %Se convierte la matriz en un vector
Q_abs_nonzeros = Q_abs_vector(Q_abs_vector ~= 0);   %Se eliminan los ceros
Q_abs = mean(Q_abs_nonzeros);   %Calor absorbido en promedio por toda la aleta
N_aletas = 32;  %Número de aletas
Q_abs_tot = Q_abs*N_aletas; %Calor absorbido por las 32 aletas usadas en el sistema
