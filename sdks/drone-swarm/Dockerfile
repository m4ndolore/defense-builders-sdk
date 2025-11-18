# Defense Builders SDK - Drone Swarm Orchestration
# Multi-UAV Coordination and Autonomous Swarm Operations
# https://github.com/iotactical/defense-builders-sdk

FROM ghcr.io/iotactical/dbsdk-base:latest

LABEL org.opencontainers.image.source="https://github.com/iotactical/defense-builders-sdk"
LABEL org.opencontainers.image.description="DBSDK Drone Swarm Orchestration Environment"
LABEL org.opencontainers.image.licenses="BSD-3-Clause"

# Drone Swarm specific environment
ENV DBSDK_SDK_TYPE=drone-swarm
ENV DBSDK_SDK_VERSION=1.0.0
ENV PYTHON_VERSION=3.11
ENV ROS_DISTRO=humble
ENV GAZEBO_VERSION=harmonic
ENV PX4_VERSION=1.16

# Prevent interactive prompts during installation
ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=UTC

USER root

# Install basic dependencies
RUN apt-get update && apt-get install -y \
    curl \
    gnupg2 \
    lsb-release \
    software-properties-common \
    wget \
    git \
    build-essential \
    cmake \
    python3-pip \
    python3-dev \
    python3-setuptools \
    vim \
    && rm -rf /var/lib/apt/lists/*

# Add ROS2 Humble repository
RUN curl -sSL https://raw.githubusercontent.com/ros/rosdistro/master/ros.key -o /usr/share/keyrings/ros-archive-keyring.gpg && \
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/ros-archive-keyring.gpg] http://packages.ros.org/ros2/ubuntu $(lsb_release -cs) main" | tee /etc/apt/sources.list.d/ros2.list > /dev/null

# Install ROS2 Humble base
RUN apt-get update && apt-get install -y \
    ros-humble-desktop \
    ros-humble-ros-base \
    ros-dev-tools \
    python3-colcon-common-extensions \
    python3-rosdep \
    && rm -rf /var/lib/apt/lists/*

# Initialize rosdep
RUN rosdep init || true && \
    rosdep update

# Install Gazebo dependencies (using Gazebo Classic for PX4 compatibility)
RUN apt-get update && apt-get install -y \
    gazebo \
    libgazebo-dev \
    gazebo-plugin-base \
    ros-humble-gazebo-ros-pkgs \
    && rm -rf /var/lib/apt/lists/*

# Install PX4 Autopilot dependencies
RUN apt-get update && apt-get install -y \
    ninja-build \
    exiftool \
    astyle \
    lcov \
    libgtest-dev \
    libgmock-dev \
    clang \
    clang-format \
    ant \
    openjdk-11-jdk \
    protobuf-compiler \
    libprotobuf-dev \
    libprotoc-dev \
    python3-empy \
    python3-jinja2 \
    python3-toml \
    python3-numpy \
    python3-yaml \
    python3-dev \
    libxml2-dev \
    libxml2-utils \
    xsltproc \
    libgeographic-dev \
    geographiclib-tools \
    && rm -rf /var/lib/apt/lists/*

# Clone and build PX4 Autopilot
RUN git clone https://github.com/PX4/PX4-Autopilot.git --recursive --branch release/1.16 /opt/px4 && \
    cd /opt/px4 && \
    DONT_RUN=1 bash ./Tools/setup/ubuntu.sh && \
    make px4_sitl gazebo-classic

# Install MAVSDK-Python and dependencies
RUN pip3 install --no-cache-dir \
    mavsdk \
    aioconsole \
    pymavlink \
    numpy \
    matplotlib

# Install additional Python tools for swarm development
RUN pip3 install --no-cache-dir \
    pandas \
    scipy \
    transforms3d \
    pyquaternion

# Clone ROS2swarm repository (optional, for modular swarm patterns)
RUN git clone https://github.com/ROS2swarm/ROS2swarm.git /opt/ros2swarm || echo "ROS2swarm clone optional"

# Set up environment variables for PX4
ENV PX4_HOME=/opt/px4
ENV GAZEBO_MODEL_PATH=/opt/px4/Tools/simulation/gazebo-classic/sitl_gazebo-classic/models:${GAZEBO_MODEL_PATH}
ENV GAZEBO_PLUGIN_PATH=/opt/px4/build/px4_sitl_default/build_gazebo-classic:${GAZEBO_PLUGIN_PATH}
ENV LD_LIBRARY_PATH=/opt/px4/build/px4_sitl_default/build_gazebo-classic:${LD_LIBRARY_PATH}

# Copy Drone Swarm specific scripts
COPY scripts/ /opt/dbsdk/drone-swarm/scripts/
RUN chmod +x /opt/dbsdk/drone-swarm/scripts/*

# Create example swarm missions directory
RUN mkdir -p /opt/swarm-examples

# Create basic 4-drone formation example
RUN cat > /opt/swarm-examples/formation_flight.py <<'EOF'
"""
Basic 4-drone formation flight example using MAVSDK
"""
import asyncio
from mavsdk import System

async def run():
    """Run a basic formation flight"""

    # Create 4 drone instances
    drones = []
    for i in range(4):
        drone = System(mavsdk_server_address="localhost", port=50040 + i)
        await drone.connect(system_address=f"udp://:14540")
        drones.append(drone)

    print("✓ Connected to 4 drones")
    print("Formation flight ready - implement your swarm logic here!")

if __name__ == "__main__":
    asyncio.run(run())
EOF

# Create Gazebo multi-drone launch script
RUN cat > /opt/swarm-examples/launch_gazebo_swarm.sh <<'EOF'
#!/bin/bash
# Launch Gazebo with multiple PX4 SITL instances

# Number of drones
NUM_DRONES=${1:-4}

echo "Launching $NUM_DRONES drone swarm in Gazebo..."

cd /opt/px4

# Launch Gazebo with first drone
DONT_RUN=1 make px4_sitl gazebo-classic &
sleep 5

# Spawn additional drones
for i in $(seq 1 $((NUM_DRONES-1))); do
    DONT_RUN=1 PX4_SIM_MODEL=iris_$i make px4_sitl gazebo-classic___iris &
    sleep 2
done

echo "✓ Swarm simulation launched!"
echo "Connect to drones on ports 14540-14543"
wait
EOF

RUN chmod +x /opt/swarm-examples/launch_gazebo_swarm.sh

# Create README for examples
RUN cat > /opt/swarm-examples/README.md <<'EOF'
# Drone Swarm Examples

## Quick Start

### 1. Launch Gazebo Simulation (4 drones)
```bash
./launch_gazebo_swarm.sh 4
```

### 2. Run Formation Flight
```bash
python3 formation_flight.py
```

## Components

- **PX4 Autopilot**: /opt/px4
- **ROS2 Humble**: source /opt/ros/humble/setup.bash
- **MAVSDK**: Python library for drone control
- **ROS2swarm**: /opt/ros2swarm (optional patterns)

## Resources

- [PX4 Documentation](https://docs.px4.io)
- [MAVSDK Python](https://github.com/mavlink/MAVSDK-Python)
- [ROS2 Docs](https://docs.ros.org/en/humble/)
EOF

# Source ROS2 in bashrc
RUN echo 'source /opt/ros/humble/setup.bash' >> /etc/bash.bashrc && \
    echo 'export PX4_HOME=/opt/px4' >> /etc/bash.bashrc

# Create useful aliases
RUN cat >> /etc/bash.bashrc <<'EOF'

# Drone Swarm Development Aliases
alias swarm-launch='cd /opt/swarm-examples && ./launch_gazebo_swarm.sh'
alias swarm-examples='cd /opt/swarm-examples'
alias px4-home='cd /opt/px4'

# Show swarm development status
swarm-status() {
    echo "Drone Swarm Development Environment Status"
    echo "=========================================="
    echo "ROS2: $ROS_DISTRO"
    echo "PX4: /opt/px4"
    echo "Gazebo: $(gazebo --version 2>&1 | head -n 1)"
    echo "MAVSDK: $(pip3 show mavsdk 2>/dev/null | grep Version | cut -d' ' -f2)"
    echo "Examples: /opt/swarm-examples"
    echo ""
    echo "Ready for autonomous swarm operations!"
}

EOF

RUN chown -R vscode:vscode /opt/swarm-examples /opt/px4 || true

# Switch back to vscode user
USER vscode

# Set working directory
WORKDIR /workspaces

# Health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=60s --retries=3 \
    CMD /opt/dbsdk/drone-swarm/scripts/healthcheck-swarm.sh

# Welcome message
RUN echo 'echo "🚁 Drone Swarm SDK Development Environment Ready!"' >> ~/.bashrc && \
    echo 'echo "ROS2: $ROS_DISTRO | PX4: /opt/px4"' >> ~/.bashrc && \
    echo 'echo "Examples: /opt/swarm-examples/"' >> ~/.bashrc && \
    echo 'echo "Launch simulation: swarm-launch"' >> ~/.bashrc && \
    echo 'echo "Documentation: https://docs.px4.io"' >> ~/.bashrc

CMD ["/bin/bash"]
