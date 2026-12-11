function y  = att_InertiaM(u)

q = u(1:6);      %Vector de posiciones
    x       = q(1);
    y       = q(2);
    z       = q(3);
    Phi     = q(4);
    Theta   = q(5);
    Psi     = q(6);
    
    M  = 1.200;        % Masa del Hexacoptero(kg).
    Ix = 0.098;       % Inercia x.
    Iy = 0.098;       % Inercia y.
    Iz = 0.058;       % Inercia z.
    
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
    
    Mq  = [m44  0  m46;
            0  m55 m56;
           m64 m65 m66];
        
y = Mq;