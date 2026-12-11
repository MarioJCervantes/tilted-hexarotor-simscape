	natnetclient = natnet;
    natnetclient.HostIP = '192.168.1.10';
	natnetclient.ClientIP = '192.168.1.20';
	natnetclient.ConnectionType = 'Multicast';
	natnetclient.connect;
	if ( natnetclient.IsConnected == 0 )
        on = 0;
        return;
	end
    
    data = natnetclient.getFrame; % method to get current frame
    Frame = data.iFrame;
    Time  = data.fTimestamp;
    x_act = data.RigidBodies(3).x;
    y_act = data.RigidBodies(3).y;
    z_act = data.RigidBodies(3).z;
    
    
    
    
    %     frame_act = data.iFrame
%     t_act = data.fTimestamp
% 
%     x_act = data.RigidBody(3).x
%     y_act = data.RigidBody(3).y
%     z_act = data.RigidBody(3).z
%    
%     natnetclient.disconnect;