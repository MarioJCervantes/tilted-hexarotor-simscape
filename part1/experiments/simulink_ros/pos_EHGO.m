function out  = pos_EHGO(in)
    q  = in(1:3);           % Vector de posiciones
        x       = q(1);
        y       = q(2);
        z       = q(3);

    qp = in(4:6);           % Vector de velocidades
    F  = in(7:9);         % Vector de fuerzas
    Hatx3 = in(10:12);      % Vector de perturbaciones

    M  = 1.75*1.9;             % Masa del Hexacoptero(kg).
    g  = 9.81;              % Gravedad
    m11 = M;
    m22 = M;
    m33 = M;

    Mq  = [m11  0   0;      % Matriz de Inercias
           0   m22  0;
           0   0  m33];
    
    Cqp = [ 0;              % Vector de Coriolis
            0;
            0];
        
    G = [ 0;
          0;
         M*g];
     
     Bq = [1 0 0;
           0 1 0;
           0 0 1];
%      
     u = Bq * (F + [0.0;0.0;0]);
out = Hatx3 + inv(Mq) * (u-Cqp-G) * M;  