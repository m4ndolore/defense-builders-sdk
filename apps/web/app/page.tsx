'use client';

import { useState } from 'react';
import Navigation from '../components/Navigation';
import FilterBar from '../components/FilterBar';
import SDKCard from '../components/SDKCard';

const sdks = [
  {
    id: 'atak-civ',
    name: 'ATAK-CIV SDK',
    description: 'Android Team Awareness Kit for tactical situational awareness. Build plugins for the leading mobile platform used by military and first responders.',
    category: 'Mobile Development',
    categoryId: 'mobile',
    version: '5.5.0.5',
    tags: ['Android', 'Java', 'Tactical Awareness', 'Geospatial'],
    icon: '📱',
    color: 'bg-blue-100',
  },
  {
    id: 'foundry-platform',
    name: 'Foundry Platform SDK',
    description: 'Palantir Foundry data extraction and integration. Break vendor lock-in with official SDK for accessing datasets, ontologies, and pipelines.',
    category: 'Data Platform',
    categoryId: 'data',
    version: '1.0.0',
    tags: ['Python', 'Data Liberation', 'ETL', 'Palantir'],
    icon: '🔓',
    color: 'bg-purple-100',
  },
  {
    id: 'drone-swarm',
    name: 'Drone Swarm SDK',
    description: 'Multi-UAV coordination for autonomous operations. PX4 Autopilot + ROS2 + Gazebo simulation for formation flight and swarm intelligence.',
    category: 'Aerial Systems',
    categoryId: 'aerial',
    version: '1.0.0',
    tags: ['ROS2', 'PX4', 'Autonomous', 'Swarm Intelligence'],
    icon: '🚁',
    color: 'bg-emerald-100',
  },
];

export default function HomePage() {
  const [activeCategory, setActiveCategory] = useState('all');

  const filteredSDKs =
    activeCategory === 'all'
      ? sdks
      : sdks.filter((sdk) => sdk.categoryId === activeCategory);

  return (
    <div className="min-h-screen bg-gray-50">
      <Navigation />

      {/* Hero Section */}
      <div className="bg-white border-b border-gray-200">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-16">
          <div className="text-center max-w-3xl mx-auto">
            <h1 className="text-4xl md:text-5xl font-bold text-gray-900 mb-4">
              Defense Tech Development,
              <br />
              <span className="text-blue-600">Ready in Minutes</span>
            </h1>
            <p className="text-lg text-gray-600 mb-8">
              Pre-configured SDKs for ATAK, Foundry, drone swarms, and more. Launch fully-equipped
              development environments instantly. No setup, no configuration—just build.
            </p>
            <div className="flex justify-center gap-4">
              <button className="bg-blue-600 hover:bg-blue-700 text-white font-medium px-6 py-3 rounded-lg transition-colors">
                Browse SDKs ↓
              </button>
              <button className="bg-white hover:bg-gray-50 text-gray-700 font-medium px-6 py-3 rounded-lg border border-gray-300 transition-colors">
                View Documentation
              </button>
            </div>
          </div>
        </div>
      </div>

      {/* Filter Bar */}
      <FilterBar activeCategory={activeCategory} onCategoryChange={setActiveCategory} />

      {/* SDK Grid */}
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
        {/* Stats */}
        <div className="mb-8">
          <p className="text-sm text-gray-600">
            Showing <span className="font-semibold">{filteredSDKs.length}</span>{' '}
            {filteredSDKs.length === 1 ? 'SDK' : 'SDKs'}
          </p>
        </div>

        {/* SDK Cards Grid */}
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
          {filteredSDKs.map((sdk) => (
            <SDKCard key={sdk.id} {...sdk} />
          ))}
        </div>

        {/* Empty State */}
        {filteredSDKs.length === 0 && (
          <div className="text-center py-12">
            <p className="text-gray-500">No SDKs found in this category.</p>
          </div>
        )}
      </div>

      {/* Value Props Section */}
      <div className="bg-white border-t border-gray-200 mt-20">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-16">
          <div className="grid grid-cols-1 md:grid-cols-3 gap-8">
            <div>
              <div className="text-3xl mb-3">⚡</div>
              <h3 className="font-semibold text-lg text-gray-900 mb-2">Instant Launch</h3>
              <p className="text-gray-600 text-sm">
                Launch fully-configured development environments in 2-10 minutes. Skip days of
                setup and start building immediately.
              </p>
            </div>
            <div>
              <div className="text-3xl mb-3">🔒</div>
              <h3 className="font-semibold text-lg text-gray-900 mb-2">
                Defense-Grade Security
              </h3>
              <p className="text-gray-600 text-sm">
                FedRAMP-aligned containers, SBOM generation, and vulnerability scanning. ITAR-ready
                with air-gap deployment options.
              </p>
            </div>
            <div>
              <div className="text-3xl mb-3">🎯</div>
              <h3 className="font-semibold text-lg text-gray-900 mb-2">Battle-Tested SDKs</h3>
              <p className="text-gray-600 text-sm">
                Official SDKs from leading defense tech platforms. Templates, examples, and best
                practices included.
              </p>
            </div>
          </div>
        </div>
      </div>

      {/* CTA Section */}
      <div className="bg-blue-600 border-t border-blue-700">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-16 text-center">
          <h2 className="text-3xl font-bold text-white mb-4">Ready to build?</h2>
          <p className="text-blue-100 mb-8 text-lg">
            Join defense contractors and builders shipping faster with ready-to-use SDKs.
          </p>
          <button className="bg-white hover:bg-gray-100 text-blue-600 font-medium px-8 py-3 rounded-lg transition-colors">
            Get Started Free
          </button>
        </div>
      </div>

      {/* Footer */}
      <footer className="bg-gray-900 text-gray-400 py-12">
        <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
          <div className="grid grid-cols-2 md:grid-cols-4 gap-8 mb-8">
            <div>
              <h4 className="text-white font-semibold mb-4">Product</h4>
              <ul className="space-y-2 text-sm">
                <li>
                  <a href="/sdks" className="hover:text-white">
                    SDKs
                  </a>
                </li>
                <li>
                  <a href="/pricing" className="hover:text-white">
                    Pricing
                  </a>
                </li>
                <li>
                  <a href="/docs" className="hover:text-white">
                    Documentation
                  </a>
                </li>
              </ul>
            </div>
            <div>
              <h4 className="text-white font-semibold mb-4">Company</h4>
              <ul className="space-y-2 text-sm">
                <li>
                  <a href="/about" className="hover:text-white">
                    About
                  </a>
                </li>
                <li>
                  <a href="/blog" className="hover:text-white">
                    Blog
                  </a>
                </li>
                <li>
                  <a href="/careers" className="hover:text-white">
                    Careers
                  </a>
                </li>
              </ul>
            </div>
            <div>
              <h4 className="text-white font-semibold mb-4">Resources</h4>
              <ul className="space-y-2 text-sm">
                <li>
                  <a href="/docs" className="hover:text-white">
                    Documentation
                  </a>
                </li>
                <li>
                  <a href="/guides" className="hover:text-white">
                    Guides
                  </a>
                </li>
                <li>
                  <a href="/support" className="hover:text-white">
                    Support
                  </a>
                </li>
              </ul>
            </div>
            <div>
              <h4 className="text-white font-semibold mb-4">Legal</h4>
              <ul className="space-y-2 text-sm">
                <li>
                  <a href="/privacy" className="hover:text-white">
                    Privacy
                  </a>
                </li>
                <li>
                  <a href="/terms" className="hover:text-white">
                    Terms
                  </a>
                </li>
                <li>
                  <a href="/security" className="hover:text-white">
                    Security
                  </a>
                </li>
              </ul>
            </div>
          </div>
          <div className="border-t border-gray-800 pt-8 text-sm text-center">
            <p>© 2025 Defense Builders SDK. Built for defense technology developers.</p>
          </div>
        </div>
      </footer>
    </div>
  );
}
