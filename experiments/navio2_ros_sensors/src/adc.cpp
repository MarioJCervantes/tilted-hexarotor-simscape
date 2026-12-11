#include <Common/MS5611.h>
#include <ros/ros.h>
#include <geometry_msgs/PoseStamped.h>
#include <mavros_msgs/CommandBool.h>
#include <mavros_msgs/SetMode.h>
#include <mavros_msgs/State.h>
#include <cstdio>
#include <Common/Util.h>
#include <sensor_msgs/Temperature.h>
#include <sensor_msgs/FluidPressure.h>
#include <rosserial_arduino/Adc.h>
#include <unistd.h>
#include <Navio2/ADC_Navio2.h>
#include <Navio+/ADC_Navio.h>
#include <memory>
//#include "Navio2/PWM.h"
//#include "Navio+/RCOutput_Navio.h"
//#include "Navio2/RCOutput_Navio2.h"
//#include "LED/led.h"
//using namespace Navio;


std::unique_ptr <ADC> get_converter()
{
    if (get_navio_version() == NAVIO2)
    {
        auto ptr = std::unique_ptr <ADC>{ new ADC_Navio2() };
        return ptr;
    } else
    {
        auto ptr = std::unique_ptr <ADC>{ new ADC_Navio() };
        return ptr;
    }

}
auto adc = get_converter();

//ros::Publisher al_temp_pub_;//
//ros::Publisher al_press_pub_;//
ros::Publisher al_adc_pub_;
  float results[6] = {0};
void adceur(const ros::TimerEvent&)
{ 
rosserial_arduino::Adc adc_msg_;
	//sensor_msgs::FluidPressure press_msg_;//
	//sensor_msgs::Temperature temp_msg_;//

    ros::Time current_time = ros::Time::now();
	/*barometer.refreshPressure();//
	usleep(10000);//
	barometer.readPressure();//
	barometer.refreshTemperature();//
	
	barometer.readTemperature();//
	barometer.calculatePressureAndTemperature();//
	*/
	
	for (int i = 0; i < adc->get_channel_count(); i++)
        {
            results[i] = adc->read(i);
           // if (results[i] == READ_FAILED)
             //   return EXIT_FAILURE;
//            printf("A%d: %.4fV ", i, results[i] / 1000);
			
        }
		adc_msg_.adc0 = results[0];
		adc_msg_.adc1 = results[1];
		adc_msg_.adc2 = results[2];
		adc_msg_.adc3 = results[3];
		adc_msg_.adc4 = results[4];
		adc_msg_.adc5 = results[5];
        //printf("\n");
	usleep(10000); 
	
	
	
	
  //  temp_msg_.header.stamp = current_time;
//	press_msg_.header.stamp = current_time;
 //   temp_msg_.temperature = barometer.getTemperature();
  //  press_msg_.fluid_pressure = barometer.getPressure();
	
//    al_temp_pub_.publish(temp_msg_);//
 //   al_press_pub_.publish(press_msg_);//
	al_adc_pub_.publish(adc_msg_);
	
//	printf("Temperature(C): %f Pressure(millibar): %f\n",                barometer.getTemperature(), barometer.getPressure());



}


int main(int argc, char *argv[])
{





    adc->initialize();

   
   







    if (check_apm()) {
        return 1;
    }
//auto sensor_name = "lsm";
//auto sensor = get_inertial_sensor(sensor_name);
 // barometer.initialize();




ros::init(argc,argv, "node_adc");
ros::NodeHandle nh;



//ros::Subscriber sub = nh.subscribe("topic_led",-1, ledeur);     //ledeur n'avait pas de me$
 //al_adcpress_pub_ = nh.advertise<sensor_msgs::FluidPressure>("Al_Press", 1);
  //  al_temp_pub_ = nh.advertise<sensor_msgs::Temperature>("Al_Temp", 1);
	al_adc_pub_ = nh.advertise<rosserial_arduino::Adc>("Al_adc", 1);

ros::Timer timer = nh.createTimer(ros::Duration(0.001), adceur);
ROS_INFO("all good");
ros::spin();

    return 0;

}
