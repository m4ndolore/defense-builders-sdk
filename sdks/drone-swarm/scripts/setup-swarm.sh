#!/bin/bash
# Drone Swarm Environment Setup Script

set -e

echo "Setting up Drone Swarm development environment..."

# Source ROS2
source /opt/ros/humble/setup.bash

# Verify ROS2 installation
ros2_version=$(ros2 --version 2>&1)
echo "ROS2: $ros2_version"

# Verify Python and MAVSDK
python_version=$(python3 --version)
echo "$python_version"

mavsdk_version=$(pip3 show mavsdk 2>/dev/null | grep Version | cut -d' ' -f2)
echo "MAVSDK: $mavsdk_version"

# Verify PX4
if [[ -d /opt/px4 ]]; then
    echo "PX4 Autopilot: /opt/px4"
fi

# Verify Gazebo
gazebo_version=$(gazebo --version 2>&1 | head -n 1)
echo "$gazebo_version"

# Set up Git configuration
git config --system user.name "Swarm Developer"
git config --system user.email "developer@iotactical.co"
git config --system init.defaultBranch main

# Set proper permissions
chown -R vscode:vscode /opt/swarm-examples || true
chown -R vscode:vscode /opt/px4 || true

echo "Drone Swarm environment setup complete!"
echo "Ready for autonomous swarm operations"
