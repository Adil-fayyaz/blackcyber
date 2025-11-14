import React from 'react';

const Header = () => {
  return (
    <header className="fixed top-0 left-0 right-0 z-50 bg-dark-bg/95 backdrop-blur-sm border-b border-gray-800">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="flex justify-between items-center h-16">
          <div className="flex items-center space-x-8">
            <a href="/" className="text-2xl font-bold text-white flex items-center">
              🔥 AI Fiesta
            </a>
            <nav className="hidden md:flex space-x-6">
              <a href="#features" className="text-gray-300 hover:text-white transition-colors">
                Features
              </a>
              <a href="#pricing" className="text-gray-300 hover:text-white transition-colors">
                Pricing
              </a>
              <a href="#faq" className="text-gray-300 hover:text-white transition-colors">
                FAQs
              </a>
            </nav>
          </div>
          <div className="flex items-center space-x-4">
            <span className="hidden sm:inline-block text-xs bg-gradient-to-r from-orange-500 to-red-500 text-white px-3 py-1 rounded-full font-semibold">
              Y Combinator Alumni
            </span>
            <button className="bg-primary hover:bg-orange-600 text-white px-6 py-2 rounded-lg font-semibold transition-colors">
              Login
            </button>
          </div>
        </div>
      </div>
    </header>
  );
};

export default Header;
