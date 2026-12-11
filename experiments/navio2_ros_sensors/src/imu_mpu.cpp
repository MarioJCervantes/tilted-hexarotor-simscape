#include "Common/MPU9250.h"
#include "Navio2/LSM9DS1.h"
#include <ros/ros.h>
#include <geometry_msgs/PoseStamped.h>
#include <mavros_msgs/CommandBool.h>
#include <mavros_msgs/SetMode.h>
#include <mavros_msgs/State.h>
#include <Common/Util.h>
#include <sensor_msgs/Imu.h>
#include <sensor_msgs/MagneticField.h>
#include <unistd.h>
#include <memory>
//#include "Navio2/PWM.h"
//#include "Navio+/RCOutput_Navio.h"
//#include "Navio2/RCOutput_Navio2.h"
//#include "LED/led.h"
//using namespace Navio;




std::unique_ptr <InertialSensor> get_inertial_sensor( std::string sensor_name)
{

  // if (sensor_name == "mpu") {
        printf("Selected: MPU9250\n");
        auto ptr = std::unique_ptr <InertialSensor>{ new MPU9250() };
        return ptr;
  /*  }
    else if (sensor_name == "lsm") {
      printf("Selected: LSM9DS1\n");
        auto ptr = std::unique_ptr <InertialSensor>{ new LSM9DS1() };
        return ptr; */ 
//    }
  //  else {
    //    return NULL;
    //}
}


/*
void print_help()
{
    printf("Possible parameters:\nSensor selection: -i [sensor name]\n");
    printf("Sensors names: mpu is MPU9250, lsm is LSM9DS1\nFor help: -h\n");
}
*/
float ax, ay, az;
    float gx, gy, gz;
    float mx, my, mz;
auto sensor = get_inertial_sensor("mpu");

ros::Publisher al_data_raw_pub_;
ros::Publisher al_mag_pub_;


void imueur(const ros::TimerEvent&)
{
sensor_msgs::MagneticField mag_msg_;
  sensor_msgs::Imu imu_msg_;

    ros::Time current_time = ros::Time::now();
sensor->update();
        sensor->read_accelerometer(&ax, &ay, &az);
        sensor->read_gyroscope(&gx, &gy, &gz);
        sensor->read_magnetometer(&mx, &my, &mz);
    imu_msg_.header.stamp = current_time;
    imu_msg_.angular_velocity.x = gx;
    imu_msg_.angular_velocity.y = gy;
    imu_msg_.angular_velocity.z = gz;
    imu_msg_.linear_acceleration.x = ax;
    imu_msg_.linear_acceleration.y = ay;
    imu_msg_.linear_acceleration.z = az;
    al_data_raw_pub_.publish(imu_msg_);

    mag_msg_.header.stamp = current_time;
    mag_msg_.magnetic_field.x = mx;
    mag_msg_.magnetic_field.y = my;
    mag_msg_.magnetic_field.z = mz;
    al_mag_pub_.publish(mag_msg_);
	
//auto sensor = get_inertial_sensor("lsm");
        
//ROS_INFO("Acc: %+7.3f %+7.3f %+7.3f  ", ax, ay, az);
//ROS_INFO("Gyr: %+8.3f %+8.3f %+8.3f  ", gx, gy, gz);
//ROS_INFO("Mag: %+7.3f %+7.3f %+7.3f\n", mx, my, mz);

}


int main(int argc, char *argv[])
{

    if (check_apm()) {
        return 1;
    }
//auto sensor_name = "lsm";
//auto sensor = get_inertial_sensor(sensor_name);
sensor;
sensor->probe();
sensor->initialize();

/*
float ax, ay, az;
float gx, gy, gz;
float mx, my, mz;
while(1) {
        sensor->update();
        sensor->read_accelerometer(&ax, &ay, &az);
        sensor->read_gyroscope(&gx, &gy, &gz);
        sensor->read_magnetometer(&mx, &my, &mz);

        printf("Acc: %+7.3f %+7.3f %+7.3f  ", ax, ay, az);
        printf("Gyr: %+8.3f %+8.3f %+8.3f  ", gx, gy, gz);
        printf("Mag: %+7.3f %+7.3f %+7.3f\n", mx, my, mz);

       usleep(500000);
    }
*/

//get_sensor_name(argc, argv);
   // if (sensor_name.empty())
     //   return EXIT_FAILURE;


/*
    auto sensor = get_inertial_sensor(sensor_name);

    if (!sensor) {
        printf("Wrong sensor name. Select: mpu or lsm\n");
        return EXIT_FAILURE;
    }

    if (!sensor->probe()) {
        printf("Sensor not enabled\n");
        return EXIT_FAILURE;
    }
*/
ros::init(argc,argv, "node_imu_mpu");
ros::NodeHandle nh;

 // mpudata_t mpu_reading_;



//ros::Subscriber sub = nh.subscribe("topic_led",-1, ledeur);     //ledeur n'avait pas de me$
 al_data_raw_pub_ = nh.advertise<sensor_msgs::Imu>("Al_data_raw_mpu", 1);
    al_mag_pub_ = nh.advertise<sensor_msgs::MagneticField>("Al_mag_mpu", 1);

ros::Timer timer = nh.createTimer(ros::Duration(0.001), imueur);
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
