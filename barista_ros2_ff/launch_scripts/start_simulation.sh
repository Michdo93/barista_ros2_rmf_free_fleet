#!/usr/bin/env bash

BLUETEXT="\033[1;34m"
REDTEXT="\033[1;31m"
WHITETEXT="\033[0;37m"
GREENTEXT="\033[1;32m"

SIM_PATH=/home/tgrip/TheConstruct/ros_2_playground/ff_ros2_ws/install/setup.bash

function ros2_env_setup {
    echo -e "$BLUETEXT\nSetting up ROS2 env"
    set +x
    source $SIM_PATH
    set -x
    echo -e "$BLUETEXT\nSetting up ROS env DONE"
    echo -e "\n$WHITETEXT"
}


function start_sim {

    topic1="/waypoints"
    
    
    
    # Source where the simulation files will be
    ros2 launch barista_ros2_ff main_multiple_robots.launch.xml & sim_pid=$!

    sleep 15

    echo "#######################################################################"
    echo "#######################################################################"
    echo "#######################################################################"
    echo "#######################################################################"
    echo "#######################################################################"
    echo "#######################################################################"
    echo "#######################################################################"
    echo "#######################################################################"
    echo "#######################################################################"
    echo "#######################################################################"
    echo "#######################################################################"
    echo "#######################################################################"
    echo "#######################################################################"
    
    #ros2 launch barista_ros2_ff barista_multiple_world_ff_clients.launch.xml

    # x=1
    # found="no"

    # while [ $x -le 30  ] || [ $found == "yes" ]
    # do
    #     ros2 topic list | grep $topic1 &> /dev/null
    #     if [ $? == 0 ]; then
    #         echo -e "$GREENTEXT\nTest1. /cmd_vel topic found"
    #         echo -e "\n$WHITETEXT"
    #         found="yes"
            
            
    #     else
    #         echo -e "$REDTEXT\nTest1. topic not found..Sleeping for 1 second and retry"
    #         echo -e "\n$WHITETEXT"
    #         sleep 2
    #     fi
    # x=$(( $x + 1 ))
    # done


    # if [ $found == "yes" ]; then
    #     echo -e "$GREENTEXT\nTest1. Topic found...Lets launch the rest of the system"
    #     echo -e "\n$WHITETEXT"
    #     ros2 launch barista_ros2_ff barista_multiple_world_ff_clients.launch.xml
        
    # else
    #     echo -e "$REDTEXT\nTest1. NOT found...Cancel launch"
    #     echo -e "\n$WHITETEXT"
    #     exit 1
    # fi

    kill $sim_pid > /dev/null 2>&1

}



function main {
    set -x
    set -e
    ros2_env_setup
    start_sim
    set +e
    set +x

}

main
echo -e "$GREENTEXT\nEXITING LAUNCH BASH SCRIPT"
echo -e "\n$WHITETEXT"