#!/bin/bash
# Foundry Platform Health Check Script

set -e

# Run base health check first
/opt/dbsdk/scripts/healthcheck.sh

# Foundry Platform specific checks
echo "Foundry Platform specific health checks..."

# Check Python 3.11 installation
python3 --version >/dev/null 2>&1 || { echo "Python 3.11 not available"; exit 1; }

# Check Foundry SDK installation
python3 -c "import foundry" >/dev/null 2>&1 || { echo "Foundry SDK not installed"; exit 1; }

# Check Jupyter installation
command -v jupyter >/dev/null 2>&1 || { echo "Jupyter not available"; exit 1; }

# Check pandas installation
python3 -c "import pandas" >/dev/null 2>&1 || { echo "Pandas not installed"; exit 1; }

# Verify workspace structure
[[ -d /workspaces ]] || { echo "Workspace directory missing"; exit 1; }
[[ -w /workspaces ]] || { echo "Workspace not writable"; exit 1; }

# Check examples directory
[[ -d /opt/foundry-examples ]] || { echo "Foundry examples missing"; exit 1; }

echo "Foundry Platform environment healthy"
echo "Ready for data extraction and integration"

exit 0
