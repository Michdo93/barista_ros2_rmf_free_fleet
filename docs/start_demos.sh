cd 
source install/setup.bash
ros2 launch ff_examples_ros2 turtlebot3_world_ff_server.launch.xml

export TURTLEBOT3_MODEL=burger; ros2 launch ff_examples_ros2 turtlebot3_world_ff.launch.xml

############################################
# Lets create a Navigation world for Barista
############################################
ros2 launch barista_ros2_ff barista_world_ff_server.launch.xml

ros2 launch barista_ros2_ff barista_turtlebot3_world_ff.launch.xml


################################################
# Working Server with Barista using navigation 2
################################################


# Start Simulation + Barista client for FF
ros2 launch barista_ros2_ff barista_world_ff.launch.xml

# Start FF Server for fleet called "barista"
ros2 launch barista_ros2_ff barista_world_ff_server.launch.xml


