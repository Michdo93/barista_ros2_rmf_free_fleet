import os

from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch.substitutions import Command
from launch_ros.actions import Node

# this is the function launch  system will look for
def generate_launch_description():

    ####### DATA INPUT ##########
    xacro_file = 'barista_hexagons_asus_xtion_pro.urdf.xacro'
    xacro_file = "barista.urdf"
    #xacro_file = "box_bot.xacro"
    package_description = "barista_description"

    robot_desc_path = os.path.join(get_package_share_directory(package_description), "src/description/", xacro_file)

    # Robot State Publisher

    robot_state_publisher_node = Node(
            package='robot_state_publisher',
            executable='robot_state_publisher',
            name='robot_state_publisher',
        parameters=[{'use_sim_time': True, 'robot_description': Command(['xacro ', robot_desc_path])}],
        output="screen"
    )


    return LaunchDescription(
        [            
            robot_state_publisher_node
        ]
    )
