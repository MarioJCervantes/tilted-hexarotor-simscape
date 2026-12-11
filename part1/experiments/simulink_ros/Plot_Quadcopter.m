clear all;
M = csvread('all_logs.csv',0,0);  %Log Quadcopter.

            % **** Cargar Datos ****
t = 1e-6 * (M(:,1) - M(1,1));     %Tiempo (s)

% ***** Orientation ***** %
q0 = M(:,12);
q1 = M(:,13);
q2 = M(:,14);
q3 = M(:,15);
refq0 = M(:,87);
refq1 = M(:,88);
refq2 = M(:,89);
refq3 = M(:,90);
quat = [q0 q1 q2 q3];
euler = quat2eul(quat,"ZYX");

roll = euler(:,3);
pitch = euler(:,2);
yaw = euler(:,1);

% ***** Tau **** %
troll = M(:,108);
tpitch = M(:,38);
tyaw = M(:,39);

% **** Plotting ****
figure('Name','Orientation');

%% Quaternions
subplot(4,1,1);
plot (t,q0,'-','LineWidth',1.0,'color','red');
hold on;
plot (t,q1,'-','LineWidth',0.5,'color','blue');
hold on;
plot (t,q2,'-','LineWidth',0.5,'color','black');
hold on;
plot (t,q3,'-','LineWidth',0.5,'color','green');
hold on;
    axis([0 45 -0.5 1.5]);
    title('Orientation','Interpreter','latex','Fontsize',24);
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    leg1 = legend({'q0','q1','q2','q3'},'Box','off','Location','best','orientation','horizontal');
    set(leg1,'Interpreter','latex','FontSize',16);
    ylabel('Quaternion','FontSize',16,'Interpreter','latex');
%% Roll
subplot(4,1,2);
plot (t,roll,'-','LineWidth',1.0,'color','blue');
axis([0 45 -0.25 0.25]);
hold on;
    %title('Roll','Interpreter','latex','Fontsize',20);
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    ylabel('$\phi$ (rad)','FontSize',16,'Interpreter','latex');
%% Pitch
subplot(4,1,3);
plot (t,pitch,'-','LineWidth',1.0,'color','blue');
axis([0 45 -0.25 0.25]);
hold on;
    %title('Pitch','Interpreter','latex','Fontsize',20);
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    ylabel('$\theta$ (rad)','FontSize',16,'Interpreter','latex');
%% Yaw
subplot(4,1,4);
plot (t,yaw,'-','LineWidth',1.0,'color','blue');
axis([0 45 -0.25 0.25]);
hold on;
    %title('Yaw','Interpreter','latex','Fontsize',20);
    set(gca,'FontSize',16,'TickLabelInterpreter','latex');
    ylabel('$\psi$ (rad)','FontSize',16,'Interpreter','latex');

xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
x0=100; y0=-100; width=1000; height=800;
set(gcf,'position',[x0,y0,width,height]);

%% TAU
figure('Name','Torques');
    % ****************************************************************** %
    subplot(3,1,1);     %Taux(0 a 100)
    plot (t,troll,'-','LineWidth',1,'color','blue');
    axis([0 45 -1.5 1.5]);
    ylabel('$\tau_\phi$ (Nm)','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',20,'TickLabelInterpreter','latex');
    % ****************************************************************** % 
    subplot(3,1,2);     %Tauy(0 a 100)
    plot (t,tpitch,'-','LineWidth',1,'color','blue');
    axis([0 45 -1.5 1.5]);
    ylabel('$\tau_\theta$ (Nm)','FontSize',20,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',20,'TickLabelInterpreter','latex');
    % ****************************************************************** %
    subplot(3,1,3);     %Tauz(0 a 100)
    plot (t,tyaw,'-','LineWidth',1,'color','blue');
    axis([0 45 -1.5 1.5]);
    ylabel('$\tau_\psi$ (Nm)','FontSize',20,'FontWeight','bold','Interpreter','latex');
    xlabel('Time (s)','FontSize',18,'FontWeight','bold','Interpreter','latex');
    set(gca,'FontSize',20,'TickLabelInterpreter','latex');

    x0=100; y0=-100; width2=1000; height2=800;
    set(gcf,'position',[x0,y0,width2,height2]);  