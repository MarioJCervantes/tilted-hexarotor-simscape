function y  = pos_InertiaM(u)

q = u(1:3);      %Vector de posiciones
    x       = q(1);
    y       = q(2);
    z       = q(3);
    
    M  = 1.835;        % Masa del Hexacoptero(kg).

    m11 = M;
    m22 = M;
    m33 = M;
    
    Mq  = [m11  0   0 ;
            0  m22  0 ;
            0   0  m33];        
y = Mq;