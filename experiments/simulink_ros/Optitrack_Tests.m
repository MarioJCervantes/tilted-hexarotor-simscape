function y = Optitrack_Tests(u)
if (u==0)
    natnetclient = natnet;
    natnetclient.HostIP ='192.168.1.10';        %% IP de PC Optitrack
    natnetclient.ClientIP ='192.168.1.20';     %% IP de Laptop Jorge
    natnetclient.ConnectionType ='Multicast';
    natnetclient.connect;
end
    data = natnetclient.getFrame
%     x = data.RigidBodies(3).x;
%     y = data.RigidBodies(3).y;
%     z = data.RigidBodies(3).z;
y =1;

