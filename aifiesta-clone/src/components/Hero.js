import React from 'react';

const Hero = () => {
  return (
    <section className="pt-32 pb-20 px-4 sm:px-6 lg:px-8">
      <div className="max-w-5xl mx-auto text-center">
        <h1 className="text-5xl sm:text-6xl lg:text-7xl font-black mb-6 leading-tight">
          <span className="bg-gradient-to-r from-white via-gray-100 to-gray-300 bg-clip-text text-transparent">
            WORLD'S MOST POWERFUL AIS.
          </span>
          <br />
          <span className="bg-gradient-to-r from-primary via-orange-500 to-red-500 bg-clip-text text-transparent">
            ONE Chat.
          </span>
        </h1>
        <p className="text-xl sm:text-2xl text-gray-300 mb-4 font-medium">
          Get smarter & more accurate answers
        </p>
        <p className="text-lg sm:text-xl text-gray-400 mb-8">
          One subscription. All premium AIs. Just <span className="text-primary font-bold">$12/month</span>
        </p>
        <button className="bg-primary hover:bg-orange-600 text-white px-10 py-4 rounded-lg text-lg font-bold transition-all transform hover:scale-105 shadow-lg shadow-primary/50">
          Get Started Now
        </button>
        <p className="mt-6 text-sm text-gray-500">
          Stop juggling tabs and subscriptions
        </p>
      </div>
    </section>
  );
};

export default Hero;
