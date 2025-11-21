import Link from 'next/link';

interface SDKCardProps {
  id: string;
  name: string;
  description: string;
  category: string;
  version: string;
  tags: string[];
  icon: string;
  color: string;
}

export default function SDKCard({ id, name, description, category, version, tags, icon, color }: SDKCardProps) {
  return (
    <Link href={`/sdk/${id}`}>
      <div className="group bg-white border border-gray-200 rounded-lg p-6 hover:border-gray-400 hover:shadow-lg transition-all duration-200 cursor-pointer h-full flex flex-col">
        {/* Header */}
        <div className="flex items-start justify-between mb-4">
          <div className="flex items-center gap-3">
            <div className={`w-12 h-12 ${color} rounded-lg flex items-center justify-center text-2xl flex-shrink-0`}>
              {icon}
            </div>
            <div>
              <h3 className="font-semibold text-lg text-gray-900 group-hover:text-gray-700">
                {name}
              </h3>
              <p className="text-sm text-gray-500">{category}</p>
            </div>
          </div>
          <span className="text-xs bg-gray-100 text-gray-600 px-2 py-1 rounded-full font-medium">
            v{version}
          </span>
        </div>

        {/* Description */}
        <p className="text-gray-600 text-sm mb-4 flex-grow line-clamp-2">
          {description}
        </p>

        {/* Tags */}
        <div className="flex flex-wrap gap-2 mt-auto">
          {tags.map((tag) => (
            <span
              key={tag}
              className="text-xs bg-gray-50 text-gray-600 px-2 py-1 rounded border border-gray-200"
            >
              {tag}
            </span>
          ))}
        </div>

        {/* Launch CTA */}
        <div className="mt-4 pt-4 border-t border-gray-100">
          <button className="text-sm font-medium text-blue-600 hover:text-blue-700 group-hover:underline">
            Launch Environment →
          </button>
        </div>
      </div>
    </Link>
  );
}
