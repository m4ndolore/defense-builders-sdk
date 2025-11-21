'use client';

import { useState } from 'react';

const categories = [
  { id: 'all', name: 'All SDKs', count: 3 },
  { id: 'mobile', name: 'Mobile Development', count: 1 },
  { id: 'data', name: 'Data Platform', count: 1 },
  { id: 'aerial', name: 'Aerial Systems', count: 1 },
];

interface FilterBarProps {
  onCategoryChange: (category: string) => void;
  activeCategory: string;
}

export default function FilterBar({ onCategoryChange, activeCategory }: FilterBarProps) {
  return (
    <div className="bg-white border-b border-gray-200">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-4">
        <div className="flex items-center gap-2 overflow-x-auto">
          {categories.map((category) => (
            <button
              key={category.id}
              onClick={() => onCategoryChange(category.id)}
              className={`
                px-4 py-2 rounded-lg text-sm font-medium whitespace-nowrap transition-colors
                ${
                  activeCategory === category.id
                    ? 'bg-blue-600 text-white'
                    : 'bg-gray-100 text-gray-700 hover:bg-gray-200'
                }
              `}
            >
              {category.name}
              <span className="ml-2 text-xs opacity-75">({category.count})</span>
            </button>
          ))}
        </div>
      </div>
    </div>
  );
}
