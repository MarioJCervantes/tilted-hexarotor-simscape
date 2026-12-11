#include "Common/MPU9250.h"
#include "Navio2/LSM9DS1.h"
#include <ros/ros.h>
#include <geometry_msgs/PoseStamped.h>
#include <mavros_msgs/CommandBool.h>
#include <mavros_msgs/SetMode.h>
#include <mavros_msgs/State.h>
#include <Common/Util.h>
#include <sensor_msgs/Imu.h>
#include <std_msgs/Float64MultiArray.h>
#include <sensor_msgs/MagneticField.h>
#include <mavros_msgs/RCIn.h>
#include <unistd.h>
#include <memory>
#include <cstdio>
#include <Navio2/RCInput_Navio2.h>
#include <Common/Ublox.h>
#include <Common/Util.h>


std::vector<double> pos_data;
using namespace std;

    
	
	
//auto sensor = get_inertial_sensor("lsm");
//auto rcin;
ros::Publisher al_gps_pub_;
//ros::Publisher al_mag_pub_;
int16_t period[8];
  
void gpseur(Ublox gps)
{
	

	
mavros_msgs::RCIn rcin_msg_;
		//std_msgs::Int16MultiArray rcin_msg_;
//sensor_msgs::MagneticField mag_msg_;
 // sensor_msgs::Imu imu_msg_;

   // ros::Time current_time = ros::Time::now();
// sensor->update();
        // sensor->read_accelerometer(&ax, &ay, &az);
        // sensor->read_gyroscope(&gx, &gy, &gz);
        // sensor->read_magnetometer(&mx, &my, &mz);
   // imu_msg_.header.stamp = current_time;
	
	
	
	
	
	
	
	
	
	

        // gps.decodeMessages();
        // You can use this function to decode all messages, incoming from the GPS receiver. The function starts an infinite loop.
        // In this example we can only decode NAV_STATUS and NAV-POSLLH messages, the others are simply ignored.
        // You can add new message types in function decodeMessage() of class UBXParser(see ublox.h)


        // Here, however we use a different approach. Instead of trying to extract info from every message(as done in decodeMessages()),
        // this function waits for a message of a specified type and gets you just the information you need
        // In this example we decode NAV_STATUS and NAV-POSLLH messages, adding new types, however is quite easy

       

            if (gps.decodeSingleMessage(Ublox::NAV_POSLLH, pos_data) == 1)
            {
                // after desired message is successfully decoded, we can use the information stored in pos_data vector
                // right here, or we can do something with it from inside decodeSingleMessage() function(see ublox.h).
                // the way, data is stored in pos_data vector is specified in decodeMessage() function of class UBXParser(see ublox.h)
				
				
				
				for(/*initialisation*/ int i=0; /*condition*/ i<=6; /*incr?mentation*/ ++i)
					{ rcin_msg_.channels.push_back(pos_data[i]);
				printf("GPS Millisecond Time of Week: %.0lf s\n", pos_data[i]);
						}
/*
                printf("GPS Millisecond Time of Week: %.0lf s\n", pos_data[0]/1000);
                printf("Longitude: %lf\n", pos_data[1]/10000000);
                printf("Latitude: %lf\n", pos_data[2]/10000000);
                printf("Height above Ellipsoid: %.3lf m\n", pos_data[3]/1000);
                printf("Height above mean sea level: %.3lf m\n", pos_data[4]/1000);
                printf("Horizontal Accuracy Estateimate: %.3lf m\n", pos_data[5]/1000);
                printf("Vertical Accuracy Estateimate: %.3lf m\n", pos_data[6]/1000);

            } else {*/
                // printf("Message not captured\n");
                // use this to see, how often you get the right messages
                // to increase the frequency you can turn off the undesired messages or tweak ublox settings
                // to increase internal receiver frequency
            }

            if (gps.decodeSingleMessage(Ublox::NAV_STATUS, pos_data) == 1)
            {
                printf("Current GPS status:\n");
                printf("gpsFixOk: %d\n", ((int)pos_data[1] & 0x01));

                printf("gps Fix status: ");
                switch((int)pos_data[0]){
                    case 0x00:
                        printf("no fix\n");
						rcin_msg_.channels.push_back(1);
                        break;

                    case 0x01:
                        printf("dead reckoning only\n");
						rcin_msg_.channels.push_back(2);
                        break;

                    case 0x02:
                        printf("2D-fix\n");
						rcin_msg_.channels.push_back(3);
                        break;

                    case 0x03:
                        printf("3D-fix\n");
						rcin_msg_.channels.push_back(4);
                        break;

                    case 0x04:
                        printf("GPS + dead reckoning combined\n");
						rcin_msg_.channels.push_back(5);
                        break;

                    case 0x05:
                        printf("Time only fix\n");
						rcin_msg_.channels.push_back(6);
                        break;

                    default:
                        printf("Reserved value. Current state unknown\n");
						rcin_msg_.channels.push_back(7);
                        break;

                }

                printf("\n");

            } else {
                 printf("Status Message not captured\n");
            }


            usleep(200);
        

    
	
	
	
	
	
	
	
	
	
	
	
	
	
	
//rcin_msg_.data = period;
    
    // imu_msg_.angular_velocity.y = gy;
    // imu_msg_.angular_velocity.z = gz;
    // imu_msg_.linear_acceleration.x = ax;
    // imu_msg_.linear_acceleration.y = ay;
    // imu_msg_.linear_acceleration.z = az;
    al_gps_pub_.publish(rcin_msg_);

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
	// create ublox class instance
    Ublox gps;
//auto sensor_name = "lsm";
//auto sensor = get_inertial_sensor(sensor_name);
// sensor;
// sensor->probe();
// sensor->initialize();

if(gps.testConnection())
    {
        ROS_INFO("Ublox test OK\n");
        if (!gps.configureSolutionRate(1000))
        {
            ROS_INFO("Setting new rate: FAILED\n");
        }
		} else {

        ROS_INFO("Ublox test not passed\nAbort program!\n");

    }
		
		
		
    //rcin->initialize();

ros::init(argc,argv, "node_gps");
ros::NodeHandle nh;



//ros::Subscriber sub = nh.subscribe("topic_led",-1, ledeur);     //ledeur n'avait pas de me$
 //al_rcin_pub_ = nh.advertise<std_msgs::Int16MultiArray>("Al_rcin", 1);
  al_gps_pub_ = nh.advertise<mavros_msgs::RCIn>("Al_gps", 1);
  //  al_mag_pub_ = nh.advertise<sensor_msgs::MagneticField>("Al_mag", 1);

ros::Timer timer = nh.createTimer(ros::Duration(0.005), boost::bind(&gpseur, gps));
ROS_INFO("all good");
ros::spin();

    return 0;

}















