cmake_minimum_required(VERSION 3.8)
project(barista_ros2_ff)

if(CMAKE_COMPILER_IS_GNUCXX OR CMAKE_CXX_COMPILER_ID MATCHES "Clang")
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

# find dependencies
find_package(ament_cmake REQUIRED)
find_package(rclpy REQUIRED)
find_package(rmf_fleet_msgs REQUIRED)
find_package(free_fleet_client_ros2 REQUIRED)
find_package(free_fleet_server_ros2 REQUIRED)

if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  # the following line skips the linter which checks for copyrights
  # uncomment the line when a copyright and license is not present in all source files
  #set(ament_cmake_copyright_FOUND TRUE)
  # the following line skips cpplint (only works in a git repo)
  # uncomment the line when this package is not in a git repo
  #set(ament_cmake_cpplint_FOUND TRUE)
  ament_lint_auto_find_test_dependencies()
endif()

if (ament_cmake_FOUND)

  install(
    DIRECTORY
      launch
      maps
      params
      worlds
    DESTINATION share/${PROJECT_NAME}
  )

  install(
    PROGRAMS 
      scripts/send_destination_request.py
      scripts/send_path_request.py
      scripts/send_mode_request.py
      scripts/battery_state_sim_barista.py
      scripts/battery_state_sim_barista_v2.py
    DESTINATION lib/${PROJECT_NAME}
  )

  ament_package()

else()
  message("ament_cmake not found so skipping this ROS2 package")
endif()
