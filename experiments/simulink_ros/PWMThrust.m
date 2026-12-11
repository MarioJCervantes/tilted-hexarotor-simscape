% Datos de empuje Motor Prueba 1

% Velocidad angular en rad/s
v_ang=[243 316 372 433 465 506 543 578 635 646 712 727 769 812 851 895 935 970 1007];

% Empuje en Gramos
empuje=[64 102 144 184 226 270 312 354 396 444 495 555 630 686 762 832 893 972 1040];

% Empuje en Newtons
thrust=empuje*.0098066;

% Velocidad angular al cuadrado
w_cuadrado=v_ang.^2;

% Gráfica del coeficiente de Empuje
scatter(w_cuadrado,thrust,'+')
xlabel('$\omega^2 (rad^2/s^2)$','Interpreter','latex');
ylabel('Thrust (N)','Interpreter','latex');