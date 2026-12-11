function y  = Quat_InertiaM(u)

q = u(1:3);      %Vector de posiciones
    Phi     = q(1);
    Theta   = q(2);
    Psi     = q(3);
    
    M  = 1.750;        % Masa del Hexacoptero(kg).
    Ix = 1.0;%0.7725;       % Inercia x. (Anterior 0.118)
    Iy = 1.0;%0.7710;       %1.0;% Inercia y. (Anterior 0.117)
    Iz = 0.0622; %0.1      % Inercia z. (Anterior 0.060)
    
    sPhi = sin(Phi);
    cPhi = cos(Phi);
    sTheta = sin(Theta);
    cTheta = cos(Theta);

    m44 = Ix;
    m46 = -Ix * sTheta;
    m64 = -Ix * sTheta;
    m56 = Iy*cPhi*cTheta*sPhi - Iz*cPhi*cTheta*sPhi;
    m65 = Iy*cPhi*cTheta*sPhi - Iz*cPhi*cTheta*sPhi;
    m55 = Iy*cPhi^2 + Iz*sPhi^2;
    m66 = Ix*sTheta^2 + Iy*cTheta^2*sPhi^2 + Iz*cPhi^2*cTheta^2;
    
   % Mq  = [m44  0  m46;
   %         0  m55 m56;
   %        m64 m65 m66];
    Mq  = [ Ix  0   0;
            0   Iy  0;
            0   0  Iz];
        
y = Mq;