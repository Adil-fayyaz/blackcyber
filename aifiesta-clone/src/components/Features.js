import React from 'react';

const Features = () => {
  const features = [
    {
      title: "Compare All Premium AIs",
      description: "See responses from ChatGPT, Claude, Gemini, Perplexity, DeepSeek, and Grok side-by-side. Find the best answer instantly.",
      icon: "⚖️",
      gradient: "from-blue-500 to-cyan-500"
    },
    {
      title: "Super Fiesta",
      description: "Let AI automatically choose the best model for your task. Switch between models without losing context or starting over.",
      icon: "⚡",
      gradient: "from-purple-500 to-pink-500"
    },
    {
      title: "Prompt Boost",
      description: "Transform your simple prompts into expert-level instructions. Get better results without being a prompt engineering expert.",
      icon: "🚀",
      gradient: "from-orange-500 to-red-500"
    },
    {
      title: "Image Generation & Audio Transcription",
      description: "Create stunning images and transcribe audio files. All your creative tools in one place.",
      icon: "🎨",
      gradient: "from-green-500 to-emerald-500"
    },
    {
      title: "Avatars",
      description: "Build your personalized expert team. Create custom AI personas for different tasks and workflows.",
      icon: "👥",
      gradient: "from-yellow-500 to-orange-500"
    },
    {
      title: "Custom Projects",
      description: "Set system instructions for consistent outputs. Perfect for recurring tasks and specific use cases.",
      icon: "📁",
      gradient: "from-indigo-500 to-purple-500"
    }
  ];

  return (
    <section id="features" className="py-20 px-4 sm:px-6 lg:px-8 bg-gradient-to-b from-dark-bg to-dark-card">
      <div className="max-w-7xl mx-auto">
        <div className="text-center mb-16">
          <h2 className="text-4xl sm:text-5xl font-black mb-4">
            Six Perspectives. <span className="text-primary">One Window.</span>
          </h2>
          <p className="text-xl text-gray-400">
            Everything you need to get the most accurate AI answers
          </p>
        </div>
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
          {features.map((feature, index) => (
            <div
              key={index}
              className="bg-dark-card border border-gray-800 rounded-2xl p-8 hover:border-primary/50 transition-all duration-300 hover:transform hover:scale-105 group"
            >
              <div className={`text-5xl mb-4 bg-gradient-to-r ${feature.gradient} bg-clip-text text-transparent`}>
                {feature.icon}
              </div>
              <h3 className="text-2xl font-bold mb-3 group-hover:text-primary transition-colors">
                {feature.title}
              </h3>
              <p className="text-gray-400 leading-relaxed">
                {feature.description}
              </p>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
};

export default Features;
