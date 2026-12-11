#include <Common/MS5611.h>
#include <ros/ros.h>
#include <geometry_msgs/PoseStamped.h>
#include <mavros_msgs/CommandBool.h>
#include <mavros_msgs/SetMode.h>
#include <mavros_msgs/State.h>
#include <Common/Util.h>
#include <sensor_msgs/Temperature.h>
#include <sensor_msgs/FluidPressure.h>
#include <unistd.h>
#include <memory>
//#include "Navio2/PWM.h"
//#include "Navio+/RCOutput_Navio.h"
//#include "Navio2/RCOutput_Navio2.h"
//#include "LED/led.h"
//using namespace Navio;



/*
std::unique_ptr <InertialSensor> get_inertial_sensor( std::string sensor_name)
{

    if (sensor_name == "mpu") {
        printf("Selected: MPU9250\n");
        auto ptr = std::unique_ptr <InertialSensor>{ new MPU9250() };
        return ptr;
    }
    else if (sensor_name == "lsm") {
  */  
  //printf("Selected: barometer\n");
  /*   
        auto ptr = std::unique_ptr <InertialSensor>{ new LSM9DS1() };
        return ptr;*/
//    }
  //  else {
    //    return NULL;
    //}
//}


/*
void print_help()
{
    printf("Possible parameters:\nSensor selection: -i [sensor name]\n");
    printf("Sensors names: mpu is MPU9250, lsm is LSM9DS1\nFor help: -h\n");
}
*/
MS5611 barometer;


ros::Publisher al_temp_pub_;
ros::Publisher al_press_pub_;

  
void baroeur(const ros::TimerEvent&)
{
	sensor_msgs::FluidPressure press_msg_;
	sensor_msgs::Temperature temp_msg_;

    ros::Time current_time = ros::Time::now();
	barometer.refreshPressure();
	usleep(10000);
	barometer.readPressure();
	barometer.refreshTemperature();
	usleep(10000); 
	barometer.readTemperature();
	barometer.calculatePressureAndTemperature();
	
    temp_msg_.header.stamp = current_time;
	press_msg_.header.stamp = current_time;
    temp_msg_.temperature = barometer.getTemperature();
    press_msg_.fluid_pressure = barometer.getPressure();
	
    al_temp_pub_.publish(temp_msg_);
    al_press_pub_.publish(press_msg_);
	
	printf("Temperature(C): %f Pressure(millibar): %f\n",
                barometer.getTemperature(), barometer.getPressure());



}


int main(int argc, char *argv[])
{

    if (check_apm()) {
        return 1;
    }
//auto sensor_name = "lsm";
//auto sensor = get_inertial_sensor(sensor_name);
  barometer.initialize();




ros::init(argc,argv, "node_baro");
ros::NodeHandle nh;



//ros::Subscriber sub = nh.subscribe("topic_led",-1, ledeur);     //ledeur n'avait pas de me$
 al_press_pub_ = nh.advertise<sensor_msgs::FluidPressure>("Al_Press", 1);
    al_temp_pub_ = nh.advertise<sensor_msgs::Temperature>("Al_Temp", 1);

ros::Timer timer = nh.createTimer(ros::Duration(0.001), baroeur);
ROS_INFO("all good");
ros::spin();

    return 0;

}
















/*


std::unique_ptr <Led> get_led()
{
    if (get_navio_version() == NAVIO2)
    {
        auto ptr = std::unique_ptr <Led>{ new Led_Navio2() };
        return ptr;
    } else
    {
        auto ptr = std::unique_ptr <Led>{ new Led_Navio() };
        return ptr;
    }
}

auto led = get_led();

//void ledeur()
void ledeur(const ros::TimerEvent&)
{
led->initialize();
led->setColor(Colors::Green);
        printf("LED is green\n");
        sleep(1);

        led->setColor(Colors::Cyan);
        printf("LED is cyan\n");
        sleep(1);

        led->setColor(Colors::Blue);
        printf("LED is blue\n");
        sleep(1);

        led->setColor(Colors::Magenta);
        printf("LED is magenta\n");
        sleep(1);

        led->setColor(Colors::Red);
        printf("LED is red\n");
        sleep(1);

        led->setColor(Colors::Yellow);
        printf("LED is yellow\n");
        sleep(1);

//ROS_INFO("Set PWM %d to value %d",msg->b,msg->a);
// pwm->set_duty_cycle(msg->b, msg->a);
}

int main(int argc, char **argv)
{
//auto pwm = get_rcout();


//on initialise les PWM, attention ça ne marque que en tant que root
/*
        if( !(pwm->initialize(PWM_OUTPUT)) ) {
            return 1;
        }

        pwm->set_frequency(PWM_OUTPUT, 50);

        if ( !(pwm->enable(PWM_OUTPUT)) ) {
            return 1;
        }

*/
/*
ros::init(argc,argv, "node_led");
ros::NodeHandle nh;
//ros::Subscriber sub = nh.subscribe("topic_led",-1, ledeur);     //ledeur n'avait pas de messages
ros::Timer timer = nh.createTimer(ros::Duration(1), ledeur);
ROS_INFO("all good");
ros::spin();

    return 0;
}
*/
