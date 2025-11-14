import React from 'react';

const Footer = () => {
  return (
    <footer className="bg-dark-card border-t border-gray-800 py-12 px-4 sm:px-6 lg:px-8">
      <div className="max-w-7xl mx-auto">
        <div className="grid grid-cols-1 md:grid-cols-3 gap-8 mb-8">
          <div>
            <div className="text-2xl font-bold mb-4 flex items-center">
              🔥 AI Fiesta
            </div>
            <p className="text-gray-400 mb-4">
              World's most powerful AIs in one chat. Save 90% on AI subscriptions.
            </p>
            <div className="flex space-x-4">
              <a href="mailto:support@aifiesta.ai" className="text-gray-400 hover:text-primary transition-colors">
                support@aifiesta.ai
              </a>
            </div>
          </div>
          <div>
            <h3 className="font-bold mb-4">Product</h3>
            <ul className="space-y-2 text-gray-400">
              <li>
                <a href="#features" className="hover:text-primary transition-colors">
                  Features
                </a>
              </li>
              <li>
                <a href="#pricing" className="hover:text-primary transition-colors">
                  Pricing
                </a>
              </li>
              <li>
                <a href="#faq" className="hover:text-primary transition-colors">
                  FAQs
                </a>
              </li>
              <li>
                <a href="https://community.aifiesta.ai" className="hover:text-primary transition-colors">
                  Community
                </a>
              </li>
            </ul>
          </div>
          <div>
            <h3 className="font-bold mb-4">Legal</h3>
            <ul className="space-y-2 text-gray-400">
              <li>
                <a href="/privacy" className="hover:text-primary transition-colors">
                  Privacy Policy
                </a>
              </li>
              <li>
                <a href="/terms" className="hover:text-primary transition-colors">
                  Terms & Conditions
                </a>
              </li>
            </ul>
          </div>
        </div>
        <div className="border-t border-gray-800 pt-8 text-center text-gray-500">
          <p>&copy; 2025 AI Fiesta. All rights reserved. Y Combinator Alumni.</p>
        </div>
      </div>
    </footer>
  );
};

export default Footer;
