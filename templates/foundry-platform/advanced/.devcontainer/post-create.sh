#!/bin/bash
# Foundry Platform Advanced Template - Post-Create Script

set -e

echo "Setting up Foundry Platform advanced template..."

# Create comprehensive project structure
mkdir -p src/{extractors,transformers,loaders}
mkdir -p tests/{unit,integration}
mkdir -p notebooks
mkdir -p docs
mkdir -p .github/workflows

# Create .env from template
if [[ ! -f .env ]]; then
    cp /opt/foundry-examples/.env.example .env
    echo "✓ Created .env file (please update with your credentials)"
fi

# Create advanced extraction pipeline
cat > src/pipeline.py <<'EOF'
"""
Advanced Foundry ETL Pipeline
"""
import os
from typing import Optional
import pandas as pd
from foundry.v2 import FoundryClient
from dotenv import load_dotenv

load_dotenv()

class FoundryPipeline:
    """ETL Pipeline for Foundry data"""

    def __init__(self):
        self.client = FoundryClient(
            hostname=os.getenv("FOUNDRY_HOSTNAME"),
            token=os.getenv("FOUNDRY_TOKEN"),
        )

    def extract(self, dataset_rid: str) -> pd.DataFrame:
        """Extract data from Foundry dataset"""
        # Implement extraction logic
        pass

    def transform(self, df: pd.DataFrame) -> pd.DataFrame:
        """Transform extracted data"""
        # Implement transformation logic
        pass

    def load(self, df: pd.DataFrame, destination: str):
        """Load transformed data to destination"""
        # Implement loading logic
        pass

    def run(self, dataset_rid: str):
        """Run complete ETL pipeline"""
        df = self.extract(dataset_rid)
        df = self.transform(df)
        self.load(df, "output")

if __name__ == "__main__":
    pipeline = FoundryPipeline()
    # pipeline.run("your-dataset-rid")
EOF

# Create configuration management
cat > src/config.py <<'EOF'
"""
Configuration management
"""
import os
from typing import Optional
from pydantic import BaseSettings

class Config(BaseSettings):
    """Application configuration"""

    foundry_hostname: str
    foundry_token: Optional[str] = None
    foundry_client_id: Optional[str] = None
    foundry_client_secret: Optional[str] = None

    class Config:
        env_file = ".env"

config = Config()
EOF

# Create pytest configuration
cat > pytest.ini <<'EOF'
[pytest]
testpaths = tests
python_files = test_*.py
python_classes = Test*
python_functions = test_*
addopts = -v --tb=short --strict-markers
EOF

# Create requirements.txt with full stack
cat > requirements.txt <<'EOF'
foundry-platform-sdk
pandas
polars
pyarrow
pydantic
python-dotenv
pytest
pytest-cov
black
flake8
mypy
EOF

# Create Makefile for common tasks
cat > Makefile <<'EOF'
.PHONY: install test lint format clean

install:
	pip install -r requirements.txt

test:
	pytest tests/ -v

coverage:
	pytest tests/ --cov=src --cov-report=html

lint:
	flake8 src/ tests/
	mypy src/

format:
	black src/ tests/

clean:
	find . -type d -name __pycache__ -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
	rm -rf .pytest_cache htmlcov .mypy_cache
EOF

# Create GitHub Actions workflow
cat > .github/workflows/ci.yml <<'EOF'
name: CI

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-python@v4
        with:
          python-version: '3.11'
      - run: pip install -r requirements.txt
      - run: pytest tests/
      - run: flake8 src/ tests/
EOF

# Create comprehensive README
cat > README.md <<EOF
# ${PROJECT_NAME:-Foundry ETL Pipeline}

Advanced Foundry Platform SDK project with complete ETL pipeline, testing, and CI/CD.

## Features

- 🚀 Full ETL pipeline (Extract, Transform, Load)
- 🧪 Comprehensive testing with pytest
- 🔧 Code quality tools (Black, Flake8, mypy)
- 📊 Jupyter notebooks for exploration
- 🔄 CI/CD with GitHub Actions

## Setup

\`\`\`bash
# Install dependencies
make install

# Update .env with your Foundry credentials
cp .env.example .env
# Edit .env
\`\`\`

## Development

\`\`\`bash
# Run pipeline
python src/pipeline.py

# Run tests
make test

# Run tests with coverage
make coverage

# Format code
make format

# Lint code
make lint

# Clean artifacts
make clean
\`\`\`

## Project Structure

\`\`\`
.
├── src/
│   ├── extractors/       # Data extraction modules
│   ├── transformers/     # Data transformation logic
│   ├── loaders/          # Data loading modules
│   ├── pipeline.py       # Main ETL pipeline
│   └── config.py         # Configuration management
├── tests/
│   ├── unit/             # Unit tests
│   └── integration/      # Integration tests
├── notebooks/            # Jupyter notebooks
├── docs/                 # Documentation
└── .github/workflows/    # CI/CD pipelines
\`\`\`

## Resources

- [Foundry API Docs](https://www.palantir.com/docs/foundry/api)
- [Python SDK](https://github.com/palantir/foundry-platform-python)
EOF

# Create sample tests
cat > tests/unit/test_pipeline.py <<'EOF'
"""
Unit tests for pipeline
"""
import pytest
from src.pipeline import FoundryPipeline

def test_pipeline_creation():
    """Test pipeline can be created"""
    pipeline = FoundryPipeline()
    assert pipeline is not None
EOF

cat > tests/integration/test_integration.py <<'EOF'
"""
Integration tests
"""
import pytest

@pytest.mark.skip(reason="Requires Foundry credentials")
def test_foundry_connection():
    """Test connection to Foundry"""
    pass
EOF

echo "✓ Advanced template setup complete!"
echo ""
echo "Next steps:"
echo "  1. Update .env with your Foundry credentials"
echo "  2. Run: make install"
echo "  3. Run: make test"
echo "  4. Develop your ETL pipeline in src/"
