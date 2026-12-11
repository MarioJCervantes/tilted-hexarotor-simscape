%  syms B11 B12 B13 B21 B22 B23 B31 B32 B33 B44 B45 B46 B54 B55 B56 B64 B65 B66;
%  syms F1 F2 F3 F4 F5 F6;

    Phi     = -0.35;
    Theta   = 0;
    Psi     = 0;

    F1 = 0;     %X
    F2 = 0;     %Y
    F3 = 20.29;    %Z

    F4 = 0;
    F5 = 0;
    F6 = 0;
% 
    sPhi = sin(Phi);
    cPhi = cos(Phi);
    sPsi = sin(Psi);
    cPsi = cos(Psi);
    sTheta = sin(Theta);
    cTheta = cos(Theta);
    tTheta = tan(Theta);
    
    %% Ya quedó las fuerzas en dirección de xBody
    B11 = 1;%cPsi*cTheta;                        % Ojo, corregir!!
    B12 = 0;%-cPsi*sPhi*sTheta + cPhi*sPsi;      % Revisar signo
    B13 = 0;%cPhi*cPsi*sTheta + sPhi*sPsi;
    
    %% Ya quedó las fuerzas en dirección de yBody
    B21 = 0;%-cTheta*sPsi                      % Ojo, corregir signo
    B22 = sPhi*sTheta*sPsi + cPhi*cPsi
    B23 = 0;%cPhi*sTheta*sPsi + cPsi*sPhi     % Ojo, corregir!!
    
    %% Ya quedó las fuerzas en dirección de zBody
    B31 = 0;%-sTheta;
    B32 = 1;%cTheta*sPhi;                        % Ojo, corregir!!
    B33 = cTheta*cPhi;
    
    %% Hay que revisar la matriz de rotación angular
    B44 = 1;
    B45 = 0;%sPhi * tTheta;
    B46 = 0;%cPhi * tTheta;
    B54 = 0;
    B55 = 1;%cPhi;
    B56 = 0;%-sPhi;
    B64 = 0;
    B65 = 0;%sPhi/cTheta;
    B66 = 1;%cPhi/cTheta;

    B = [B11, B12, B13,  0,   0,   0;
         B21, B22, B23,  0,   0,   0;
         B31, B32, B33,  0,   0,   0;
         0,    0,   0,  B44, B45, B46;
         0,    0,   0,  B54, B55, B56;
         0,    0,   0,  B64, B65, B66];

    FM = [F1; F2; F3; F4; F5; F6];

Body_Forces = B * FM