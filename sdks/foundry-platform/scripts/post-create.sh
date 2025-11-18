#!/bin/bash
# Foundry Platform Post-Create Script
# Runs after the devcontainer is created

set -e

echo "Foundry Platform post-create initialization..."

# Create workspace structure
mkdir -p /workspaces/.vscode
mkdir -p /workspaces/pipelines
mkdir -p /workspaces/notebooks

# Copy VS Code settings for Python development
cat > /workspaces/.vscode/settings.json <<'EOF'
{
    "python.defaultInterpreterPath": "/usr/bin/python3",
    "python.formatting.provider": "black",
    "python.linting.enabled": true,
    "python.linting.flake8Enabled": true,
    "python.linting.pylintEnabled": false,
    "jupyter.notebookFileRoot": "${workspaceFolder}",
    "files.exclude": {
        "**/__pycache__": true,
        "**/.pytest_cache": true,
        "**/.ipynb_checkpoints": true,
        "**/*.pyc": true
    },
    "search.exclude": {
        "**/__pycache__": true,
        "**/.pytest_cache": true,
        "**/.ipynb_checkpoints": true,
        "**/node_modules": true
    },
    "[python]": {
        "editor.formatOnSave": true,
        "editor.codeActionsOnSave": {
            "source.organizeImports": true
        }
    }
}
EOF

# Copy Python debugger configuration
cat > /workspaces/.vscode/launch.json <<'EOF'
{
    "version": "0.2.0",
    "configurations": [
        {
            "name": "Python: Current File",
            "type": "python",
            "request": "launch",
            "program": "${file}",
            "console": "integratedTerminal",
            "envFile": "${workspaceFolder}/.env"
        },
        {
            "name": "Python: Debug Tests",
            "type": "python",
            "request": "launch",
            "module": "pytest",
            "args": [
                "-v"
            ],
            "console": "integratedTerminal",
            "envFile": "${workspaceFolder}/.env"
        }
    ]
}
EOF

# Create README for pipelines directory
if [[ ! -f /workspaces/pipelines/README.md ]]; then
    cat > /workspaces/pipelines/README.md <<'EOF'
# Foundry Data Extraction Pipelines

This directory is for your Foundry data extraction and integration pipelines.

## Getting Started

1. **Configure Credentials**: Copy `.env.example` from `/opt/foundry-examples/` to `/workspaces/.env`
2. **Update Credentials**: Edit `.env` with your Foundry hostname and token
3. **Run Examples**: Check out `/opt/foundry-examples/` for sample code
4. **Create Pipeline**: Develop your extraction pipeline here

## Helpful Commands

- `foundry-status` - Show development environment status
- `foundry-examples` - Navigate to example scripts
- `jupyter-start` - Launch Jupyter Lab
- `foundry-test` - Run tests with pytest

## Authentication

### Development (Token-based)
```python
import os
from foundry.v2 import FoundryClient

client = FoundryClient(
    hostname=os.getenv("FOUNDRY_HOSTNAME"),
    token=os.getenv("FOUNDRY_TOKEN"),
)
```

### Production (OAuth2)
```python
client = FoundryClient(
    hostname=os.getenv("FOUNDRY_HOSTNAME"),
    client_id=os.getenv("FOUNDRY_CLIENT_ID"),
    client_secret=os.getenv("FOUNDRY_CLIENT_SECRET"),
)
```

## Resources

- [Foundry API Documentation](https://www.palantir.com/docs/foundry/api)
- [Foundry Platform Python SDK](https://github.com/palantir/foundry-platform-python)
- [ioTACTICAL Documentation](https://docs.iotactical.co)
EOF
fi

# Copy example .env template to workspace
if [[ ! -f /workspaces/.env ]]; then
    cp /opt/foundry-examples/.env.example /workspaces/.env
    echo "Created .env template in /workspaces/ - please update with your credentials"
fi

# Create a sample extraction script
if [[ ! -f /workspaces/pipelines/example_extraction.py ]]; then
    cat > /workspaces/pipelines/example_extraction.py <<'EOF'
"""
Example Foundry Data Extraction Pipeline
"""
import os
from foundry.v2 import FoundryClient
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

def main():
    """Main extraction function"""

    # Initialize Foundry client
    client = FoundryClient(
        hostname=os.getenv("FOUNDRY_HOSTNAME"),
        token=os.getenv("FOUNDRY_TOKEN"),
    )

    print("Connected to Foundry!")
    print(f"Hostname: {os.getenv('FOUNDRY_HOSTNAME')}")

    # Example: List datasets (requires proper permissions)
    # datasets = client.datasets.list()
    # for dataset in datasets:
    #     print(f"Dataset: {dataset.name}")

    # Example: Download dataset to pandas DataFrame
    # dataset_rid = "ri.foundry.main.dataset.your-dataset-rid"
    # df = client.datasets.download(dataset_rid).to_pandas()
    # print(df.head())

    print("\nExtraction pipeline ready!")
    print("Uncomment the example code above to start extracting data")

if __name__ == "__main__":
    main()
EOF
fi

# Copy example Jupyter notebook to workspace
if [[ ! -f /workspaces/notebooks/data_extraction.ipynb ]]; then
    cp /opt/foundry-examples/data_extraction.ipynb /workspaces/notebooks/
    echo "Created example Jupyter notebook in /workspaces/notebooks/"
fi

# Set workspace permissions
chown -R vscode:vscode /workspaces

echo "Post-create setup complete!"
echo "Foundry Platform development environment ready"
echo "Start developing in /workspaces/pipelines/"
echo ""
echo "⚠️  Remember to update .env with your Foundry credentials!"

# Run DBSDK post-setup hook (shows telemetry disclosure)
if [[ -x /opt/dbsdk/scripts/post-sdk-setup.sh ]]; then
    /opt/dbsdk/scripts/post-sdk-setup.sh
fi
