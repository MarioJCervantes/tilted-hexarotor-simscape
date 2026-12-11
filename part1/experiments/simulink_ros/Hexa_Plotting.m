%% Script for plotting the experiments on the Hexacopter platform

Time = SLTime;      % Select between N2Time or SLTime
TI = 0;             % Initial Time
TF = 40;            % Final Time
%% Indicate Mode (1-PD or 2-ASMC)
mode = 2;
%% Plotting options (1 = ON, 0 = OFF):
Hex3D =     0;      % Hexacopter 3D Trajectory.
PosAtt =    1;      % Hexacopter Position and Attitude.
EHGOPV =    0;      % EHGO Position and Velocity Estimations.
EHGOPE =    0;      % EHGO Perturbation and Error.
Payload =   1;      % Payload coordinates plots.
HexaVels =  0;      % Hexacopter velocities (Linear and angular).
Quat =      0;      % Hexacopter attitude in Quaternions.
PWMs =      0;      % PWMs signals of the motors.
Forces =    0;      % Forces and Torques produced by the controller.
ASMCpos =   0;      % POS ASMC Sliding Surface and Adaptive Gains.
ASMCatt =   0;      % ATT ASMC Sliding Surface and Adaptive Gains.
ASMCaDem =  0;      % ATT ASMC Demux.
VelFil =    0;      % Hexacopter Filtered Vel vs Vel Comparisson.
INFOexp =   0;      % Info about the experiment.

%% Experiment INFO
if (INFOexp == true && mode==2)
    figure('Name','Experiment Data');
    annotation('textbox', [0.3, 0.9, 0.1, 0.1],'EdgeColor','none', 'Interpreter', 'latex', 'String', ...
        "Hexacopter Experiment INFO");
    annotation('textbox', [0.2, 0.82, 0.1, 0.1], 'Interpreter', 'latex', 'String', ...
        "ASMC Parameters");
    annotation('textbox', [0, 0.75, 0.1, 0.1], 'EdgeColor','none','Interpreter', 'latex', 'String', ...
        "\textbf{X} ~~~ $\lambda$= " + ASMC_param(1) + ",~~$k_{1}$= " + ASMC_param(4) + ",~~$k_{min}$= " + ASMC_param(7) + ",~~$\mu$= " + ASMC_param(10) + ",~~$k_{2}$= " + ASMC_param(13));
    annotation('textbox', [0, 0.68, 0.1, 0.1], 'EdgeColor','none','Interpreter', 'latex', 'String', ...
        "\textbf{Y} ~~~ $\lambda$= " + ASMC_param(2) + ",~~$k_{1}$= " + ASMC_param(5) + ",~~$k_{min}$= " + ASMC_param(8) + ",~~$\mu$= " + ASMC_param(11) + ",~~$k_{2}$= " + ASMC_param(14));
    annotation('textbox', [0, 0.61, 0.1, 0.1], 'EdgeColor','none','Interpreter', 'latex', 'String', ...
        "\textbf{Z} ~~~ $\lambda$= " + ASMC_param(3) + ",~~$k_{1}$= " + ASMC_param(6) + ",~~$k_{min}$= " + ASMC_param(9) + ",~~$\mu$= " + ASMC_param(12) + ",~~$k_{2}$= " + ASMC_param(15));
    annotation('textbox', [0, 0.54, 0.1, 0.1], 'EdgeColor','none','Interpreter', 'latex', 'String', ...
        "$\mathbf{\phi}$ ~~~ $\lambda$= " + ASMC_paramAtt(1) + ",~~$k_{1}$= " + ASMC_paramAtt(4) + ",~~$k_{min}$= " + ASMC_paramAtt(7) + ",~~$\mu$= " + ASMC_paramAtt(10) + ",~~$k_{2}$= " + ASMC_paramAtt(13));
    annotation('textbox', [0, 0.47, 0.1, 0.1], 'EdgeColor','none','Interpreter', 'latex', 'String', ...
        "$\mathbf{\theta}$ ~~~ $\lambda$= " + ASMC_paramAtt(2) + ",~~$k_{1}$= " + ASMC_paramAtt(5) + ",~~$k_{min}$= " + ASMC_paramAtt(8) + ",~~$\mu$= " + ASMC_paramAtt(11) + ",~~$k_{2}$= " + ASMC_paramAtt(14));
    annotation('textbox', [0, 0.40, 0.1, 0.1], 'EdgeColor','none','Interpreter', 'latex', 'String', ...
        "$\mathbf{\psi}$ ~~~ $\lambda$= " + ASMC_paramAtt(3) + ",~~$k_{1}$= " + ASMC_paramAtt(6) + ",~~$k_{min}$= " + ASMC_paramAtt(9) + ",~~$\mu$= " + ASMC_paramAtt(12) + ",~~$k_{2}$= " + ASMC_paramAtt(15));
end
%% Hexacopter filter of velocity
if (VelFil == true)
    figure('Name','Velocities filtering comparisson');
    subplot(3,2,1);
    % ---------------------------     dotX    ----------------------------%
    title('Position','Interpreter','latex','Fontsize',16);
    plot (Time,Vel(:,1),'-','LineWidth',1,'color','black');
    axis([TI TF -1.5 1.5]); grid on;
    ylabel('$Filt_{\dot{X}}$ (m/s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------     dotY    ----------------------------%
    subplot(3,2,3);
    title('Position','Interpreter','latex','Fontsize',16);
    plot (Time,Vel(:,2),'-','LineWidth',1,'color','black');
    axis([TI TF -1.5 1.5]); grid on;
    ylabel('$Filt_{\dot{Y}}$ (m/s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------     dotZ    --------------------------- %
    subplot(3,2,5);
    title('Position','Interpreter','latex','Fontsize',16);
    plot (Time,Vel(:,3),'-','LineWidth',1,'color','black');
    axis([TI TF -1.5 1.5]); grid on;
    ylabel('$Filt_{\dot{Z}}$ (m/s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    % ---------------------------     MdotX    ----------------------------%
    subplot(3,2,2);
    title('Position','Interpreter','latex','Fontsize',16);
    plot (Time,Mat_vel(:,1),'-','LineWidth',1,'color','black');
    axis([TI TF -1.5 1.5]); grid on;
    ylabel('$\dot{X}$ (m/s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------     MdotY    ----------------------------%
    subplot(3,2,4);
    title('Position','Interpreter','latex','Fontsize',16);
    plot (Time,Mat_vel(:,2),'-','LineWidth',1,'color','black');
    axis([TI TF -1.5 1.5]); grid on;
    ylabel('$\dot{Y}$ (m/s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------     MdotZ    --------------------------- %
    subplot(3,2,6);
    title('Position','Interpreter','latex','Fontsize',16);
    plot (Time,Mat_vel(:,3),'-','LineWidth',1,'color','black');
    axis([TI TF -1.5 1.5]); grid on;
    ylabel('$\dot{Z}$ (m/s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');

    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    x0=300; y0=50; width=900; height=700;
    set(gcf,'position',[x0,y0,width,height]);
end
%% ASMC Attitude Desglosado
if (ASMCaDem == true)
    figure('Name','ASMC Attitude Demux');
    % ---------------------------    Roll    ------------------------------ %
    subplot(3,2,1);
    plot (Time,ASMCattDemux(:,1),'-','LineWidth',0.5,'color','black');grid on;
    hold on;
    plot (Time,ASMCattDemux(:,4),'-','LineWidth',0.5,'color','blue');grid on;
    hold on;
    plot (Time,ASMCattDemux(:,7),'-','LineWidth',0.5,'color','red');grid on;
    axis([TI TF -5 5]);
    title('ASMC Att Demux','Interpreter','latex','Fontsize',20);
    leg1 = legend({'$\lambda(\dot{\phi})$','$C(\dot{\phi})$','$u_{\phi aux}$'},'Box','off','Location','best','orientation','horizontal');
    set(leg1,'Interpreter','latex','FontSize',16);
    ylabel('$\tau_{\phi}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    Ty    ------------------------------ %
    subplot(3,2,3);
    plot (Time,ASMCattDemux(:,2),'-','LineWidth',0.5,'color','black');grid on;
    hold on;
    plot (Time,ASMCattDemux(:,5),'-','LineWidth',0.5,'color','blue');grid on;
    hold on;
    plot (Time,ASMCattDemux(:,8),'-','LineWidth',0.5,'color','red');grid on;
    axis([TI TF -5 5]);
    leg1 = legend({'$\lambda(\dot{\theta})$','$C(\dot{\theta})$','$u_{\theta aux}$'},'Box','off','Location','best','orientation','horizontal');
    set(leg1,'Interpreter','latex','FontSize',16);
    ylabel('$\tau_{\theta}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    Tz    ------------------------------ %
    subplot(3,2,5);
    plot (Time,ASMCattDemux(:,3),'-','LineWidth',0.5,'color','black');grid on;
    hold on;
    plot (Time,ASMCattDemux(:,6),'-','LineWidth',0.5,'color','blue');grid on;
    hold on;
    plot (Time,ASMCattDemux(:,9),'-','LineWidth',0.5,'color','red');grid on;
    axis([TI TF -5 5]);
    leg1 = legend({'$\lambda(\dot{\psi})$','$C(\dot{\psi})$','$u_{\psi aux}$'},'Box','off','Location','best','orientation','horizontal');
    set(leg1,'Interpreter','latex','FontSize',16);
    ylabel('$\tau_{\psi}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    tRoll    ------------------------------ %
    subplot(3,2,2);
    plot (Time,Torques(:,4),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF -1.5 1.5]);
    title('ASMC Att Total','Interpreter','latex','Fontsize',20);
    ylabel('$\tau_{\phi}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    tPitch    ------------------------------ %
    subplot(3,2,4);
    plot (Time,Torques(:,5),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF -1.5 1.5]);
    ylabel('$\tau_{\theta}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    tYaw    ------------------------------ %
    subplot(3,2,6);
    plot (Time,Torques(:,6),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF -1.50 1.5]);
    ylabel('$\tau_{\psi}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    x0=300; y0=50; width2=900; height2=700;
    set(gcf,'position',[x0,y0,width2,height2]);
end
%% ASMC DATA ATTITUDE
if (ASMCatt == true)
    figure('Name','ASMC Attitude Forces and Adaptations');
    % ---------------------------   SigmaRoll    ------------------------------ %
    subplot(3,2,1);
    plot (Time,ASMC_data(:,7),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF -1 1]);
    title('Attitude Sliding Surfaces','Interpreter','latex','Fontsize',16);
    ylabel('$\sigma_{\phi}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------   SigmaPitch    ------------------------------ %
    subplot(3,2,3);
    plot (Time,ASMC_data(:,8),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF -1 1]);
    ylabel('$\sigma_{\theta}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------   SigmaYaw    ------------------------------ %
    subplot(3,2,5);
    plot (Time,ASMC_data(:,9),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF -1 1]);
    ylabel('$\sigma_{\psi}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    Ad_K Roll    ------------------------------ %
    subplot(3,2,2);
    plot (Time,ASMC_data(:,10),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF 0 0.1]);
    title('Attitude Adaptive Gains','Interpreter','latex','Fontsize',16);
    ylabel('$K_{\phi}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    Ad_K Pitch    ------------------------------ %
    subplot(3,2,4);
    plot (Time,ASMC_data(:,11),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF 0 0.1]);
    ylabel('$K_{\theta}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    Ad_K Yaw   ------------------------------ %
    subplot(3,2,6);
    plot (Time,ASMC_data(:,12),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF 0 .5]);
    ylabel('$K_{\psi}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    x0=300; y0=50; width2=900; height2=700;
    set(gcf,'position',[x0,y0,width2,height2]);
end
%% ASMC DATA POSICION
if (ASMCpos == true)
    figure('Name','ASMC Position');
    % ---------------------------   Sigmax    ------------------------------ %
    subplot(3,2,1);
    plot (Time,ASMC_data(:,1),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF -1 1]);
    title('Position Sliding surfaces','Interpreter','latex','Fontsize',16);
    ylabel('$\sigma_{x}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------   Sigma_y    ------------------------------ %
    subplot(3,2,3);
    plot (Time,ASMC_data(:,2),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF -1 1]);
    ylabel('$\sigma_{y}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------   Sigma_z    ------------------------------ %
    subplot(3,2,5);
    plot (Time,ASMC_data(:,3),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF -5 5]);
    ylabel('$\sigma_{z}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    Ad_K X    ------------------------------ %
    subplot(3,2,2);
    plot (Time,ASMC_data(:,4),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF 0 2]);
    title('Position Adaptive Gains','Interpreter','latex','Fontsize',16);
    ylabel('$K_{x}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    Ad_K Y    ------------------------------ %
    subplot(3,2,4);
    plot (Time,ASMC_data(:,5),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF 0 2]);
    ylabel('$K_{y}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    Ad_K Z   ------------------------------ %
    subplot(3,2,6);
    plot (Time,ASMC_data(:,6),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF 0 5]);
    ylabel('$K_{z}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    x0=300; y0=50; width2=900; height2=700;
    set(gcf,'position',[x0,y0,width2,height2]);
end
%% CONTROLLER FORCES
if (Forces == true)
    figure('Name','Controller Outputs');
    % ---------------------------    Tx    ------------------------------ %
    subplot(3,2,1);
    plot (Time,Torques(:,1),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF -5 5]);
    title('Forces','Interpreter','latex','Fontsize',20);
    ylabel('$F_{x}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    Ty    ------------------------------ %
    subplot(3,2,3);
    plot (Time,Torques(:,2),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF -5 5]);
    ylabel('$F_{y}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    Tz    ------------------------------ %
    subplot(3,2,5);
    plot (Time,Torques(:,3),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF 20 60]);
    ylabel('$F_{z}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    tRoll    ------------------------------ %
    subplot(3,2,2);
    plot (Time,Torques(:,4)-0.08,'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF -1.5 1.5]);
    title('Torques','Interpreter','latex','Fontsize',20);
    ylabel('$\tau_{\phi}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    tPitch    ------------------------------ %
    subplot(3,2,4);
    plot (Time,Torques(:,5)+0.1,'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF -1.5 1.5]);
    ylabel('$\tau_{\theta}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    tYaw    ------------------------------ %
    subplot(3,2,6);
    plot (Time,Torques(:,6),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF -1.50 1.5]);
    ylabel('$\tau_{\psi}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    x0=300; y0=50; width2=900; height2=700;
    set(gcf,'position',[x0,y0,width2,height2]);
end
%% MOTOR PWM signals
if (PWMs == true)
    figure('Name','Motors PWM signals');
    % ---------------------------    M1    ------------------------------ %
    subplot(3,2,1);
    plot (Time,PWM(:,1),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF 1000 2000]);
    ylabel('$PWM_{1}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    M2    ------------------------------ %
    subplot(3,2,3);
    plot (Time,PWM(:,2),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF 1000 2000]);
    ylabel('$PWM_{2}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    M3    ------------------------------ %
    subplot(3,2,5);
    plot (Time,PWM(:,3),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF 1000 2000]);
    ylabel('$PWM_{3}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    M4    ------------------------------ %
    subplot(3,2,2);
    plot (Time,PWM(:,4),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF 1000 2000]);
    ylabel('$PWM_{4}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    M5    ------------------------------ %
    subplot(3,2,4);
    plot (Time,PWM(:,5),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF 1000 2000]);
    ylabel('$PWM_{5}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------    M6    ------------------------------ %
    subplot(3,2,6);
    plot (Time,PWM(:,6),'-','LineWidth',0.5,'color','black');grid on;
    axis([TI TF 1000 2000]);
    title('PWM','Interpreter','latex','Fontsize',20);
    ylabel('$PWM_{6}$','FontSize',20,'FontWeight','bold','Interpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');

    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    x0=300; y0=50; width2=900; height2=700;
    set(gcf,'position',[x0,y0,width2,height2]);
end
%% Hexacopter orientation
if (Quat == true)
    % --------------------------- QUATERNION ---------------------------- %
    figure('Name','Orientation');
    subplot(4,1,1);
    plot (Time,Q_Hex(:,1),'-','LineWidth',1.0,'color','red');
    hold on; 
    plot (Time,Q_Hex(:,2),'-','LineWidth',0.5,'color','blue');
    hold on;
    plot (Time,Q_Hex(:,3),'-','LineWidth',0.5,'color','black');
    hold on;
    plot (Time,Q_Hex(:,4),'-','LineWidth',0.5,'color','green');
    hold on; grid on;
    axis([TI TF -1.0 1.0]);
    title('Orientation','Interpreter','latex','Fontsize',24);
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    leg1 = legend({'q0','q1','q2','q3'},'Box','off','Location','best','orientation','horizontal');
    set(leg1,'Interpreter','latex','FontSize',16);
    ylabel('Quaternion','FontSize',16,'Interpreter','latex');
    % ---------------------------    ROLL    ---------------------------- %
    subplot(4,1,2);
    plot (Time,Hex(:,6)*180/pi,'-','LineWidth',1.0,'color','blue');
    axis([TI TF -15 15]);
    hold on; grid on;
    %title('Roll','Interpreter','latex','Fontsize',20);
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    ylabel('$\phi$ (deg)','FontSize',16,'Interpreter','latex');
    % ----------------------------   PITCH    --------------------------- %
    subplot(4,1,3);
    plot (Time, Hex(:,5)*180/pi,'-','LineWidth',1.0,'color','blue');
    axis([TI TF -15 15]);
    hold on; grid on;
    %title('Pitch','Interpreter','latex','Fontsize',20);
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    ylabel('$\theta$ (deg)','FontSize',16,'Interpreter','latex');
    % ----------------------------    YAW    ---------------------------- %
    subplot(4,1,4);
    plot (Time,(Hex(:,4) - Hex(1,4))*180/pi,'-','LineWidth',1.0,'color','blue');
    axis([TI TF -45 45]);
    hold on; grid on;
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    ylabel('$\psi$ (deg)','FontSize',16,'Interpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    x0=300; y0=50; width=900; height=700;
    set(gcf,'position',[x0,y0,width,height]);
end
%% Hexacopter velocity
if (HexaVels == true)
    figure('Name','Velocity');
    subplot(3,2,1);
    % ---------------------------     dotX    ----------------------------%
    plot (Time,Vel(:,1),'-','LineWidth',1,'color','black');
    axis([TI TF -1.5 1.5]); grid on;
    title('Velocity','Interpreter','latex','Fontsize',16);
    ylabel('$\dot{X}$ (m/s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------     dotY    ----------------------------%
    subplot(3,2,3);
    plot (Time,Vel(:,2),'-','LineWidth',1,'color','black');
    axis([TI TF -1.5 1.5]); grid on;
    ylabel('$\dot{Y}$ (m/s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------     dotZ    --------------------------- %
    subplot(3,2,5);
    plot (Time,Vel(:,3),'-','LineWidth',1,'color','black');
    axis([TI TF -1.5 1.5]); grid on;
    ylabel('$\dot{Z}$ (m/s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    % ------------------------    dotROLL    ---------------------------- %
    subplot(3,2,2);
    plot (Time,Vel(:,6),'-','LineWidth',1.0,'color','blue');
    axis([TI TF -1.5 1.5]); grid on;
    title('Angular velocity','Interpreter','latex','Fontsize',16);
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    ylabel('$\dot{\phi}$ (rad/s)','FontSize',16,'Interpreter','latex');
    % -------------------------   dotPITCH    --------------------------- % 
    subplot(3,2,4);
    plot (Time,Vel(:,5),'-','LineWidth',1.0,'color','blue');
    axis([TI TF -1.5 1.5]); grid on;
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    ylabel('$\dot{\theta}$ (rad/s)','FontSize',16,'Interpreter','latex');
    % -------------------------    dotYAW    ---------------------------- %
    subplot(3,2,6);
    plot (Time,Vel(:,4),'-','LineWidth',1.0,'color','blue');
    axis([TI TF -1.5 1.5]); grid on;
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    ylabel('$\dot{\psi}$ (rad/s)','FontSize',16,'Interpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    x0=300; y0=50; width=900; height=700;
    set(gcf,'position',[x0,y0,width,height]);
end
%% Payload trayectory
if (Payload == true)
    figure('Name','Payload');
    subplot(3,1,1);
    % ---------------------------   payX    -------------------------------%
    title('Payload Position','Interpreter','latex','Fontsize',16);
    plot (Time,payload(:,1)-Hex(:,1),'-','LineWidth',1,'color','black');
    axis([TI TF -1 1]); grid on;
    ylabel('$PAY_X$ (m)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------   pay_Y    ------------------------------%
    subplot(3,1,2);
    title('Position','Interpreter','latex','Fontsize',16);
    plot (Time,payload(:,2)-Hex(:,2),'-','LineWidth',1,'color','black');
    axis([TI TF -1 1]); grid on;
    ylabel('$PAY_Y$ (m)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------- pay_Z    ------------------------------ %
    subplot(3,1,3);
    title('Position','Interpreter','latex','Fontsize',16);
    plot (Time,payload(:,3)-Hex(:,3),'-','LineWidth',1,'color','black');
    axis([TI TF -1.5 0]); grid on;
    ylabel('$PAY_Z$ (m)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    x0=300; y0=50; width=900; height=700;
    set(gcf,'position',[x0,y0,width,height]);
end
%% EHGO Errors
if (EHGOPE == true)
    figure('Name','EHGO Perturbation Estimation and Estimation error');
    subplot(3,2,1);
    % ---------------------  Estimated Pert X  ---------------------------%
    plot (Time,-EHGO(:,7),'-','LineWidth',1,'color','black');
    axis([TI TF -5 5]); grid on;
    title('Perturbation estimation','Interpreter','latex','Fontsize',16);
    ylabel('$P_{X}$ (N)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------- Estimated Pert Y  ---------------------------%
    subplot(3,2,3);
    plot (Time,-EHGO(:,8),'-','LineWidth',1,'color','black');
    axis([TI TF -5 5]); grid on;
    ylabel('$P_{Y}$ (N)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ----------------------- Estimated Pert Z  --------------------------%
    subplot(3,2,5);
    plot (Time,EHGO(:,9),'-','LineWidth',1,'color','black');
    axis([TI TF -5 5]); grid on;
    ylabel('$P_{Z}$ (N)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    % -------------------------  Est Error X  --------------------------- %
    subplot(3,2,2);
    plot (Time,EHGO(:,10),'-','LineWidth',1.0,'color','blue');
    axis([TI TF -0.1 0.1]); grid on;
    title('Estimation error','Interpreter','latex','Fontsize',16);
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    ylabel('$e_{\hat{{X}}}$ (m)','FontSize',16,'Interpreter','latex');
    % -------------------------  Est Error Y  -------------------------- % 
    subplot(3,2,4);
    plot (Time,EHGO(:,11),'-','LineWidth',1.0,'color','blue');
    axis([TI TF -0.1 0.1]); grid on;
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    ylabel('$e_{\hat{{Y}}}$ (m)','FontSize',16,'Interpreter','latex');
    % -------------------------  Est Error Z  -------------------------- %
    subplot(3,2,6);
    plot (Time,EHGO(:,12),'-','LineWidth',1.0,'color','blue');
    axis([TI TF -0.1 0.1]); grid on;
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    ylabel('$e_{\hat{{Z}}}$ (m)','FontSize',16,'Interpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    x0=300; y0=50; width=900; height=700;
    set(gcf,'position',[x0,y0,width,height]);
    end
%% Extended High-Gain Observer
if (EHGOPV == true)
    figure('Name','EHGO Position and Velocity Estimation');
    subplot(3,2,1);
    % --------------------------  Estimated X  ---------------------------%
    plot (Time,EHGO(:,1),'-','LineWidth',1,'color','black');
    hold on;
    plot (Time,Hex(:,1),'--','LineWidth',1,'color','red');
    axis([TI TF -2.5 2.5]); grid on;
    title('Hex Pos Estimation','Interpreter','latex','Fontsize',16);
    leg1 = legend({'EHGO','Hexa'},'Box','off','Location','northwest','orientation','vertical');
    set(leg1,'Interpreter','latex','FontSize',14);
    ylabel('$\hat{X}$ (m)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------  Estimated Y  --------------------------%
    subplot(3,2,3);
    plot (Time,EHGO(:,2),'-','LineWidth',1,'color','black');
    hold on;
    plot (Time,Hex(:,2),'--','LineWidth',1,'color','red');
    axis([TI TF -2.5 2.5]); grid on;
    leg1 = legend({'EHGO','Hexa'},'Box','off','Location','northwest','orientation','vertical');
    set(leg1,'Interpreter','latex','FontSize',14);
    ylabel('$\hat{Y}$ (m)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % --------------------------  Estimated Z  -------------------------- %
    subplot(3,2,5);
    plot (Time,EHGO(:,3),'-','LineWidth',1,'color','black');
    hold on;
    plot (Time,Hex(:,3),'--','LineWidth',1,'color','red');
    axis([TI TF 0 2.5]); grid on;
    leg1 = legend({'EHGO','Hexa'},'Box','off','Location','northwest','orientation','vertical');
    set(leg1,'Interpreter','latex','FontSize',14);
    ylabel('$\hat{Z}$ (m)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    % -------------------------  Estimated Xp  --------------------------- %
    subplot(3,2,2);
    plot (Time,EHGO(:,4),'-','LineWidth',1.0,'color','blue');
    hold on;
    plot (Time,Vel(:,1),'-','LineWidth',1,'color','red');
    axis([TI TF -1.5 1.5]); grid on;
    title('Hex Vel Estimation','Interpreter','latex','Fontsize',16);
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    leg1 = legend({'EHGO','Hexa'},'Box','off','Location','northwest','orientation','vertical');
    set(leg1,'Interpreter','latex','FontSize',14);
    ylabel('$\hat{\dot{X}}$ (m/s)','FontSize',16,'Interpreter','latex');
    % -------------------------  Estimated Yp  -------------------------- % 
    subplot(3,2,4);
    plot (Time,EHGO(:,5),'-','LineWidth',1.0,'color','blue');
    hold on;
    plot (Time,Vel(:,2),'-','LineWidth',1,'color','red');
    axis([TI TF -1.5 1.5]); grid on;
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    leg1 = legend({'EHGO','Hexa'},'Box','off','Location','northwest','orientation','vertical');
    set(leg1,'Interpreter','latex','FontSize',14);
    ylabel('$\hat{\dot{Y}}$ (m/s)','FontSize',16,'Interpreter','latex');
    % -------------------------  Estimated Zp  -------------------------- %
    subplot(3,2,6);
    plot (Time,EHGO(:,6),'-','LineWidth',1.0,'color','blue');
    hold on;
    plot (Time,Vel(:,3),'-','LineWidth',1,'color','red');
    axis([TI TF -1.5 1.5]); grid on;
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    leg1 = legend({'EHGO','Hexa'},'Box','off','Location','best','orientation','vertical');
    set(leg1,'Interpreter','latex','FontSize',14);
    ylabel('$\hat{\dot{Z}}$ (m/s)','FontSize',16,'Interpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    x0=300; y0=50; width=900; height=700;
    set(gcf,'position',[x0,y0,width,height]);
    end
%% Hexacopter trayectory
if (PosAtt == true)
    figure('Name','PosAtt');
    subplot(3,2,1);
    % ---------------------------     X    -------------------------------%
    plot (Time,Ref(:,1)-0*EHGO(:,7)*0.3,':','LineWidth',2,'color','red');
    hold on;
    plot (Time,Hex(:,1),'-','LineWidth',1,'color','black');
    axis([TI TF -1.5 1.5]); grid on;
    title('Position','Interpreter','latex','Fontsize',16);
    ylabel('X (m)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------     Y    ------------------------------%
    subplot(3,2,3);
    plot (Time,Ref(:,2)-0*EHGO(:,8)*0.3,':','LineWidth',2,'color','red');
    hold on;
    plot (Time,Hex(:,2),'-','LineWidth',1,'color','black');
    axis([TI TF -1.5 1.5]); grid on;
    ylabel('Y (m)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    % ---------------------------     Z    ------------------------------ %
    subplot(3,2,5);
    plot (Time,Ref(:,3),':','LineWidth',2,'color','red');
    hold on;
    plot (Time,Hex(:,3),'-','LineWidth',1,'color','black');
    axis([TI TF 0 2.0]); grid on;
    ylabel('Z (m)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    % ---------------------------    ROLL    ---------------------------- %
    subplot(3,2,2);
    plot (Time,(Ref(:,4))*180/pi,':','LineWidth',2,'color','red'); %Offset Roll
    hold on;
    plot (Time,(Hex(:,6))*(180/pi),'-','LineWidth',1.0,'color','blue');
    axis([TI TF -25 25]); grid on;
    title('Attitude','Interpreter','latex','Fontsize',16);
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    ylabel('$\phi$ (deg)','FontSize',16,'Interpreter','latex');
    % ----------------------------   PITCH    --------------------------- % 
    subplot(3,2,4);
    plot (Time,Ref(:,5)*180/pi,':','LineWidth',2,'color','red'); %Offset Pitch
    hold on;
    plot (Time,(Hex(:,5))*(180/pi),'-','LineWidth',1.0,'color','blue');
    axis([TI TF -25 25]); grid on;
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    ylabel('$\theta$ (deg)','FontSize',16,'Interpreter','latex');
    % ----------------------------    YAW    ---------------------------- %
    subplot(3,2,6);
    plot (Time,wrapTo2Pi((Ref(:,6)-Hex(1,4)))*180/pi,':','LineWidth',2,'color','red');
    hold on;
    plot (Time,((Hex(:,4)-Hex(1,4)))*180/pi,'-','LineWidth',1.0,'color','blue');
    axis([TI TF -90 90]); grid on;
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    ylabel('$\psi$ (deg)','FontSize',16,'Interpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    x0=300; y0=50; width=900; height=700;
    set(gcf,'position',[x0,y0,width,height]);
end
%% Hexacopter trayectory 3D
if (Hex3D == true)
    figure('Name','TrajectoryEHGO');
    plot3 (Ref(:,1)-0*EHGO(:,7)*0.3,Ref(:,2)-0*EHGO(:,8)*0.3,Ref(:,3),'--','LineWidth',2,'color','red');
    hold on;
    plot3 (Hex(:,1),Hex(:,2),Hex(:,3),'-','LineWidth',2,'color','blue');
    hold on;
    axis([-2.5 2.5 -1.5 2.5 -0.1 2.0]);
    view(45,25)
    grid on;
    title('Hexacopter Trajectory','Interpreter','latex','Fontsize',24);
    set(gca,'FontSize',20,'TickLabelInterpreter','latex');
    leg1 = legend({'Ref-Hexa','Hexa'},'Box','off','Location','east','orientation','vertical');
    set(leg1,'Interpreter','latex','FontSize',24);
    x0=300; y0=50; width=900; height=700;
    set(gcf,'position',[x0,y0,width,height]);
    xlabel('X (m)','FontSize',20,'FontWeight','bold','Interpreter','latex');
    ylabel('Y (m)','FontSize',20,'FontWeight','bold','Interpreter','latex');
    zlabel('Z (m)','FontSize',20,'FontWeight','bold','Interpreter','latex');
end
