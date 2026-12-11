function y  = pos_Gravity(u)

q = u(1:3);      %Vector de posiciones
    x       = q(1);
    y       = q(2);
    z       = q(3);
    
    M  = 1.835*1.48;%*1.835;     %Masa del Hexacoptero(kg).
    g  = 9.81; %Gravedad "ajustada" 9.81;      %Gravedad
    
    G = [0;
         0;
        M*g];
    
y = G;