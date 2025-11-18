#!/bin/bash
# Foundry Platform Custom Template - Post-Create Script

set -e

echo "Setting up Foundry Platform custom template..."

# Minimal setup - just create .env
if [[ ! -f .env ]]; then
    cp /opt/foundry-examples/.env.example .env
    echo "✓ Created .env file (please update with your credentials)"
fi

# Create minimal README
cat > README.md <<EOF
# ${PROJECT_NAME:-Custom Foundry Project}

Custom Foundry Platform SDK project with minimal setup.

## Setup

1. Update \`.env\` with your Foundry credentials
2. Start building your custom solution

## Resources

- [Foundry API Docs](https://www.palantir.com/docs/foundry/api)
- [Python SDK](https://github.com/palantir/foundry-platform-python)
- [Examples](/opt/foundry-examples/)
EOF

echo "✓ Custom template setup complete!"
echo ""
echo "Minimal environment ready - build your custom solution!"
