#!/usr/bin/python3
# -*- coding: utf-8 -*-
import sys
import os

from ament_index_python.packages import get_package_share_directory, get_package_prefix
from launch.launch_description_sources import PythonLaunchDescriptionSource
from launch.substitutions import LaunchConfiguration, TextSubstitution
from launch.actions import IncludeLaunchDescription
from launch import LaunchDescription

def gen_robot_list():

    robots = []
    pose_1 = [8.105859, -9.740719]
    pose_2 = [8.105859, -8.688673]
    pose_3 = [8.4302, -7.6321]



    pose_array = [pose_1,pose_2, pose_3]
    robot_name_array = ["barista_1","barista_2","mule_1"]

    for i in range(len(robot_name_array)):
        print("########################################### = "+str(i))
        print(str(robot_name_array))
        robot_name = robot_name_array[i]
        x_pos = pose_array[i][0]
        y_pos = pose_array[i][1]
        robots.append({'name': robot_name, 'x_pose': x_pos, 'y_pose': y_pos, 'z_pose': 0.1, 'Y_pose': 0.0})

    print("############### ROBOTS MULTI ARRAY="+str(robots))

    return robots 

def generate_launch_description():

    launch_file_dir = os.path.join(get_package_share_directory('barista_ros2_ff'), 'launch')

    # Names and poses of the robots    
    robots = gen_robot_list()

    # We create the list of spawn robots commands
    spawn_robots_cmds = []
    for robot in robots:
        spawn_robots_cmds.append(
            IncludeLaunchDescription(
                PythonLaunchDescriptionSource(os.path.join(launch_file_dir, 'barista_spawn_v2.launch.py')),
                launch_arguments={
                                  'x_spawn': TextSubstitution(text=str(robot['x_pose'])),
                                  'y_spawn': TextSubstitution(text=str(robot['y_pose'])),
                                  'entity_name': robot['name'],
                                  }.items()))

    # Create the launch description and populate
    ld = LaunchDescription()
    
    for spawn_robot_cmd in spawn_robots_cmds:
        ld.add_action(spawn_robot_cmd)

    return ld