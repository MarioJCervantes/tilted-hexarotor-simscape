function out  = pos_EHGO(in)
    q  = in(1:3);           % Vector de posiciones
        x       = q(1);
        y       = q(2);
        z       = q(3);
    att = in(4:6);
        Phi     = att(1);
        Theta   = att(2);
        Psi     = att(3);
    
    qp = in(7:9);           % Vector de velocidades
    F  = in(10:12);         % Vector de fuerzas
    Hatx3 = in(13:15);      % Vector de perturbaciones

    M  = 1.835*1.48;%*1.83;             % Masa del Hexacoptero(kg).
    g  = 9.81;              % Gravedad
    m11 = M;
    m22 = M;
    m33 = M;

    sPhi = sin(Phi);
    cPhi = cos(Phi);
    sTheta = sin(Theta);
    cTheta = cos(Theta);
    tTheta = tan(Theta);
    sPsi = sin(Psi);
    cPsi = cos(Psi);

    Mq  = [m11  0   0;      % Matriz de Inercias
           0   m22  0;
           0   0  m33];
    
    Cqp = [ 0;              % Vector de Coriolis
            0;
            0];
        
    G = [ 0;
          0;
         M*g];
     
    %% Traslación de xBody
    B11 = cPsi*cTheta;                      %VERIFICADO                       
    B12 = sPsi*cPhi + cPsi*sPhi*sTheta;   %SEMIVERIFICADO (Revisar signo)
    B13 = sPsi*sPhi + cPsi*cPhi*sTheta; %SEMIVIRIFICADO (Revisar signo)

    %% Traslación de yBody    
    B21 = -sPsi*cTheta;                     %VERIFICADO
    B22 = cPsi*cPhi + sPhi*sTheta*sPsi;   %SEMIVERIFICADO (Revisar signo)
    B23 = cPsi*sPhi + cPhi*sTheta*sPsi; %SEMIVIRIFICADO (Revisar signo)

    %% Traslación de zBody
    B31 = sTheta;       %VERIFICADO
    B32 = -cTheta*sPhi; %VERIFICADO
    B33 = cTheta*cPhi;  %VERIFICADO
     
    Rot = [B11 B12 B13;
          B21 B22 B23;
          B31 B32 B33];
    
     Bq = [1 0 0;
           0 1 0;
           0 0 1];

    uAtt = [F(3) * sTheta; 0; 0];

     u = Bq * F;
out = (Hatx3 + inv(Mq) * (u-Cqp-G)*M);