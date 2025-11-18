#!/bin/bash
# Drone Swarm Post-Create Script
# Runs after the devcontainer is created

set -e

echo "Drone Swarm post-create initialization..."

# Source ROS2
source /opt/ros/humble/setup.bash

# Create workspace structure
mkdir -p /workspaces/.vscode
mkdir -p /workspaces/missions
mkdir -p /workspaces/scripts

# Copy VS Code settings for ROS2/Python development
cat > /workspaces/.vscode/settings.json <<'EOF'
{
    "python.defaultInterpreterPath": "/usr/bin/python3",
    "python.autoComplete.extraPaths": [
        "/opt/ros/humble/lib/python3.10/site-packages"
    ],
    "python.analysis.extraPaths": [
        "/opt/ros/humble/lib/python3.10/site-packages"
    ],
    "files.associations": {
        "*.launch": "xml",
        "*.xacro": "xml"
    },
    "files.exclude": {
        "**/__pycache__": true,
        "**/*.pyc": true,
        "**/build": true,
        "**/install": true,
        "**/log": true
    }
}
EOF

# Create launch configuration for debugging
cat > /workspaces/.vscode/launch.json <<'EOF'
{
    "version": "0.2.0",
    "configurations": [
        {
            "name": "Python: Current File",
            "type": "python",
            "request": "launch",
            "program": "${file}",
            "console": "integratedTerminal"
        },
        {
            "name": "Python: Swarm Mission",
            "type": "python",
            "request": "launch",
            "program": "${workspaceFolder}/missions/main.py",
            "console": "integratedTerminal"
        }
    ]
}
EOF

# Create README for missions directory
if [[ ! -f /workspaces/missions/README.md ]]; then
    cat > /workspaces/missions/README.md <<'EOF'
# Drone Swarm Missions

This directory is for your autonomous swarm mission development.

## Getting Started

1. **Launch Simulation**: Run `swarm-launch 4` to start 4-drone simulation
2. **Develop Mission**: Create mission scripts in this directory
3. **Test**: Run your mission against the simulation
4. **Deploy**: Deploy to physical hardware (Pixhawk + Pi/Jetson)

## Helpful Commands

- `swarm-status` - Show development environment status
- `swarm-launch [N]` - Launch N-drone Gazebo simulation
- `swarm-examples` - Navigate to example missions
- `px4-home` - Navigate to PX4 Autopilot source

## Swarm Capabilities

- **Formation Flight**: Coordinated multi-drone formations
- **Leader-Follower**: Distributed command with automatic failover
- **Swarm Patterns**: Aggregation, dispersion, flocking
- **Mission Planning**: Waypoint coordination across swarm
- **Real-time Telemetry**: MAVLink communication

## Resources

- [PX4 Documentation](https://docs.px4.io)
- [MAVSDK Python](https://github.com/mavlink/MAVSDK-Python)
- [ROS2 Humble Docs](https://docs.ros.org/en/humble/)
- [ROS2swarm Patterns](https://github.com/ROS2swarm/ROS2swarm)
EOF
fi

# Create example mission template
if [[ ! -f /workspaces/missions/example_mission.py ]]; then
    cat > /workspaces/missions/example_mission.py <<'EOF'
"""
Example Drone Swarm Mission
"""
import asyncio
from mavsdk import System

async def run_mission():
    """Run a basic swarm mission"""

    # Connect to first drone
    drone = System()
    await drone.connect(system_address="udp://:14540")

    print("Waiting for drone to connect...")
    async for state in drone.core.connection_state():
        if state.is_connected:
            print("✓ Drone connected!")
            break

    # Get position
    async for position in drone.telemetry.position():
        print(f"Position: {position.latitude_deg}°, {position.longitude_deg}°")
        break

    print("\n✓ Mission template ready!")
    print("Implement your swarm logic here")

if __name__ == "__main__":
    asyncio.run(run_mission())
EOF
fi

# Create launch script for multi-drone simulation
if [[ ! -f /workspaces/scripts/launch_sim.sh ]]; then
    cat > /workspaces/scripts/launch_sim.sh <<'EOF'
#!/bin/bash
# Launch multi-drone PX4 SITL simulation

NUM_DRONES=${1:-4}

echo "Launching $NUM_DRONES drone swarm simulation..."
/opt/swarm-examples/launch_gazebo_swarm.sh $NUM_DRONES
EOF
    chmod +x /workspaces/scripts/launch_sim.sh
fi

# Set workspace permissions
chown -R vscode:vscode /workspaces

echo "Post-create setup complete!"
echo "Drone Swarm development environment ready"
echo ""
echo "Quick Start:"
echo "  1. Launch simulation: swarm-launch 4"
echo "  2. Run example: python3 /opt/swarm-examples/formation_flight.py"
echo "  3. Develop missions in: /workspaces/missions/"

# Run DBSDK post-setup hook
if [[ -x /opt/dbsdk/scripts/post-sdk-setup.sh ]]; then
    /opt/dbsdk/scripts/post-sdk-setup.sh
fi
