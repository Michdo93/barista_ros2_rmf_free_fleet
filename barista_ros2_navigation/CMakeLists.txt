cmake_minimum_required(VERSION 3.5)
project(barista_ros2_navigation)

find_package(ament_cmake REQUIRED)

install(
  DIRECTORY launch map param rviz
  DESTINATION share/${PROJECT_NAME}
)

ament_package()
