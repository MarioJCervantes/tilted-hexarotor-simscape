function y  = Quat_Coriolis(u)

q = u(1:3);      %Vector de posiciones
    Phi     = q(1);
    Theta   = q(2);
    Psi     = q(3);

qp = u(4:6);      %Vector de posiciones
    Phip    = qp(1);
    Thetap  = qp(2);
    Psip    = qp(3);
    
    M  = 1.750;      % Masa del Hexacoptero(kg).
    Ix = 1.0;       %0.098;      % Inercia x.
    Iy = 0.7710;       % Inercia y. (Anterior 0.117)1.0;       %0.098;      % Inercia y.
    Iz = 0.0622;    %0.1;% 0.058;      % Inercia z.
    
    sPhi = sin(Phi);
    cPhi = cos(Phi);
    sTheta = sin(Theta);
    cTheta = cos(Theta);

    Cqp = [ Thetap*(Thetap*(Iy*cPhi*sPhi - Iz*cPhi*sPhi) - Psip*((Ix*cTheta)/2 + (Iy*cPhi^2*cTheta)/2 - (Iz*cPhi^2*cTheta)/2 - (Iy*cTheta*sPhi^2)/2 + (Iz*cTheta*sPhi^2)/2)) - Psip*(Thetap*((Ix*cTheta)/2 + (Iy*cPhi^2*cTheta)/2 - (Iz*cPhi^2*cTheta)/2 - (Iy*cTheta*sPhi^2)/2 + (Iz*cTheta*sPhi^2)/2) + Psip*(Iy*cPhi*cTheta^2*sPhi - Iz*cPhi*cTheta^2*sPhi));
            Psip*(Phip*((Ix*cTheta)/2 + (Iy*cPhi^2*cTheta)/2 - (Iz*cPhi^2*cTheta)/2 - (Iy*cTheta*sPhi^2)/2 + (Iz*cTheta*sPhi^2)/2) + Psip*(Iz*cPhi^2*cTheta*sTheta - Ix*cTheta*sTheta + Iy*cTheta*sPhi^2*sTheta)) - Phip*(Thetap*(Iy*cPhi*sPhi - Iz*cPhi*sPhi) - Psip*((Ix*cTheta)/2 + (Iy*cPhi^2*cTheta)/2 - (Iz*cPhi^2*cTheta)/2 - (Iy*cTheta*sPhi^2)/2 + (Iz*cTheta*sPhi^2)/2)) - Phip*Thetap*(Iy*cPhi*sPhi - Iz*cPhi*sPhi);
            Psip*(Phip*(Iy*cPhi*cTheta^2*sPhi - Iz*cPhi*cTheta^2*sPhi) - Thetap*(Iz*cPhi^2*cTheta*sTheta - Ix*cTheta*sTheta + Iy*cTheta*sPhi^2*sTheta)) - Thetap*(Phip*((Ix*cTheta)/2 - (Iy*cPhi^2*cTheta)/2 + (Iz*cPhi^2*cTheta)/2 + (Iy*cTheta*sPhi^2)/2 - (Iz*cTheta*sPhi^2)/2) + Psip*(Iz*cPhi^2*cTheta*sTheta - Ix*cTheta*sTheta + Iy*cTheta*sPhi^2*sTheta) + Thetap*(Iy*cPhi*sPhi*sTheta - Iz*cPhi*sPhi*sTheta)) - Phip*(Thetap*((Ix*cTheta)/2 - (Iy*cPhi^2*cTheta)/2 + (Iz*cPhi^2*cTheta)/2 + (Iy*cTheta*sPhi^2)/2 - (Iz*cTheta*sPhi^2)/2) - Psip*(Iy*cPhi*cTheta^2*sPhi - Iz*cPhi*cTheta^2*sPhi))];

y = Cqp;