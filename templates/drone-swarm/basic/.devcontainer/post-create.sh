#!/bin/bash
set -e
echo "Setting up basic drone swarm project..."
mkdir -p missions
cp /opt/swarm-examples/formation_flight.py missions/
echo "✓ Basic swarm template ready - start with: swarm-launch 4"
