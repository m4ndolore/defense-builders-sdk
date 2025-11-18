# Defense Builders SDK - Foundry Platform
# Palantir Foundry Platform SDK Development Environment
# https://github.com/iotactical/defense-builders-sdk

FROM ghcr.io/iotactical/dbsdk-base:latest

LABEL org.opencontainers.image.source="https://github.com/iotactical/defense-builders-sdk"
LABEL org.opencontainers.image.description="DBSDK Foundry Platform Development Environment"
LABEL org.opencontainers.image.licenses="Apache-2.0"

# Foundry Platform specific environment
ENV DBSDK_SDK_TYPE=foundry-platform
ENV DBSDK_SDK_VERSION=1.0.0
ENV PYTHON_VERSION=3.11
ENV FOUNDRY_SDK_VERSION=1.0.0

USER root

# Install Python 3.11 and development tools
RUN apt-get update && apt-get install -y \
    # Python 3.11
    python3.11 \
    python3.11-dev \
    python3.11-venv \
    python3-pip \
    # Build essentials
    build-essential \
    # Utilities
    curl \
    git \
    vim \
    jq \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Set Python 3.11 as default
RUN update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3.11 1 \
    && update-alternatives --install /usr/bin/python python /usr/bin/python3.11 1

# Upgrade pip and install base packages
RUN python3 -m pip install --upgrade pip setuptools wheel

# Install Foundry Platform SDK and common data science tools
RUN pip install --no-cache-dir \
    foundry-platform-sdk \
    pandas \
    polars \
    pyarrow \
    jupyterlab \
    notebook \
    ipykernel \
    pydantic \
    requests \
    python-dotenv \
    black \
    flake8 \
    pytest \
    pytest-cov

# Configure Jupyter
RUN python3 -m ipykernel install --name python3 --display-name "Python 3.11 (Foundry SDK)"

# Copy Foundry Platform specific scripts
COPY scripts/ /opt/dbsdk/foundry-platform/scripts/
RUN chmod +x /opt/dbsdk/foundry-platform/scripts/*

# Create example environment template
RUN mkdir -p /opt/foundry-examples && \
    cat > /opt/foundry-examples/.env.example << 'ENVFILE'
# Foundry Platform SDK Configuration
FOUNDRY_HOSTNAME=your-stack.palantirfoundry.com
FOUNDRY_TOKEN=your-token-here

# For OAuth2 (production)
# FOUNDRY_CLIENT_ID=your-client-id
# FOUNDRY_CLIENT_SECRET=your-client-secret
ENVFILE

# Create example Python script
RUN cat > /opt/foundry-examples/quickstart.py << 'PYFILE'
"""
Foundry Platform SDK Quickstart Example
"""
import os
from foundry.v2 import FoundryClient

# Initialize client (reads from environment variables)
client = FoundryClient(
    hostname=os.getenv("FOUNDRY_HOSTNAME"),
    token=os.getenv("FOUNDRY_TOKEN"),
)

print("Foundry Platform SDK connected successfully!")
print(f"Hostname: {os.getenv('FOUNDRY_HOSTNAME')}")

# Example: List datasets (requires proper permissions)
# datasets = client.datasets.list()
# for dataset in datasets:
#     print(f"Dataset: {dataset.name}")
PYFILE

# Create example Jupyter notebook
RUN cat > /opt/foundry-examples/data_extraction.ipynb << 'NBFILE'
{
 "cells": [
  {
   "cell_type": "markdown",
   "metadata": {},
   "source": [
    "# Foundry Platform SDK - Data Extraction Example\n",
    "\n",
    "This notebook demonstrates how to extract data from Palantir Foundry using the official SDK."
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": [
    "import os\n",
    "from foundry.v2 import FoundryClient\n",
    "import pandas as pd\n",
    "\n",
    "# Load environment variables\n",
    "from dotenv import load_dotenv\n",
    "load_dotenv()"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": [
    "# Initialize Foundry client\n",
    "client = FoundryClient(\n",
    "    hostname=os.getenv(\"FOUNDRY_HOSTNAME\"),\n",
    "    token=os.getenv(\"FOUNDRY_TOKEN\"),\n",
    ")\n",
    "\n",
    "print(\"Connected to Foundry!\")"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": [
    "# Example: List available datasets\n",
    "# datasets = client.datasets.list()\n",
    "# for dataset in datasets:\n",
    "#     print(f\"Dataset: {dataset.name}\")"
   ]
  },
  {
   "cell_type": "code",
   "execution_count": null,
   "metadata": {},
   "outputs": [],
   "source": [
    "# Example: Extract data to pandas DataFrame\n",
    "# dataset_rid = \"ri.foundry.main.dataset.your-dataset-rid\"\n",
    "# df = client.datasets.download(dataset_rid).to_pandas()\n",
    "# df.head()"
   ]
  }
 ],
 "metadata": {
  "kernelspec": {
   "display_name": "Python 3.11 (Foundry SDK)",
   "language": "python",
   "name": "python3"
  },
  "language_info": {
   "name": "python",
   "version": "3.11"
  }
 },
 "nbformat": 4,
 "nbformat_minor": 4
}
NBFILE

RUN chown -R vscode:vscode /opt/foundry-examples

# Switch back to vscode user
USER vscode

# Set working directory to workspaces
WORKDIR /workspaces

# Foundry Platform specific health check
HEALTHCHECK --interval=30s --timeout=10s --start-period=10s --retries=3 \
    CMD /opt/dbsdk/foundry-platform/scripts/healthcheck-foundry.sh

# Welcome message
RUN echo 'echo "🚀 Foundry Platform SDK Development Environment Ready!"' >> ~/.bashrc && \
    echo 'echo "Python: $(python3 --version)"' >> ~/.bashrc && \
    echo 'echo "Foundry SDK: $(pip show foundry-platform-sdk 2>/dev/null | grep Version | cut -d\" \" -f2)"' >> ~/.bashrc && \
    echo 'echo "Examples: /opt/foundry-examples/"' >> ~/.bashrc && \
    echo 'echo "Start developing: Create your data extraction pipelines in /workspaces"' >> ~/.bashrc && \
    echo 'echo "Documentation: https://www.palantir.com/docs/foundry/api"' >> ~/.bashrc

CMD ["/bin/bash"]
