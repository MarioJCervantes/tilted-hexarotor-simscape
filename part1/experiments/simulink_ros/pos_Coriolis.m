function y  = pos_Coriolis(u)

q = u(1:3);         %Vector de posiciones
    x       = q(1);
    y       = q(2);
    z       = q(3);

qp = u(4:6);        %Vector de velocidades
    xp      = qp(1);
    yp      = qp(2);
    zp      = qp(3);
    
    Cqp = [0;
           0;
           0];      %No hay componentes de Coriolis para la posición

y = Cqp;