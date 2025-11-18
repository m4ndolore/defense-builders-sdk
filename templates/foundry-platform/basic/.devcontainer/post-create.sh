#!/bin/bash
# Foundry Platform Basic Template - Post-Create Script

set -e

echo "Setting up Foundry Platform basic template..."

# Create project structure
mkdir -p src
mkdir -p tests
mkdir -p notebooks

# Create .env from template
if [[ ! -f .env ]]; then
    cp /opt/foundry-examples/.env.example .env
    echo "✓ Created .env file (please update with your credentials)"
fi

# Create basic extraction script
cat > src/extract.py <<'EOF'
"""
Basic Foundry data extraction script
"""
import os
from foundry.v2 import FoundryClient
from dotenv import load_dotenv

# Load environment variables
load_dotenv()

def main():
    """Extract data from Foundry"""

    # Initialize client
    client = FoundryClient(
        hostname=os.getenv("FOUNDRY_HOSTNAME"),
        token=os.getenv("FOUNDRY_TOKEN"),
    )

    print("✓ Connected to Foundry!")
    print(f"  Hostname: {os.getenv('FOUNDRY_HOSTNAME')}")

    # Add your extraction logic here

if __name__ == "__main__":
    main()
EOF

# Create requirements.txt
cat > requirements.txt <<'EOF'
foundry-platform-sdk
pandas
python-dotenv
pytest
black
flake8
EOF

# Create README
cat > README.md <<EOF
# ${PROJECT_NAME:-Foundry Data Extraction}

Basic Foundry Platform SDK project for data extraction.

## Setup

1. Update \`.env\` with your Foundry credentials
2. Install dependencies: \`pip install -r requirements.txt\`
3. Run extraction: \`python src/extract.py\`

## Development

- **Extract Data**: \`python src/extract.py\`
- **Run Tests**: \`pytest tests/\`
- **Format Code**: \`black src/\`
- **Lint Code**: \`flake8 src/\`

## Resources

- [Foundry API Docs](https://www.palantir.com/docs/foundry/api)
- [Python SDK](https://github.com/palantir/foundry-platform-python)
EOF

# Create basic test
cat > tests/test_extract.py <<'EOF'
"""
Tests for extraction pipeline
"""
import pytest

def test_placeholder():
    """Placeholder test"""
    assert True
EOF

echo "✓ Basic template setup complete!"
echo ""
echo "Next steps:"
echo "  1. Update .env with your Foundry credentials"
echo "  2. Run: python src/extract.py"
