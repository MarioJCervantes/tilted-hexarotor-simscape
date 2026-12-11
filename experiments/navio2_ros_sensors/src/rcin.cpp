#include "Common/MPU9250.h"
#include "Navio2/LSM9DS1.h"
#include <ros/ros.h>
#include <geometry_msgs/PoseStamped.h>
#include <mavros_msgs/CommandBool.h>
#include <mavros_msgs/SetMode.h>
#include <mavros_msgs/State.h>
#include <Common/Util.h>
#include <sensor_msgs/Imu.h>
#include <std_msgs/Int16MultiArray.h>
#include <sensor_msgs/MagneticField.h>
#include <mavros_msgs/RCIn.h>
#include <unistd.h>
#include <memory>
#include <cstdio>
#include <Navio2/RCInput_Navio2.h>

std::unique_ptr <RCInput> get_rcin()
{
  
        auto ptr = std::unique_ptr <RCInput>{ new RCInput_Navio2() };
        return ptr;


}
std::unique_ptr <InertialSensor> get_inertial_sensor( std::string sensor_name)
{

/*    if (sensor_name == "mpu") {
        printf("Selected: MPU9250\n");
        auto ptr = std::unique_ptr <InertialSensor>{ new MPU9250() };
        return ptr;
    }
    else if (sensor_name == "lsm") {
  */      printf("Selected: LSM9DS1\n");
        auto ptr = std::unique_ptr <InertialSensor>{ new LSM9DS1() };
        return ptr;
//    }
  //  else {
    //    return NULL;
    //}
}


float ax, ay, az;
    float gx, gy, gz;
    float mx, my, mz;
auto sensor = get_inertial_sensor("lsm");
auto rcin = get_rcin();
ros::Publisher al_rcin_pub_;
//ros::Publisher al_mag_pub_;
int16_t period[8];
  
void rceur(const ros::TimerEvent&)
{
	
	
	
mavros_msgs::RCIn rcin_msg_;
		//std_msgs::Int16MultiArray rcin_msg_;
sensor_msgs::MagneticField mag_msg_;
  sensor_msgs::Imu imu_msg_;

    ros::Time current_time = ros::Time::now();
// sensor->update();
        // sensor->read_accelerometer(&ax, &ay, &az);
        // sensor->read_gyroscope(&gx, &gy, &gz);
        // sensor->read_magnetometer(&mx, &my, &mz);
    imu_msg_.header.stamp = current_time;
	
	for(/*initialisation*/ int i=0; /*condition*/ i<=7; /*incr?mentation*/ ++i)
{ rcin_msg_.channels.push_back(rcin->read(i));
    }
//rcin_msg_.data = period;
    
    // imu_msg_.angular_velocity.y = gy;
    // imu_msg_.angular_velocity.z = gz;
    // imu_msg_.linear_acceleration.x = ax;
    // imu_msg_.linear_acceleration.y = ay;
    // imu_msg_.linear_acceleration.z = az;
    al_rcin_pub_.publish(rcin_msg_);

   /*  mag_msg_.header.stamp = current_time;
    mag_msg_.magnetic_field.x = mx;
    mag_msg_.magnetic_field.y = my;
    mag_msg_.magnetic_field.z = mz;
    al_mag_pub_.publish(mag_msg_); */
	


}


int main(int argc, char *argv[])
{

    if (check_apm()) {
        return 1;
    }
//auto sensor_name = "lsm";
//auto sensor = get_inertial_sensor(sensor_name);
// sensor;
// sensor->probe();
// sensor->initialize();


    rcin->initialize();

ros::init(argc,argv, "node_rcin");
ros::NodeHandle nh;



//ros::Subscriber sub = nh.subscribe("topic_led",-1, ledeur);     //ledeur n'avait pas de me$
 //al_rcin_pub_ = nh.advertise<std_msgs::Int16MultiArray>("Al_rcin", 1);
  al_rcin_pub_ = nh.advertise<mavros_msgs::RCIn>("Al_rcin", 1);
  //  al_mag_pub_ = nh.advertise<sensor_msgs::MagneticField>("Al_mag", 1);

ros::Timer timer = nh.createTimer(ros::Duration(0.005), rceur);
ROS_INFO("all good");
ros::spin();

    return 0;

}















