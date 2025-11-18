#!/bin/bash
# Drone Swarm Health Check Script

set -e

# Run base health check first
/opt/dbsdk/scripts/healthcheck.sh

# Drone Swarm specific checks
echo "Drone Swarm specific health checks..."

# Check ROS2 installation
if [[ -f /opt/ros/humble/setup.bash ]]; then
    source /opt/ros/humble/setup.bash
else
    echo "ROS2 Humble not found"
    exit 1
fi

# Check Python 3
python3 --version >/dev/null 2>&1 || { echo "Python 3 not available"; exit 1; }

# Check MAVSDK installation
python3 -c "import mavsdk" >/dev/null 2>&1 || { echo "MAVSDK not installed"; exit 1; }

# Check PX4 directory
[[ -d /opt/px4 ]] || { echo "PX4 Autopilot missing"; exit 1; }

# Check Gazebo
command -v gazebo >/dev/null 2>&1 || { echo "Gazebo not available"; exit 1; }

# Verify workspace structure
[[ -d /workspaces ]] || { echo "Workspace directory missing"; exit 1; }
[[ -w /workspaces ]] || { echo "Workspace not writable"; exit 1; }

# Check examples directory
[[ -d /opt/swarm-examples ]] || { echo "Swarm examples missing"; exit 1; }

echo "Drone Swarm environment healthy"
echo "Ready for autonomous swarm operations"

exit 0
