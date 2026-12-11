

#include <Navio+/Led_Navio.h>
#include <Navio2/Led_Navio2.h>
#include <ros/ros.h>
#include <geometry_msgs/PoseStamped.h>
#include <mavros_msgs/CommandBool.h>
#include <mavros_msgs/SetMode.h>
#include <mavros_msgs/State.h>
#include <Common/Util.h>
#include <unistd.h>
#include <memory>
#include "Navio2/PWM.h"
#include "Navio+/RCOutput_Navio.h"
#include "Navio2/RCOutput_Navio2.h"
#include "capteur_package/PWM.h"//car le nom du message est PWM.msg
#define SERVO_MIN 1100 /*mS*/
#define SERVO_MAX 1900 /*mS*/


using namespace Navio;

std::unique_ptr <RCOutput> get_rcout()
{
    if (get_navio_version() == NAVIO2)
    {
        auto ptr = std::unique_ptr <RCOutput>{ new RCOutput_Navio2() };
        return ptr;
    } else
    {
        auto ptr = std::unique_ptr <RCOutput>{ new RCOutput_Navio() };
        return ptr;
    }
}
auto pwm = get_rcout();
void pwmeur(const capteur_package::PWMConstPtr &msg)//on met PWM car c'est le nom du message PWM.msg
//my_services est le nom du package
{


//ROS_INFO("Set PWM %d to value %d",msg->b,msg->a);
 pwm->set_duty_cycle(msg->ab, msg->aa);
pwm->set_duty_cycle(msg->bb, msg->ba);
pwm->set_duty_cycle(msg->cb, msg->ca);
pwm->set_duty_cycle(msg->db, msg->da);
pwm->set_duty_cycle(msg->eb, msg->ea);
pwm->set_duty_cycle(msg->fb, msg->fa);
pwm->set_duty_cycle(msg->gb, msg->ga);
pwm->set_duty_cycle(msg->hb, msg->ha);


}
int main(int argc, char **argv)
{
//auto pwm = get_rcout();


//on initialise les PWM, attention ça ne marque que en tant que root


for(/*initialisation*/ int i=0; /*condition*/ i<=5; /*incr?mentation*/ ++i)
{
    pwm->initialize(i);
	pwm->set_frequency(i, 200);
	pwm->enable(i);
}
for(/*initialisation*/ int i=8; /*condition*/ i<=13; /*incr?mentation*/ ++i)
{
    pwm->initialize(i);
	pwm->set_frequency(i, 50);
	pwm->enable(i);
}




ros::init(argc,argv, "service_r_server");//c'est  le nom du noeud
ros::NodeHandle nh;
ros::Subscriber sub = nh.subscribe("my_r_service",-1, pwmeur);//c'est le nom du topic
ROS_INFO("all good");
ros::spin();





    return 0;
}
