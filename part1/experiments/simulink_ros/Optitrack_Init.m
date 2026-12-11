function y = Optitrack_Init(u)
if u == 0
  addpath('C:\NatNet_SDK_4.0\NatNetSDK\Samples\Matlab');
  dllPath = fullfile('C:','NatNet_SDK_4.0','NatNetSDK','lib','x64','NatNetML.dll');
  assemblyInfo = NET.addAssembly(dllPath);
  natnetclient = natnet;

 natnetclient.HostIP ='192.168.1.10';        %% IP de PC Optitrack
 natnetclient.ClientIP ='192.168.1.20';     %% IP de Laptop Jorge
 natnetclient.ConnectionType ='Multicast';
 natnetclient.connect;
end
y = 1;
