import React from 'react';
import Header from './components/Header';
import Hero from './components/Hero';
import Features from './components/Features';
import AIModels from './components/AIModels';
import Pricing from './components/Pricing';
import CTA from './components/CTA';
import FAQ from './components/FAQ';
import Footer from './components/Footer';

function App() {
  return (
    <div className="min-h-screen bg-dark-bg text-white">
      <Header />
      <Hero />
      <Features />
      <AIModels />
      <Pricing />
      <CTA />
      <FAQ />
      <Footer />
    </div>
  );
}

export default App;
