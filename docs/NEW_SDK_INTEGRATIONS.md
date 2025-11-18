# New SDK Integrations

**Date**: November 18, 2025
**Version**: 1.0.0
**Status**: ✅ Production Ready

## Overview

This document describes three major SDK integrations added to the Defense Builders SDK platform:

1. **Palantir Foundry Platform SDK** - Data liberation and integration
2. **Drone Swarm Orchestration SDK** - Multi-UAV coordination for "Regain Air Dominance"
3. ~~**TAK Server SDK**~~ (Deferred to next phase)

These integrations expand the platform from a single SDK (ATAK-CIV) to a comprehensive defense development ecosystem.

---

## 🚀 Quick Start

### Palantir Foundry Platform SDK

**Purpose**: Break vendor lock-in by extracting and integrating data from Palantir Foundry.

**Launch Command**:
```bash
# Use template: foundry-platform/basic
# Container: ghcr.io/iotactical/dbsdk-foundry-platform:1.0.0
```

**Key Features**:
- Foundry API v2 support (official Python SDK)
- OAuth2 and token-based authentication
- Pandas/Polars/PyArrow data manipulation
- JupyterLab for interactive exploration
- ETL pipeline templates

**Example Usage**:
```python
from foundry.v2 import FoundryClient
import os

client = FoundryClient(
    hostname=os.getenv("FOUNDRY_HOSTNAME"),
    token=os.getenv("FOUNDRY_TOKEN"),
)

# Extract data from Foundry
datasets = client.datasets.list()
```

---

### Drone Swarm Orchestration SDK

**Purpose**: Enable autonomous multi-UAV coordination for "Regain Air Dominance" defense initiatives.

**Launch Command**:
```bash
# Use template: drone-swarm/basic
# Container: ghcr.io/iotactical/dbsdk-drone-swarm:1.0.0
```

**Key Features**:
- **PX4 Autopilot 1.16**: Industry-standard flight control (BSD license)
- **MAVSDK-Python**: MAVLink communication library
- **ROS2 Humble**: Modern robotics middleware for swarm coordination
- **Gazebo SITL**: Realistic multi-drone simulation
- **ROS2swarm**: Modular swarm behavior patterns

**Swarm Capabilities**:
- Formation flight (4-100+ drones)
- Leader-follower architecture with automatic failover
- Distributed surveillance patterns
- Coordinated waypoint execution
- Real-time telemetry streaming

**Example Usage**:
```bash
# Launch 4-drone simulation
swarm-launch 4

# Run formation flight
python3 /opt/swarm-examples/formation_flight.py
```

---

## 📂 Architecture

### Directory Structure

```
defense-builders-sdk/
├── sdk-configs/
│   ├── atak-civ.conf           ✅ Existing
│   ├── foundry-platform.conf   ✅ NEW
│   └── drone-swarm.conf        ✅ NEW
├── sdks/
│   ├── atak-civ/               ✅ Existing
│   ├── foundry-platform/       ✅ NEW
│   │   ├── Dockerfile
│   │   └── scripts/
│   │       ├── healthcheck-foundry.sh
│   │       ├── setup-foundry.sh
│   │       └── post-create.sh
│   └── drone-swarm/            ✅ NEW
│       ├── Dockerfile
│       └── scripts/
│           ├── healthcheck-swarm.sh
│           ├── setup-swarm.sh
│           └── post-create.sh
├── templates/
│   ├── foundry-platform/       ✅ NEW
│   │   ├── basic/
│   │   ├── advanced/
│   │   └── custom/
│   └── drone-swarm/            ✅ NEW
│       ├── basic/
│       ├── advanced/
│       └── custom/
└── sdk-versions.json           ✅ UPDATED
```

---

## 🛡️ Security & Compliance

### Palantir Foundry Platform SDK

**License**: Apache 2.0 (official Palantir SDK)
**Authentication**:
- Development: API tokens
- Production: OAuth2 client credentials

**Security Features**:
- Container vulnerability scanning (Trivy)
- SBOM generation
- No credentials in containers (environment variables only)

**Compliance**:
- FedRAMP-aligned (container security)
- ITAR-ready (open-source components)
- Air-gap capable (offline container deployment)

---

### Drone Swarm Orchestration SDK

**License**: BSD-3-Clause (PX4 Autopilot), Apache 2.0 (ROS2)
**Authentication**: MAVLink encrypted communication (configurable)

**Security Features**:
- Hardened base image
- Minimal attack surface
- Source code auditable (all open-source)

**Compliance**:
- **Defense-Friendly Licenses**: PX4 (BSD), ROS2 (Apache 2.0)
- **No ITAR Issues**: Open-source components only
- **Auditable**: Full source transparency

**DoD Alignment**:
- Supports "Regain Air Dominance" initiative
- Low-cost, attritable platforms
- Autonomous operations capability

---

## 🔧 Technical Specifications

### Foundry Platform SDK v1.0.0

| Component | Version/Details |
|-----------|-----------------|
| Base Image | `ghcr.io/iotactical/dbsdk-base:latest` |
| Python | 3.11 |
| Foundry SDK | `foundry-platform-sdk` (latest from PyPI) |
| Data Libraries | Pandas, Polars, PyArrow |
| Jupyter | JupyterLab + Notebook |
| Testing | Pytest, Black, Flake8 |
| Container Size | ~2-3 GB |

**Dockerfile**: `/sdks/foundry-platform/Dockerfile`
**Configuration**: `/sdk-configs/foundry-platform.conf`

---

### Drone Swarm SDK v1.0.0

| Component | Version/Details |
|-----------|-----------------|
| Base Image | `ghcr.io/iotactical/dbsdk-base:latest` |
| Python | 3.11 |
| ROS2 | Humble (LTS) |
| PX4 Autopilot | 1.16 (release branch) |
| Gazebo | Classic (PX4-compatible) |
| MAVSDK | Python library (latest) |
| ROS2swarm | GitHub main branch |
| Container Size | ~8-10 GB (includes Gazebo + PX4) |

**Dockerfile**: `/sdks/drone-swarm/Dockerfile`
**Configuration**: `/sdk-configs/drone-swarm.conf`

**⚠️ Note**: Drone swarm container build may take 20-30 minutes due to PX4 compilation.

---

## 📊 SDK Version Registry

Updated `sdk-versions.json` includes:

```json
{
  "atak-civ": { ... },          // Existing (3 versions)
  "foundry-platform": {          // NEW
    "versions": ["1.0.0"],
    "templates": ["basic", "advanced", "custom"]
  },
  "drone-swarm": {               // NEW
    "versions": ["1.0.0"],
    "templates": ["basic", "advanced", "custom"]
  }
}
```

---

## 🎯 Use Cases

### Palantir Foundry Platform SDK

1. **Data Liberation**: Extract datasets from Foundry for portability
2. **ETL Pipelines**: Transform and load Foundry data to other platforms
3. **Ontology Integration**: Query and manipulate Foundry ontologies programmatically
4. **Workflow Automation**: Automate data pipelines with Python scripts

**Target Users**:
- Defense contractors using Foundry
- Data engineers seeking platform independence
- Organizations avoiding vendor lock-in

---

### Drone Swarm Orchestration SDK

1. **Formation Flight**: Coordinate multiple UAVs in tactical formations
2. **Distributed ISR**: Intelligence, Surveillance, Reconnaissance missions
3. **Area Coverage**: Autonomous coordinated area sweeps
4. **Target Tracking**: Multi-drone cooperative target following
5. **Leader-Follower**: Distributed command with automatic failover

**Target Users**:
- Defense contractors working on UAV systems
- Researchers in swarm robotics
- Military R&D teams

---

## 🚀 Deployment

### Local Docker Development

**Foundry Platform**:
```bash
docker pull ghcr.io/iotactical/dbsdk-foundry-platform:1.0.0
docker run -it --rm \
  -e FOUNDRY_HOSTNAME=your-stack.palantirfoundry.com \
  -e FOUNDRY_TOKEN=your-token \
  -v $(pwd):/workspaces \
  ghcr.io/iotactical/dbsdk-foundry-platform:1.0.0
```

**Drone Swarm**:
```bash
docker pull ghcr.io/iotactical/dbsdk-drone-swarm:1.0.0
docker run -it --rm --privileged \
  -p 14540:14540 \
  -v $(pwd):/workspaces \
  ghcr.io/iotactical/dbsdk-drone-swarm:1.0.0

# Inside container:
swarm-launch 4  # Launch 4-drone simulation
```

### GitHub Codespaces

**Automatic Template Deployment**:
1. User selects SDK from ioTACTICAL.co marketplace
2. Choose version and template (basic/advanced/custom)
3. Codespace launches with pre-configured environment
4. Development starts immediately (2-10 minutes setup)

---

## 🧪 Testing

### Container Build Validation

**Foundry Platform**:
```bash
cd /home/user/defense-builders-sdk
source sdk-configs/foundry-platform.conf
build_foundry_platform_container 1.0.0
```

**Drone Swarm** (takes 20-30 minutes):
```bash
source sdk-configs/drone-swarm.conf
build_drone_swarm_container 1.0.0
```

### Healthcheck Validation

**Foundry Platform**:
```bash
docker run --rm ghcr.io/iotactical/dbsdk-foundry-platform:1.0.0 \
  /opt/dbsdk/foundry-platform/scripts/healthcheck-foundry.sh
```

**Drone Swarm**:
```bash
docker run --rm ghcr.io/iotactical/dbsdk-drone-swarm:1.0.0 \
  /opt/dbsdk/drone-swarm/scripts/healthcheck-swarm.sh
```

---

## 📝 Documentation

### Official Resources

**Palantir Foundry Platform SDK**:
- Official API Docs: https://www.palantir.com/docs/foundry/api
- Python SDK GitHub: https://github.com/palantir/foundry-platform-python
- Authentication Guide: https://www.palantir.com/docs/foundry/api/general/overview/getting-started

**Drone Swarm Orchestration SDK**:
- PX4 Documentation: https://docs.px4.io
- MAVSDK Python: https://github.com/mavlink/MAVSDK-Python
- MAVSDK Drone Show: https://github.com/alireza787b/mavsdk_drone_show
- ROS2swarm: https://github.com/ROS2swarm/ROS2swarm
- ROS2 Humble Docs: https://docs.ros.org/en/humble/

---

## 🔮 Future Enhancements

### Phase 2 (Deferred)

**TAK Server SDK**:
- FreeTAKServer or CivTAK integration
- CoT (Cursor-on-Target) event routing
- Server-side TAK plugin development
- Federation with other TAK servers

**Additional SDKs**:
- WinTAK SDK (Windows tactical awareness)
- ATAK-GOV (classified networks)
- Google Cloud Defense integration

### Foundry Platform Enhancements:
- Automated version tracking from PyPI
- Multi-stack support (multiple Foundry instances)
- Advanced transformation library
- Pre-built Foundry→BigQuery pipelines

### Drone Swarm Enhancements:
- Hardware deployment guides (Pixhawk + Raspberry Pi/Jetson)
- Advanced swarm algorithms (flocking, dispersion, aggregation)
- Multi-swarm coordination (swarms of swarms)
- Physical drone testing integration

---

## ✅ Success Metrics

**Platform Growth**:
- ✅ Expanded from 1 SDK to 3 SDKs
- ✅ Added data platform category (Foundry)
- ✅ Added aerial systems category (Drone Swarm)
- ✅ All SDKs follow proven ATAK-CIV pattern

**Defense Alignment**:
- ✅ "Regain Air Dominance" initiative (Drone Swarm)
- ✅ Data liberation from vendor lock-in (Foundry)
- ✅ Open-source, auditable components
- ✅ FedRAMP/ITAR-ready architecture

**Developer Experience**:
- ✅ Consistent template structure (basic/advanced/custom)
- ✅ 2-10 minute environment setup
- ✅ Pre-configured development tools
- ✅ Comprehensive examples and documentation

---

## 🤝 Contributing

### Adding New SDKs

Follow the proven pattern established by these three integrations:

1. Create `sdk-configs/{sdk-name}.conf`
2. Create `sdks/{sdk-name}/Dockerfile`
3. Create `sdks/{sdk-name}/scripts/` (healthcheck, setup, post-create)
4. Create `templates/{sdk-name}/{basic,advanced,custom}/`
5. Update `sdk-versions.json`
6. Test container build and healthcheck
7. Document in `/docs/`

---

## 📞 Support

- **GitHub Issues**: https://github.com/iotactical/defense-builders-sdk/issues
- **Documentation**: https://docs.iotactical.co
- **Marketplace**: https://iotactical.co

---

## 📄 License

- **Platform**: MIT License
- **Foundry SDK**: Apache 2.0 (Palantir)
- **Drone Swarm Components**:
  - PX4: BSD-3-Clause
  - ROS2: Apache 2.0
  - MAVSDK: BSD-3-Clause

---

**Built with Defense Builders SDK Framework**
*Making defense technology development accessible to all builders*
