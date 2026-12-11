#include "ros/ros.h"
#include "my_services/my_service.h"

bool addition(my_services::my_service::Request &req, my_services::my_service::Response &res)

{
res.result  = req.a + req.b;
ROS_INFO("%d", res.result);
return true;

}

int main(int argc, char **argv)
{
	ros::init(argc,argv, "service_server");
ros::NodeHandle nh;
ros::ServiceServer service_server = nh.advertiseService("my_service",addition);
ROS_INFO("all good");
ros::spin();
return 0;
}
