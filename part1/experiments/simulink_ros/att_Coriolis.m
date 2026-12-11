function y  = att_Coriolis(u)

q = u(1:6);      %Vector de posiciones
    x       = q(1);
    y       = q(2);
    z       = q(3);
    Phi     = q(4);
    Theta   = q(5);
    Psi     = q(6);

qp = u(7:12);      %Vector de posiciones
    xp      = qp(1);
    yp      = qp(2);
    zp      = qp(3);
    Phip    = qp(4);
    Thetap  = qp(5);
    Psip    = qp(6);
    
    M  = 1.200;        % Masa del Hexacoptero(kg).
    Ix = 0.098;       % Inercia x.
    Iy = 0.098;      %0.098;       % Inercia y.
    Iz = 0.058;       % Inercia z.
    
    sPhi = sin(Phi);
    cPhi = cos(Phi);
    sTheta = sin(Theta);
    cTheta = cos(Theta);

    Cqp = [ Thetap*(Thetap*(Iy*cPhi*sPhi - Iz*cPhi*sPhi) - Psip*((Ix*cTheta)/2 + (Iy*cPhi^2*cTheta)/2 - (Iz*cPhi^2*cTheta)/2 - (Iy*cTheta*sPhi^2)/2 + (Iz*cTheta*sPhi^2)/2)) - Psip*(Thetap*((Ix*cTheta)/2 + (Iy*cPhi^2*cTheta)/2 - (Iz*cPhi^2*cTheta)/2 - (Iy*cTheta*sPhi^2)/2 + (Iz*cTheta*sPhi^2)/2) + Psip*(Iy*cPhi*cTheta^2*sPhi - Iz*cPhi*cTheta^2*sPhi));
            Psip*(Phip*((Ix*cTheta)/2 + (Iy*cPhi^2*cTheta)/2 - (Iz*cPhi^2*cTheta)/2 - (Iy*cTheta*sPhi^2)/2 + (Iz*cTheta*sPhi^2)/2) + Psip*(Iz*cPhi^2*cTheta*sTheta - Ix*cTheta*sTheta + Iy*cTheta*sPhi^2*sTheta)) - Phip*(Thetap*(Iy*cPhi*sPhi - Iz*cPhi*sPhi) - Psip*((Ix*cTheta)/2 + (Iy*cPhi^2*cTheta)/2 - (Iz*cPhi^2*cTheta)/2 - (Iy*cTheta*sPhi^2)/2 + (Iz*cTheta*sPhi^2)/2)) - Phip*Thetap*(Iy*cPhi*sPhi - Iz*cPhi*sPhi);
            Psip*(Phip*(Iy*cPhi*cTheta^2*sPhi - Iz*cPhi*cTheta^2*sPhi) - Thetap*(Iz*cPhi^2*cTheta*sTheta - Ix*cTheta*sTheta + Iy*cTheta*sPhi^2*sTheta)) - Thetap*(Phip*((Ix*cTheta)/2 - (Iy*cPhi^2*cTheta)/2 + (Iz*cPhi^2*cTheta)/2 + (Iy*cTheta*sPhi^2)/2 - (Iz*cTheta*sPhi^2)/2) + Psip*(Iz*cPhi^2*cTheta*sTheta - Ix*cTheta*sTheta + Iy*cTheta*sPhi^2*sTheta) + Thetap*(Iy*cPhi*sPhi*sTheta - Iz*cPhi*sPhi*sTheta)) - Phip*(Thetap*((Ix*cTheta)/2 - (Iy*cPhi^2*cTheta)/2 + (Iz*cPhi^2*cTheta)/2 + (Iy*cTheta*sPhi^2)/2 - (Iz*cTheta*sPhi^2)/2) - Psip*(Iy*cPhi*cTheta^2*sPhi - Iz*cPhi*cTheta^2*sPhi))];

y = Cqp;