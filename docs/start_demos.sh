cd 
source install/setup.bash
ros2 launch ff_examples_ros2 turtlebot3_world_ff_server.launch.xml

export TURTLEBOT3_MODEL=burger; ros2 launch ff_examples_ros2 turtlebot3_world_ff.launch.xml

############################################
# Lets create a Navigation world for Barista
############################################
ros2 launch barista_ros2_ff barista_world_ff_server.launch.xml

ros2 launch barista_ros2_ff barista_turtlebot3_world_ff.launch.xml


