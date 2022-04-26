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

# Test the server command sending ( always change the ID, because it ha sto be unique)
ros2 run ff_examples_ros2 send_destination_request.py -f barista -r barista_1 -x 1.725 -y -0.39 --yaw 0.0 -i 1
ros2 run ff_examples_ros2 send_destination_request.py -f barista -r barista_1 -x 1.725 -y 0.39 --yaw 0.0 -i 2
ros2 run ff_examples_ros2 send_destination_request.py -f barista -r barista_1 -x -1.725 -y 0.39 --yaw 0.0 -i 3

# Path sending ( always change the ID, because it ha sto be unique)
ros2 run ff_examples_ros2 send_path_request.py -f barista -r barista_1 -i 5 -p '[{"x": 1.725, "y": -0.39, "yaw": 0.0, "level_name": "B1"}, {"x": 1.737, "y": 0.951, "yaw": 1.57, "level_name": "B1"}, {"x": -0.616, "y": 1.852, "yaw": 3.14, "level_name": "B1"}, {"x": -0.626, "y": -1.972, "yaw": 4.71, "level_name": "B1"}]'

# Pause and resume ( always change the ID, because it ha sto be unique)
ros2 run ff_examples_ros2 send_mode_request.py -f barista -r barista_1 -m pause -i 8
ros2 run ff_examples_ros2 send_mode_request.py -f barista -r barista_1 -m resume -i 9