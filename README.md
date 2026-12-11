# Tilted-motor hexarotor: Simscape models and flight-test stack

Simulation models and experimental software for a hexarotor with tilted motors, which can push sideways without tilting its body. The repository holds the Simscape Multibody model built from the vehicle's CAD, the Simulink flight controllers (PD and adaptive sliding mode, with an extended high-gain observer), and the onboard stack used for the experiments: Raspberry Pi 4 with a Navio2 autopilot board, Simulink-generated ROS nodes and OptiTrack motion capture.

The work was done during my 2023 research stay at **CNRS Heudiasyc** (Université de Technologie de Compiègne, France). I handled the hardware/software integration and the testing; the theory comes from Jorge M. Arizaga's work on this vehicle (see [Credits](#credits)).

<p align="center"><img src="docs/media/hexarotor_simscape.gif" alt="Simscape Multibody animation of the tilted-motor hexarotor" width="760"></p>
<p align="center"><sub>Simscape Multibody animation of the hexarotor, imported from its CAD assembly (MATLAB R2023b).</sub></p>

## What's in this repository

| Folder | What it does |
|---|---|
| [`simulation/cad_multibody`](simulation/cad_multibody) | `Hexa_CAD_Sim_2023`: the full vehicle imported from CAD into Simscape Multibody (frame, tilted motor mounts, Raspberry Pi 4, Navio2, battery, payload), closed-loop with the flight controller. Dynamics terms (inertia, Coriolis, gravity, input matrix) and the EHGO observer as MATLAB functions, plus a plotting script. |
| [`simulation/simscape_pd`](simulation/simscape_pd) | `Hexa_PD_Dynamics_Simscape_2023`: lighter Simscape model with PD position and quaternion-based attitude control, for fast tuning. |
| [`experiments/simulink_ros`](experiments/simulink_ros) | The experimental Simulink models (with and without payload) that were compiled into ROS nodes for the onboard computer, the OptiTrack/NatNet interface, motor thrust test data and the experiment plotting script (PD or ASMC mode, sliding surfaces, adaptive gains, observer estimates). |
| [`experiments/navio2_ros_sensors`](experiments/navio2_ros_sensors) | ROS (catkin) package that runs on the Raspberry Pi: IMU (MPU9250, LSM9DS1) with quaternion output, barometer, RC input, ADC, GPS and a PWM output service for the six ESCs. Built on Emlid's Navio2 drivers. |
| [`tools`](tools) | Reproduces the thrust figure below from the bench data. |

## Control architecture

![Simulink model of the hexarotor](docs/media/simulink_model.png)

The Simulink model in `Hexa_CAD_Sim_2023`: PS4 joystick set-up and desired values, the PD/ASMC position and attitude controllers, the allocation matrix that maps the desired wrench to six rotor speeds (Eq. 20 of the ICUAS 2019 paper), and the motor model that converts the commanded rotor speeds into ESC PWM signals.

## Bench test and thrust characterization

<p align="center"><img src="docs/media/bench_test.jpg" alt="Bench test of the hexarotor with a PS4 controller" width="640"></p>
<p align="center"><sub>Communication and motor-response test on the bench before flight (Heudiasyc, December 2023).</sub></p>

![Rotor thrust fit](docs/media/thrust_fit.png)

Thrust of one motor-propeller pair measured at 19 rotor speeds (data in `experiments/simulink_ros/PWMThrust.m`). A least-squares fit of T = k_T ω² gives **k_T = 1.014 × 10⁻⁵ N·s²** with R² = 0.9985. Regenerate it with `python3 tools/plot_thrust.py`.

## Running the models

- **MATLAB R2023b** with **Simulink** and **Simscape Multibody** for the simulation models. The experimental models were built in R2021–R2022; an R2020b copy of the payload model is included.
- The experimental models also need **ROS Toolbox** (and Simulink Coder to generate the onboard ROS nodes) and the **OptiTrack NatNet SDK** for motion capture. IP addresses in the scripts are placeholders: set them to your OptiTrack PC and laptop.
- Open a model's folder as the MATLAB working folder so it finds its helper functions.

## Not included, on purpose

- **CAD geometry (STEP files).** `Hexa_CAD_Sim_2023` references the vehicle's STEP parts for its visuals. Several are third-party models (Raspberry Pi 4, Navio2, motor, propeller, battery) and the custom parts are large, so they are not in the repository. The controller and dynamics run without them; only the 3D visuals need them.
- **The ICUAS 2019 paper** (IEEE copyright). See the reference below.
- **Generated code and build folders** (Simulink caches, generated ROS message packages, compiled archives).

## Credits

| | Role |
|---|---|
| **Mario J. Cervantes** | Hardware/software integration and testing at CNRS Heudiasyc (2023): Simscape Multibody model from CAD, onboard Raspberry Pi 4 + Navio2 stack, Simulink-to-ROS deployment, OptiTrack link, thrust characterization, bench and flight tests. Co-wrote the experimental Simulink models. |
| **Jorge M. Arizaga** | Theory and control design: tilted-motor hexacopter model, adaptive sliding mode controller, observer. Co-wrote the experimental Simulink models. |

The model and controller follow:
J. M. Arizaga, H. Castañeda and P. Castillo, "Adaptive Control for a Tilted-Motors Hexacopter UAS Flying on a Perturbed Environment," *2019 International Conference on Unmanned Aircraft Systems (ICUAS)*, Atlanta, GA, USA, 2019. [Record at Tecnológico de Monterrey](https://research.tec.mx/vivo-tec/display/AcademicArticleSCO_85071833135)

Third-party code keeps its own license: the Navio2 drivers and AHRS in `experiments/navio2_ros_sensors` (© Emlid Ltd, BSD-style, headers kept in the files) and the MathWorks S-function template in `FuncMotive.m`.

## Rights

© 2023 Mario J. Cervantes and Jorge M. Arizaga. Shared for reading and learning; please ask before reusing it in a product or publication.
