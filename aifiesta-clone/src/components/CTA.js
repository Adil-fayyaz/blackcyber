import React from 'react';

const CTA = () => {
  return (
    <section className="py-20 px-4 sm:px-6 lg:px-8 bg-gradient-to-b from-dark-bg to-dark-card">
      <div className="max-w-4xl mx-auto text-center">
        <h2 className="text-4xl sm:text-5xl font-black mb-6">
          Ready to Experience the <span className="text-primary">Future of AI?</span>
        </h2>
        <p className="text-xl text-gray-400 mb-8">
          Join thousands of users who are getting smarter answers with AI Fiesta
        </p>
        <button className="bg-primary hover:bg-orange-600 text-white px-12 py-5 rounded-lg text-xl font-bold transition-all transform hover:scale-105 shadow-lg shadow-primary/50">
          Get Started Now
        </button>
        <p className="mt-6 text-gray-500">
          No credit card required • Cancel anytime • 3 million tokens/month
        </p>
      </div>
    </section>
  );
};

export default CTA;
