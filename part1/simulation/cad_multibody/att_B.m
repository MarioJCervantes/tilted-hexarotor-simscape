function y  = att_B(u)

q = u(1:3);      %Vector de posiciones
    Phi     = q(1);
    Theta   = q(2);
    Psi     = q(3);
    
    %% Operaciones con ángulos
    sPhi = sin(Phi);
    cPhi = cos(Phi);
    sPsi = sin(Psi);
    cPsi = cos(Psi);
    sTheta = sin(Theta);
    cTheta = cos(Theta);
    tTheta = tan(Theta);
    
    %% Traslación de xBody
    B11 = cPsi*cTheta;                      %VERIFICADO                       
    B12 = sPsi*cPhi;% + cPsi*sPhi*sTheta;   %SEMIVERIFICADO (Revisar signo)
    B13 = 0;%sPsi*sPhi;%+sPsi*sPhi + cPsi*cPhi*sTheta; %SEMIVIRIFICADO (Revisar signo)

    %% Traslación de yBody    
    B21 = -sPsi*cTheta;                     %VERIFICADO
    B22 = cPsi*cPhi;% + sPhi*sTheta*sPsi;   %SEMIVERIFICADO (Revisar signo)
    B23 = 0;%cPsi*sPhi;%-cPsi*sPhi + cPhi*sTheta*sPsi; %SEMIVIRIFICADO (Revisar signo)

    %% Traslación de zBody
    B31 = 0;%sTheta;       %VERIFICADO
    B32 = 0;%-cTheta*sPhi; %VERIFICADO
    B33 = cTheta*cPhi;  %VERIFICADO
    
    %% Rotación de Roll
    B44 = 1;
    B45 = 0;%sPhi * tTheta;
    B46 = 0;%cPhi * tTheta;
    
    %% Rotación de Pitch
    B54 = 0;
    B55 = 1;%cPhi;
    B56 = 0;%-sPhi;
    
    %% Rotación de Yaw
    B64 = 0;
    B65 = 0;%sPhi/cTheta;
    B66 = 1;%cPhi/cTheta;
    
    B = [B11, B12, B13,  0,   0,   0;
         B21, B22, B23,  0,   0,   0;
         B31, B32, B33,  0,   0,   0;
         0,    0,   0,  B44, B45, B46;
         0,    0,   0,  B54, B55, B56;
         0,    0,   0,  B64, B65, B66];
    
    y = B;
