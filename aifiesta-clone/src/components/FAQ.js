import React, { useState } from 'react';

const FAQ = () => {
  const [openIndex, setOpenIndex] = useState(null);

  const faqs = [
    {
      question: "How does AI Fiesta work?",
      answer: "AI Fiesta provides a unified interface to access multiple premium AI models including ChatGPT, Claude, Gemini, Perplexity, DeepSeek, and Grok. You can compare responses side-by-side, switch between models without losing context, and use advanced features like prompt enhancement and custom avatars."
    },
    {
      question: "What's included in the subscription?",
      answer: "Your subscription includes access to all 6 premium AI models, 3 million tokens per month, side-by-side comparison, image generation, audio transcription, custom avatars, project mode, and all future model upgrades at no extra cost."
    },
    {
      question: "Can I use AI Fiesta on mobile?",
      answer: "Yes! AI Fiesta is available on both Android and iOS. You can access the platform through our mobile apps or via your mobile browser at chat.aifiesta.ai."
    },
    {
      question: "What happens if I run out of tokens?",
      answer: "You'll receive warnings when you're approaching your token limit. If you exceed your monthly allocation, you can upgrade your plan or wait until the next billing cycle when your tokens reset."
    },
    {
      question: "Can I cancel anytime?",
      answer: "Yes, you can cancel your subscription at any time from your account settings. You'll continue to have access until the end of your current billing period."
    },
    {
      question: "How is this different from using individual AI subscriptions?",
      answer: "AI Fiesta saves you money (90% compared to individual subscriptions), eliminates tab-switching, allows side-by-side comparisons, maintains context when switching models, and provides unique features like Super Fiesta and Prompt Boost that aren't available elsewhere."
    }
  ];

  const toggleFAQ = (index) => {
    setOpenIndex(openIndex === index ? null : index);
  };

  return (
    <section id="faq" className="py-20 px-4 sm:px-6 lg:px-8">
      <div className="max-w-4xl mx-auto">
        <div className="text-center mb-16">
          <h2 className="text-4xl sm:text-5xl font-black mb-4">
            Frequently Asked <span className="text-primary">Questions</span>
          </h2>
          <p className="text-xl text-gray-400">
            Everything you need to know about AI Fiesta
          </p>
        </div>
        <div className="space-y-4">
          {faqs.map((faq, index) => (
            <div
              key={index}
              className="bg-dark-card border border-gray-800 rounded-xl overflow-hidden hover:border-primary/50 transition-colors"
            >
              <button
                onClick={() => toggleFAQ(index)}
                className="w-full text-left p-6 flex justify-between items-center"
              >
                <span className="text-lg font-semibold pr-8">{faq.question}</span>
                <span className={`text-2xl text-primary transition-transform duration-300 ${openIndex === index ? 'rotate-45' : ''}`}>
                  +
                </span>
              </button>
              <div
                className={`overflow-hidden transition-all duration-300 ${
                  openIndex === index ? 'max-h-96' : 'max-h-0'
                }`}
              >
                <div className="px-6 pb-6 text-gray-400 leading-relaxed">
                  {faq.answer}
                </div>
              </div>
            </div>
          ))}
        </div>
      </div>
    </section>
  );
};

export default FAQ;
