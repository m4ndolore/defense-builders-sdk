#!/bin/bash
# Foundry Platform Environment Setup Script

set -e

echo "Setting up Foundry Platform development environment..."

# Verify Python 3.11 installation
python_version=$(python3 --version 2>&1 | cut -d' ' -f2)
echo "Python version: $python_version"

# Verify Foundry SDK installation
foundry_version=$(pip show foundry-platform-sdk 2>/dev/null | grep Version | cut -d' ' -f2)
echo "Foundry SDK version: $foundry_version"

# Verify Jupyter installation
jupyter_version=$(jupyter --version 2>&1 | head -n 1)
echo "$jupyter_version"

# Set up Git configuration for the container
git config --system user.name "Foundry Developer"
git config --system user.email "developer@iotactical.co"
git config --system init.defaultBranch main

# Create helpful aliases
cat >> /etc/bash.bashrc <<'EOF'

# Foundry Platform Development Aliases
alias foundry-examples='cd /opt/foundry-examples'
alias jupyter-start='jupyter lab --ip=0.0.0.0 --port=8888 --no-browser --allow-root'
alias foundry-test='pytest -v'

# Show Foundry development status
foundry-status() {
    echo "Foundry Platform Development Environment Status"
    echo "============================================="
    echo "Python: $(python3 --version | cut -d' ' -f2)"
    echo "Foundry SDK: $(pip show foundry-platform-sdk 2>/dev/null | grep Version | cut -d' ' -f2)"
    echo "JupyterLab: $(jupyter --version 2>&1 | grep jupyter-lab | cut -d' ' -f3)"
    echo "Examples: /opt/foundry-examples"
    echo ""
    if [[ -f .env ]]; then
        echo "Configuration: .env file found ✓"
        if grep -q "FOUNDRY_HOSTNAME=your-stack" .env 2>/dev/null; then
            echo "⚠️  Warning: Please update .env with your Foundry credentials"
        else
            echo "✓ Configuration appears to be customized"
        fi
    else
        echo "⚠️  Warning: No .env file found. Copy from /opt/foundry-examples/.env.example"
    fi
    echo ""
    echo "Ready for data extraction and integration!"
}

EOF

echo "Foundry Platform environment setup complete!"
echo "Ready for data extraction and integration"
