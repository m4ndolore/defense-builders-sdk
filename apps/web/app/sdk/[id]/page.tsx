import { notFound } from 'next/navigation';
import Navigation from '../../../components/Navigation';
import Link from 'next/link';

const sdksData: Record<string, any> = {
  'atak-civ': {
    id: 'atak-civ',
    name: 'ATAK-CIV SDK',
    tagline: 'Android Team Awareness Kit for Tactical Situational Awareness',
    description:
      'Build plugins for the leading mobile platform used by military and first responders worldwide. ATAK-CIV provides geospatial coordination, real-time data sharing, and tactical awareness capabilities.',
    category: 'Mobile Development',
    version: '5.5.0.5',
    icon: '📱',
    color: 'bg-blue-100',
    features: [
      {
        title: 'Android Plugin Development',
        description: 'Full Java/Kotlin SDK for building ATAK plugins with access to mapping, messaging, and tactical features.',
      },
      {
        title: 'Geospatial APIs',
        description: 'Real-time mapping, coordinate systems, and geographic data integration with industry-standard formats.',
      },
      {
        title: 'Team Coordination',
        description: 'Built-in CoT (Cursor-on-Target) protocol support for real-time position sharing and tactical messaging.',
      },
      {
        title: 'Multiple Versions',
        description: 'Access to v5.3.0.12, v5.4.0.21, and v5.5.0.5 for compatibility testing and gradual upgrades.',
      },
    ],
    techStack: [
      'Java 11',
      'Android SDK API 30',
      'Gradle 7.6',
      'Maven',
      'TAK Artifacts',
    ],
    templates: [
      { name: 'Basic Plugin', description: 'Quick start with essential ATAK features', time: '2-5 min' },
      { name: 'Advanced Plugin', description: 'Full CI/CD, testing, and production setup', time: '5-10 min' },
      { name: 'Custom Template', description: 'Minimal setup for experienced developers', time: '< 2 min' },
    ],
    useCases: [
      'Tactical situational awareness applications',
      'First responder coordination systems',
      'Geospatial data visualization',
      'Military communication plugins',
    ],
    documentation: 'https://github.com/deptofdefense/AndroidTacticalAssaultKit-CIV',
  },
  'foundry-platform': {
    id: 'foundry-platform',
    name: 'Foundry Platform SDK',
    tagline: 'Break Free from Vendor Lock-in with Data Liberation',
    description:
      'Official Palantir Foundry Python SDK for extracting datasets, querying ontologies, and building ETL pipelines. Own your data and integrate freely with any platform.',
    category: 'Data Platform',
    version: '1.0.0',
    icon: '🔓',
    color: 'bg-purple-100',
    features: [
      {
        title: 'Foundry API v2 Access',
        description: 'Official Python SDK with full access to datasets, ontologies, and Foundry platform features.',
      },
      {
        title: 'Data Extraction',
        description: 'Stream datasets directly to Pandas, Polars, or PyArrow DataFrames for analysis and transformation.',
      },
      {
        title: 'OAuth2 Authentication',
        description: 'Production-ready OAuth2 client credentials flow with secure token management.',
      },
      {
        title: 'JupyterLab Environment',
        description: 'Interactive notebooks for data exploration, visualization, and rapid prototyping.',
      },
    ],
    techStack: [
      'Python 3.11',
      'Foundry Platform SDK',
      'Pandas',
      'Polars',
      'PyArrow',
      'JupyterLab',
      'Pytest',
    ],
    templates: [
      { name: 'Data Extraction', description: 'Simple dataset extraction and export', time: '2-5 min' },
      { name: 'ETL Pipeline', description: 'Full transformation pipeline with CI/CD', time: '5-10 min' },
      { name: 'API Integration', description: 'Minimal setup for custom development', time: '< 2 min' },
    ],
    useCases: [
      'Data liberation from Foundry',
      'ETL pipeline development',
      'Cross-platform data integration',
      'Ontology querying and manipulation',
    ],
    documentation: 'https://www.palantir.com/docs/foundry/api',
  },
  'drone-swarm': {
    id: 'drone-swarm',
    name: 'Drone Swarm Orchestration SDK',
    tagline: 'Multi-UAV Coordination for Autonomous Operations',
    description:
      'Build autonomous drone swarms with PX4 Autopilot, ROS2, and Gazebo simulation. Formation flight, leader-follower coordination, and swarm intelligence patterns for defense applications.',
    category: 'Aerial Systems',
    version: '1.0.0',
    icon: '🚁',
    color: 'bg-emerald-100',
    features: [
      {
        title: 'PX4 Autopilot Integration',
        description: 'Industry-standard flight control software (BSD license) with full SITL simulation support.',
      },
      {
        title: 'ROS2 Humble Middleware',
        description: 'Modern robotics framework for swarm coordination, distributed messaging, and modular development.',
      },
      {
        title: 'Gazebo Simulation',
        description: 'Realistic multi-drone simulation environment supporting 4-100+ UAVs with physics and sensors.',
      },
      {
        title: 'Swarm Intelligence',
        description: 'Pre-built patterns for formation flight, leader-follower, aggregation, dispersion, and custom behaviors.',
      },
    ],
    techStack: [
      'PX4 Autopilot 1.16',
      'ROS2 Humble',
      'Gazebo Classic',
      'MAVSDK-Python',
      'MAVLink',
      'ROS2swarm',
    ],
    templates: [
      { name: '4-Drone Formation', description: 'Basic swarm simulation setup', time: '5-10 min' },
      { name: 'Autonomous Swarm', description: 'Advanced behaviors with failover', time: '10-15 min' },
      { name: 'Mission-Specific', description: 'Custom swarm for specialized missions', time: '< 5 min' },
    ],
    useCases: [
      'Autonomous swarm operations',
      'Formation flight coordination',
      'Distributed ISR missions',
      'Multi-UAV area coverage',
    ],
    documentation: 'https://docs.px4.io',
  },
};

export default function SDKDetailPage({ params }: { params: { id: string } }) {
  const sdk = sdksData[params.id];

  if (!sdk) {
    notFound();
  }

  return (
    <div className="min-h-screen bg-gray-50">
      <Navigation />

      {/* Breadcrumb */}
      <div className="bg-white border-b border-gray-200">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-4">
          <div className="flex items-center gap-2 text-sm text-gray-600">
            <Link href="/" className="hover:text-gray-900">
              SDKs
            </Link>
            <span>/</span>
            <span className="text-gray-900 font-medium">{sdk.name}</span>
          </div>
        </div>
      </div>

      {/* Hero */}
      <div className="bg-white border-b border-gray-200">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
          <div className="flex items-start gap-6">
            <div className={`w-20 h-20 ${sdk.color} rounded-2xl flex items-center justify-center text-4xl flex-shrink-0`}>
              {sdk.icon}
            </div>
            <div className="flex-grow">
              <div className="flex items-center gap-3 mb-2">
                <h1 className="text-4xl font-bold text-gray-900">{sdk.name}</h1>
                <span className="text-sm bg-gray-100 text-gray-600 px-3 py-1 rounded-full font-medium">
                  v{sdk.version}
                </span>
              </div>
              <p className="text-xl text-gray-600 mb-4">{sdk.tagline}</p>
              <p className="text-gray-600 max-w-3xl mb-6">{sdk.description}</p>
              <div className="flex gap-4">
                <button className="bg-blue-600 hover:bg-blue-700 text-white font-medium px-6 py-3 rounded-lg transition-colors">
                  Launch Environment
                </button>
                <a
                  href={sdk.documentation}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="bg-white hover:bg-gray-50 text-gray-700 font-medium px-6 py-3 rounded-lg border border-gray-300 transition-colors"
                >
                  View Docs →
                </a>
              </div>
            </div>
          </div>
        </div>
      </div>

      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        <div className="grid grid-cols-1 lg:grid-cols-3 gap-8">
          {/* Main Content */}
          <div className="lg:col-span-2 space-y-8">
            {/* Features */}
            <section className="bg-white rounded-lg border border-gray-200 p-6">
              <h2 className="text-2xl font-bold text-gray-900 mb-6">Key Features</h2>
              <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
                {sdk.features.map((feature: any) => (
                  <div key={feature.title}>
                    <h3 className="font-semibold text-gray-900 mb-2">{feature.title}</h3>
                    <p className="text-sm text-gray-600">{feature.description}</p>
                  </div>
                ))}
              </div>
            </section>

            {/* Templates */}
            <section className="bg-white rounded-lg border border-gray-200 p-6">
              <h2 className="text-2xl font-bold text-gray-900 mb-6">Available Templates</h2>
              <div className="space-y-4">
                {sdk.templates.map((template: any) => (
                  <div key={template.name} className="flex items-start justify-between p-4 bg-gray-50 rounded-lg">
                    <div>
                      <h3 className="font-semibold text-gray-900 mb-1">{template.name}</h3>
                      <p className="text-sm text-gray-600">{template.description}</p>
                    </div>
                    <span className="text-xs bg-blue-100 text-blue-700 px-2 py-1 rounded font-medium whitespace-nowrap">
                      {template.time}
                    </span>
                  </div>
                ))}
              </div>
            </section>

            {/* Use Cases */}
            <section className="bg-white rounded-lg border border-gray-200 p-6">
              <h2 className="text-2xl font-bold text-gray-900 mb-6">Common Use Cases</h2>
              <ul className="space-y-3">
                {sdk.useCases.map((useCase: string) => (
                  <li key={useCase} className="flex items-start gap-3">
                    <span className="text-blue-600 mt-1">✓</span>
                    <span className="text-gray-700">{useCase}</span>
                  </li>
                ))}
              </ul>
            </section>
          </div>

          {/* Sidebar */}
          <div className="space-y-6">
            {/* Quick Info */}
            <div className="bg-white rounded-lg border border-gray-200 p-6">
              <h3 className="font-semibold text-gray-900 mb-4">Quick Info</h3>
              <dl className="space-y-3 text-sm">
                <div>
                  <dt className="text-gray-600 mb-1">Category</dt>
                  <dd className="font-medium text-gray-900">{sdk.category}</dd>
                </div>
                <div>
                  <dt className="text-gray-600 mb-1">Latest Version</dt>
                  <dd className="font-medium text-gray-900">v{sdk.version}</dd>
                </div>
                <div>
                  <dt className="text-gray-600 mb-1">Setup Time</dt>
                  <dd className="font-medium text-gray-900">2-10 minutes</dd>
                </div>
              </dl>
            </div>

            {/* Tech Stack */}
            <div className="bg-white rounded-lg border border-gray-200 p-6">
              <h3 className="font-semibold text-gray-900 mb-4">Tech Stack</h3>
              <div className="flex flex-wrap gap-2">
                {sdk.techStack.map((tech: string) => (
                  <span key={tech} className="text-xs bg-gray-100 text-gray-700 px-3 py-1 rounded-full border border-gray-200">
                    {tech}
                  </span>
                ))}
              </div>
            </div>

            {/* CTA */}
            <div className="bg-blue-50 rounded-lg border border-blue-200 p-6">
              <h3 className="font-semibold text-gray-900 mb-2">Ready to build?</h3>
              <p className="text-sm text-gray-600 mb-4">
                Launch a fully-configured environment in minutes
              </p>
              <button className="w-full bg-blue-600 hover:bg-blue-700 text-white font-medium px-4 py-2 rounded-lg transition-colors">
                Get Started
              </button>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}

export function generateStaticParams() {
  return [
    { id: 'atak-civ' },
    { id: 'foundry-platform' },
    { id: 'drone-swarm' },
  ];
}
