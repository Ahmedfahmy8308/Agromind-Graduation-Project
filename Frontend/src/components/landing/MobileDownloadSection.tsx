/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useRef, useEffect, useState } from 'react';
import { Download, Apple, Smartphone, Activity, WifiOff, BellRing } from 'lucide-react';

interface DownloadPlatform {
  name: string;
  version: string;
  icon: React.ReactNode;
  color: string;
  downloadUrl: string;
  description: string;
}

const DOWNLOAD_PLATFORMS: DownloadPlatform[] = [
  {
    name: 'iOS App',
    version: '2.1.0',
    icon: <Apple size={32} />,
    color: '#6EC84A',
    downloadUrl: 'https://agromind.ufuq-tech.com/mobile/releases/',
    description: 'Available on App Store',
  },
  {
    name: 'Android App',
    version: '2.1.0',
    icon: <Smartphone size={32} />,
    color: '#6EC84A',
    downloadUrl: 'https://agromind.ufuq-tech.com/mobile/releases/',
    description: 'Available on Google Play',
  },
];

function DownloadCard({
  platform,
  index,
  visible,
}: {
  platform: DownloadPlatform;
  index: number;
  visible: boolean;
}) {
  return (
    <a
      href={platform.downloadUrl}
      target="_blank"
      rel="noopener noreferrer"
      className="group relative overflow-hidden rounded-2xl transition-all duration-300 hover:-translate-y-2 hover:shadow-2xl cursor-pointer"
      style={{
        opacity: visible ? 1 : 0,
        transform: visible ? 'translateY(0)' : 'translateY(48px)',
        transitionDelay: `${index * 150}ms`,
        border: `1.5px solid rgba(110, 200, 74, 0.2)`,
        background: 'linear-gradient(145deg, rgba(58,140,47,0.1) 0%, rgba(110,200,74,0.05) 100%)',
        backdropFilter: 'blur(10px)',
      }}
    >
      {/* Animated gradient background */}
      <div
        className="absolute inset-0 opacity-0 group-hover:opacity-100 transition-opacity duration-500"
        style={{
          background:
            'linear-gradient(145deg, rgba(110,200,74,0.15) 0%, rgba(110,200,74,0.05) 100%)',
        }}
      />

      {/* Glow effect on hover */}
      <div
        className="absolute -inset-1 opacity-0 group-hover:opacity-100 blur-xl transition-opacity duration-500 -z-10"
        style={{
          background: `radial-gradient(circle, ${platform.color}30 0%, transparent 60%)`,
        }}
      />

      <div className="relative p-6 flex flex-col">
        {/* Header */}
        <div className="flex items-start justify-between mb-4">
          <div
            className="w-14 h-14 rounded-lg flex items-center justify-center group-hover:scale-110 transition-transform duration-300"
            style={{
              background: `${platform.color}15`,
              border: `1.5px solid ${platform.color}30`,
              color: platform.color,
            }}
          >
            {platform.icon}
          </div>
          <span
            className="px-2.5 py-1 rounded-full"
            style={{
              fontFamily: 'JetBrains Mono, monospace',
              fontWeight: 500,
              fontSize: '11px',
              color: '#E8F0E9',
              background: `${platform.color}20`,
              border: `1px solid ${platform.color}30`,
            }}
          >
            v{platform.version}
          </span>
        </div>

        <div>
          <h3
            style={{
              fontFamily: 'Plus Jakarta Sans, sans-serif',
              fontWeight: 600,
              fontSize: '20px',
              color: '#FFFFFF',
              marginBottom: '4px',
            }}
          >
            {platform.name}
          </h3>

          <p
            style={{
              fontFamily: 'Plus Jakarta Sans, sans-serif',
              fontWeight: 400,
              fontSize: '14px',
              color: '#8FA898',
              lineHeight: 1.5,
              marginBottom: '16px',
            }}
          >
            {platform.description}
          </p>
        </div>

        {/* Download Button */}
        <div
          className="mt-auto flex items-center justify-center gap-2 px-4 py-2.5 rounded-lg transition-all duration-300 group-hover:bg-opacity-100"
          style={{
            background: `${platform.color}20`,
            border: `1.5px solid ${platform.color}40`,
          }}
        >
          <Download size={16} style={{ color: platform.color }} />
          <span
            style={{
              fontFamily: 'Plus Jakarta Sans, sans-serif',
              fontWeight: 600,
              fontSize: '14px',
              color: platform.color,
            }}
          >
            Download Now
          </span>
        </div>
      </div>
    </a>
  );
}

export function MobileDownloadSection() {
  const ref = useRef<HTMLDivElement>(null);
  const [visible, setVisible] = useState(false);

  useEffect(() => {
    const el = ref.current;
    if (!el) return;
    const obs = new IntersectionObserver(
      ([entry]) => {
        if (entry.isIntersecting) {
          setVisible(true);
          obs.disconnect();
        }
      },
      { threshold: 0.2 },
    );
    obs.observe(el);
    return () => obs.disconnect();
  }, []);

  return (
    <section
      id="downloads"
      ref={ref}
      className="relative py-24 overflow-hidden"
      style={{
        background: 'linear-gradient(180deg, #0A1F12 0%, #0D2B1A 100%)',
      }}
    >
      {/* Decorative elements */}
      <div
        className="absolute -top-24 -left-24 w-96 h-96 rounded-full pointer-events-none opacity-10"
        style={{
          background: 'radial-gradient(circle, #6EC84A 0%, transparent 70%)',
          filter: 'blur(100px)',
        }}
      />
      <div
        className="absolute -bottom-24 -right-24 w-80 h-80 rounded-full pointer-events-none opacity-15"
        style={{
          background: 'radial-gradient(circle, #3A8C2F 0%, transparent 70%)',
          filter: 'blur(100px)',
        }}
      />

      <div className="relative max-w-5xl mx-auto px-5 md:px-10">
        {/* Header */}
        <div className="text-center mb-16">
          <p
            className="mb-3"
            style={{
              fontFamily: 'Plus Jakarta Sans, sans-serif',
              fontWeight: 500,
              fontSize: '13px',
              color: '#6EC84A',
              letterSpacing: '0.1em',
              textTransform: 'uppercase',
              opacity: visible ? 1 : 0,
              transform: visible ? 'translateY(0)' : 'translateY(20px)',
              transition: 'opacity 0.6s ease, transform 0.6s ease',
            }}
          >
            Get Started Anywhere
          </p>

          <h2
            style={{
              fontFamily: 'Plus Jakarta Sans, sans-serif',
              fontWeight: 700,
              fontSize: 'clamp(32px, 5vw, 52px)',
              color: '#FFFFFF',
              lineHeight: 1.12,
              marginBottom: '16px',
              opacity: visible ? 1 : 0,
              transform: visible ? 'translateY(0)' : 'translateY(20px)',
              transition: 'opacity 0.6s ease 0.1s, transform 0.6s ease 0.1s',
            }}
          >
            Download AgroMind Mobile
          </h2>

          <p
            style={{
              fontFamily: 'Plus Jakarta Sans, sans-serif',
              fontWeight: 400,
              fontSize: '18px',
              color: '#8FA898',
              lineHeight: 1.6,
              maxWidth: '600px',
              marginLeft: 'auto',
              marginRight: 'auto',
              opacity: visible ? 1 : 0,
              transform: visible ? 'translateY(0)' : 'translateY(20px)',
              transition: 'opacity 0.6s ease 0.2s, transform 0.6s ease 0.2s',
            }}
          >
            Stay connected to your farm anytime, anywhere. Monitor, analyze, and make decisions on
            the go with our mobile application.
          </p>
        </div>

        {/* Download Cards Grid */}
        <div className="grid grid-cols-1 sm:grid-cols-2 gap-6 md:gap-8 max-w-4xl mx-auto mb-12">
          {DOWNLOAD_PLATFORMS.map((platform, index) => (
            <DownloadCard key={platform.name} platform={platform} index={index} visible={visible} />
          ))}
        </div>

        {/* Feature Highlights */}
        <div className="grid grid-cols-1 md:grid-cols-3 gap-8 max-w-4xl mx-auto mt-20 pt-16 border-t border-solid border-[rgba(110,200,74,0.2)]">
          {[
            {
              label: 'Real-time Monitoring',
              icon: <Activity size={24} />,
              description: 'Keep track of your farm status live from anywhere.',
            },
            {
              label: 'Offline Access',
              icon: <WifiOff size={24} />,
              description: 'Access critical data even without an internet connection.',
            },
            {
              label: 'Push Notifications',
              icon: <BellRing size={24} />,
              description: 'Get instant alerts for important events and anomalies.',
            },
          ].map((feature, i) => (
            <div
              key={feature.label}
              className="text-center p-6 rounded-lg"
              style={{
                opacity: visible ? 1 : 0,
                transform: visible ? 'translateY(0)' : 'translateY(32px)',
                transition: `opacity 0.6s ease ${400 + i * 120}ms, transform 0.6s ease ${
                  400 + i * 120
                }ms`,
                background: 'rgba(110, 200, 74, 0.05)',
              }}
            >
              <div
                className="w-12 h-12 rounded-full flex items-center justify-center mx-auto mb-4"
                style={{ background: 'rgba(110, 200, 74, 0.1)', color: '#6EC84A' }}
              >
                {feature.icon}
              </div>
              <h4
                style={{
                  fontFamily: 'Plus Jakarta Sans, sans-serif',
                  fontWeight: 600,
                  fontSize: '17px',
                  color: '#FFFFFF',
                  marginBottom: '8px',
                }}
              >
                {feature.label}
              </h4>
              <p
                style={{
                  fontFamily: 'Plus Jakarta Sans, sans-serif',
                  fontWeight: 400,
                  fontSize: '14px',
                  color: '#8FA898',
                  lineHeight: 1.6,
                }}
              >
                {feature.description}
              </p>
            </div>
          ))}
        </div>

        {/* Bottom CTA Text */}
        <div
          className="text-center mt-20"
          style={{
            opacity: visible ? 1 : 0,
            transform: visible ? 'translateY(0)' : 'translateY(32px)',
            transition: 'opacity 0.6s ease 0.8s, transform 0.6s ease 0.8s',
          }}
        >
          <p
            style={{
              fontFamily: 'Plus Jakarta Sans, sans-serif',
              fontWeight: 400,
              fontSize: '15px',
              color: '#8FA898',
            }}
          >
            Explore all features and updates on the{' '}
            <a
              href="https://agromind.ufuq-tech.com/mobile/releases/"
              target="_blank"
              rel="noopener noreferrer"
              style={{
                color: '#6EC84A',
                fontWeight: 600,
                textDecoration: 'none',
                borderBottom: '1px solid rgba(110, 200, 74, 0.4)',
                transition: 'all 0.2s ease',
              }}
              className="hover:opacity-80 hover:border-b-2"
            >
              official releases page
            </a>
            .
          </p>
        </div>
      </div>
    </section>
  );
}
