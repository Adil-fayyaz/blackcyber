import React from 'react';

const Pricing = () => {
  return (
    <section id="pricing" className="py-20 px-4 sm:px-6 lg:px-8 bg-gradient-to-b from-dark-card to-dark-bg">
      <div className="max-w-6xl mx-auto">
        <div className="text-center mb-16">
          <h2 className="text-4xl sm:text-5xl font-black mb-4">
            Save <span className="text-primary">90%</span> on AI Subscriptions
          </h2>
          <p className="text-xl text-gray-400">
            Why pay for multiple subscriptions when you can have them all?
          </p>
        </div>

        <div className="bg-dark-card border border-gray-800 rounded-2xl p-8 mb-12">
          <div className="grid grid-cols-1 md:grid-cols-2 gap-8 items-center">
            <div>
              <h3 className="text-2xl font-bold mb-4 text-gray-400">Individual Subscriptions</h3>
              <div className="space-y-3 text-gray-400">
                <div className="flex justify-between">
                  <span>ChatGPT Plus</span>
                  <span className="font-semibold">$20/mo</span>
                </div>
                <div className="flex justify-between">
                  <span>Claude Pro</span>
                  <span className="font-semibold">$20/mo</span>
                </div>
                <div className="flex justify-between">
                  <span>Gemini Advanced</span>
                  <span className="font-semibold">$20/mo</span>
                </div>
                <div className="flex justify-between">
                  <span>Perplexity Pro</span>
                  <span className="font-semibold">$20/mo</span>
                </div>
                <div className="flex justify-between">
                  <span>DeepSeek</span>
                  <span className="font-semibold">$20/mo</span>
                </div>
                <div className="flex justify-between">
                  <span>Grok Premium</span>
                  <span className="font-semibold">$16/mo</span>
                </div>
                <div className="border-t border-gray-700 pt-3 mt-3 flex justify-between text-xl font-bold">
                  <span>Total</span>
                  <span className="line-through text-red-500">$116/mo</span>
                </div>
              </div>
            </div>
            <div className="bg-gradient-to-br from-primary/20 to-orange-600/20 border-2 border-primary rounded-xl p-8">
              <div className="text-center">
                <div className="inline-block bg-primary text-white text-sm font-bold px-4 py-1 rounded-full mb-4">
                  LIMITED TIME: SAVE 90%
                </div>
                <h3 className="text-3xl font-black mb-2">AI Fiesta</h3>
                <div className="text-6xl font-black text-primary mb-4">$12</div>
                <p className="text-gray-300 mb-6">per month</p>
                <ul className="text-left space-y-2 mb-6 text-gray-300">
                  <li className="flex items-start">
                    <span className="text-primary mr-2">✓</span>
                    <span>All 6 premium AI models</span>
                  </li>
                  <li className="flex items-start">
                    <span className="text-primary mr-2">✓</span>
                    <span>3 million tokens/month</span>
                  </li>
                  <li className="flex items-start">
                    <span className="text-primary mr-2">✓</span>
                    <span>Side-by-side comparison</span>
                  </li>
                  <li className="flex items-start">
                    <span className="text-primary mr-2">✓</span>
                    <span>Image generation & transcription</span>
                  </li>
                  <li className="flex items-start">
                    <span className="text-primary mr-2">✓</span>
                    <span>Custom avatars & projects</span>
                  </li>
                </ul>
                <button className="w-full bg-primary hover:bg-orange-600 text-white px-8 py-4 rounded-lg text-lg font-bold transition-all transform hover:scale-105">
                  Subscribe Monthly
                </button>
              </div>
            </div>
          </div>
        </div>

        <div className="text-center">
          <div className="inline-block bg-dark-card border border-primary/30 rounded-xl p-6">
            <h4 className="text-xl font-bold mb-2">Yearly Plan</h4>
            <p className="text-gray-400 mb-4">Get even more value with annual billing</p>
            <div className="flex flex-wrap justify-center gap-4 text-sm text-gray-400 mb-4">
              <span className="flex items-center">
                <span className="text-primary mr-1">✓</span> Quarterly webinars
              </span>
              <span className="flex items-center">
                <span className="text-primary mr-1">✓</span> PromptBook access
              </span>
              <span className="flex items-center">
                <span className="text-primary mr-1">✓</span> Community access
              </span>
            </div>
            <button className="bg-gradient-to-r from-primary to-orange-600 hover:from-orange-600 hover:to-red-600 text-white px-8 py-3 rounded-lg font-bold transition-all">
              Subscribe Yearly
            </button>
          </div>
        </div>
      </div>
    </section>
  );
};

export default Pricing;
