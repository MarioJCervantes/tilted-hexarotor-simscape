function y  = att_Gravity(u)

q = u(1:6);      %Vector de posiciones
    x       = q(1);
    y       = q(2);
    z       = q(3);
    Phi     = q(4);
    Theta   = q(5);
    Psi     = q(6);
    
    M  = 1.200;     %Masa del Hexacoptero(kg).
    g  = 9.81;      %Gravedad
    
    G = [0;
         0;
         0];
y = G;      %No hay componentes de gravedad en la rotación