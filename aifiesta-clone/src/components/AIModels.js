import React from 'react';

const AIModels = () => {
  const models = [
    {
      name: "ChatGPT 5",
      role: "All Rounder Explainer",
      color: "from-green-400 to-emerald-500"
    },
    {
      name: "Claude Sonnet 4",
      role: "Co-Writing Master",
      color: "from-orange-400 to-amber-500"
    },
    {
      name: "Gemini 2.5 Pro",
      role: "Long Context Master",
      color: "from-blue-400 to-indigo-500"
    },
    {
      name: "Perplexity Sonar Pro",
      role: "Live Web Researcher",
      color: "from-cyan-400 to-blue-500"
    },
    {
      name: "DeepSeek",
      role: "Reasoning Specialist",
      color: "from-purple-400 to-pink-500"
    },
    {
      name: "Grok 4",
      role: "Creative Powerhouse",
      color: "from-red-400 to-orange-500"
    }
  ];

  return (
    <section className="py-20 px-4 sm:px-6 lg:px-8">
      <div className="max-w-7xl mx-auto">
        <div className="text-center mb-16">
          <h2 className="text-4xl sm:text-5xl font-black mb-4">
            All Premium AIs. <span className="text-primary">One Platform.</span>
          </h2>
          <p className="text-xl text-gray-400">
            Access the world's most powerful AI models
          </p>
        </div>
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6">
          {models.map((model, index) => (
            <div
              key={index}
              className="relative bg-dark-card border border-gray-800 rounded-xl p-6 hover:border-primary/50 transition-all duration-300 overflow-hidden group"
            >
              <div className={`absolute inset-0 bg-gradient-to-br ${model.color} opacity-0 group-hover:opacity-10 transition-opacity duration-300`}></div>
              <div className="relative z-10">
                <h3 className="text-2xl font-bold mb-2">{model.name}</h3>
                <p className={`text-sm font-semibold bg-gradient-to-r ${model.color} bg-clip-text text-transparent`}>
                  {model.role}
                </p>
              </div>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
};

export default AIModels;
