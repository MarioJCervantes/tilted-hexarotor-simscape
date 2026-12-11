#include <ros/ros.h>
#include <geometry_msgs/PoseStamped.h>
#include <mavros_msgs/CommandBool.h>
#include <mavros_msgs/SetMode.h>
#include <mavros_msgs/State.h>
#include <Common/Util.h>
#include <unistd.h>
#include <string>
#include <memory>
#include <Navio2/Led_Navio2.h>
#include <Navio+/Led_Navio.h>
#include "std_msgs/String.h"//car le nom du message est PWM.msg
#include "std_msgs/Int16.h"//car le nom du message est PWM.msg
#define SERVO_MIN 1100 /*mS*/
#define SERVO_MAX 1900 /*mS*/


using namespace Navio;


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

 // constexpr unsigned int str2int(const std::string str, int h = 0)
// {
    // return !str[h] ? 5381 : (str2int(str, h+1) * 33) ^ str[h];
// }
 
 Colors nom(const std_msgs::Int16ConstPtr &str)//on met PWM car c'est le nom du message PWM.msg
//my_services est le nom du package
{

//ROS_INFO("Set PWM %d to value %d",msg->b,msg->a);

	
	switch (str->data) {
    case 1: return Colors::Red; break;
	case 2: return Colors::Green; break;
	case 3: return Colors::Blue; break;
	case 4: return Colors::Cyan; break;
	case 5: return Colors::Magenta; break;
	case 6: return Colors::Yellow; break;
	case 7: return Colors::White; break;
	case 8: return Colors::Black; break; }
     

}
 
 
void ledeur(const std_msgs::Int16ConstPtr &str)//on met PWM car c'est le nom du message PWM.msg
//my_services est le nom du package
{


//ROS_INFO("Set PWM %d to value %d",msg->b,msg->a);

        led->setColor(nom(str));

}
int main(int argc, char **argv)
{
//auto pwm = get_rcout();
getuid();
led->initialize();
//on initialise les PWM, attention ça ne marque que en tant que root



ros::init(argc,argv, "node_led");//c'est  le nom du noeud
ros::NodeHandle nh;
ros::Subscriber sub = nh.subscribe("Al_led",-1, ledeur);//c'est le nom du topic
ROS_INFO("all good");
ros::spin();





    return 0;
}
