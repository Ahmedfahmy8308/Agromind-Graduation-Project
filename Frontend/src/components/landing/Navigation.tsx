/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useState, useEffect, useRef } from 'react';
import Link from 'next/link';
import Image from 'next/image';
import { Menu, X } from 'lucide-react';
import { NAV_LINKS } from '@/lib/data/nav-hero-data';
import { smoothScrollTo } from '@/lib/utils';
import { useHeroTheme } from '@/components/providers/HeroThemeContext';

const TRANSITION = 'background 0.8s ease, border-color 0.8s ease, box-shadow 0.8s ease';

/* ── Desktop nav link ─────────────────────────────────────── */
function NavLink({
  href,
  label,
  isActive,
  primaryGrad,
  onClick,
}: {
  href: string;
  label: string;
  isActive: boolean;
  primaryGrad: string;
  onClick: () => void;
}) {
  return (
    <a
      href={href}
      className="transition-colors duration-200 relative whitespace-nowrap"
      style={{
        fontFamily: 'Plus Jakarta Sans,sans-serif',
        fontWeight: 500,
        fontSize: 'clamp(13px,1.3vw,15px)',
        color: isActive ? '#FFFFFF' : '#8FA898',
      }}
      onClick={(e) => {
        e.preventDefault();
        onClick();
      }}
      onMouseEnter={(e) => (e.currentTarget.style.color = '#FFFFFF')}
      onMouseLeave={(e) => {
        if (!isActive) e.currentTarget.style.color = '#8FA898';
      }}
    >
      {label}
      {isActive && (
        <span
          className="absolute -bottom-1 left-0 right-0 h-0.5 rounded-full"
          style={{ background: primaryGrad }}
        />
      )}
    </a>
  );
}

interface NavigationProps {
  /** Set from server via auth cookies — shows Dashboard when true, Sign In when false. */
  isAuthenticated?: boolean;
}

export function Navigation({ isAuthenticated = false }: NavigationProps) {
  const [scrolled, setScrolled] = useState(false);
  const [mobileOpen, setMobileOpen] = useState(false);
  const [activeSection, setActiveSection] = useState('#home');
  const { theme } = useHeroTheme();
  const observerRef = useRef<IntersectionObserver | null>(null);

  useEffect(() => {
    const fn = () => setScrolled(window.scrollY > 20);
    window.addEventListener('scroll', fn, { passive: true });
    return () => window.removeEventListener('scroll', fn);
  }, []);

  useEffect(() => {
    const sections = NAV_LINKS.map((l) => document.getElementById(l.href.replace('#', ''))).filter(
      Boolean,
    ) as HTMLElement[];
    observerRef.current?.disconnect();
    observerRef.current = new IntersectionObserver(
      (entries) => {
        const visible = entries.filter((e) => e.isIntersecting);
        if (visible.length > 0) {
          const top = visible.reduce((a, b) =>
            a.boundingClientRect.top < b.boundingClientRect.top ? a : b,
          );
          setActiveSection(`#${top.target.id}`);
        }
      },
      { rootMargin: '-20% 0px -60% 0px', threshold: 0 },
    );
    sections.forEach((s) => observerRef.current!.observe(s));
    return () => observerRef.current?.disconnect();
  }, []);

  return (
    <div className="fixed top-0 left-0 right-0 z-50 px-4 md:px-8 lg:px-24 xl:px-40 2xl:px-64 pt-4">
      <nav
        aria-label="Main navigation"
        className="transition-all duration-300"
        style={{
          background: scrolled ? theme.navScrolledBg : theme.navDefaultBg,
          backdropFilter: 'blur(16px)',
          border: `1px solid ${theme.navBorder}`,
          borderRadius: 30,
          transition: TRANSITION,
        }}
      >
        <div className="max-w-7xl mx-auto px-5 md:px-8 flex items-center justify-between h-14 md:h-16">
          <Link href="/" className="inline-block origin-left">
            <Image src="/logo.svg" alt="AgroMind" width={140} height={36} />
          </Link>

          {/* Desktop nav links */}
          <div className="hidden lg:flex items-center gap-4 xl:gap-8">
            {NAV_LINKS.map((link) => (
              <NavLink
                key={link.label}
                href={link.href}
                label={link.label}
                isActive={activeSection === link.href}
                primaryGrad={theme.primaryGrad}
                onClick={() => smoothScrollTo(link.href)}
              />
            ))}
          </div>

          {/* Desktop CTA — guests: Sign In + Register; signed-in: Explore + Dashboard */}
          <div className="hidden lg:flex items-center gap-2 xl:gap-3">
            {isAuthenticated ? (
              <>
                <Link
                  href="/onboarding"
                  className="px-3 xl:px-5 py-2 rounded-full whitespace-nowrap"
                  style={{
                    fontFamily: 'Plus Jakarta Sans,sans-serif',
                    fontWeight: 500,
                    fontSize: 'clamp(12px,1.2vw,14px)',
                    color: '#8FA898',
                    transition: TRANSITION,
                  }}
                  onMouseEnter={(e) =>
                    ((e.currentTarget as HTMLAnchorElement).style.color = '#FFFFFF')
                  }
                  onMouseLeave={(e) =>
                    ((e.currentTarget as HTMLAnchorElement).style.color = '#8FA898')
                  }
                >
                  Explore modules
                </Link>
                <Link
                  href="/dashboard"
                  className="px-4 xl:px-6 py-2.5 rounded-full text-white whitespace-nowrap"
                  style={{
                    fontFamily: 'Plus Jakarta Sans,sans-serif',
                    fontWeight: 500,
                    fontSize: 'clamp(12px,1.2vw,15px)',
                    background: theme.primaryGrad,
                    boxShadow: `0 2px 16px ${theme.primaryShadow}`,
                    transition: TRANSITION,
                  }}
                >
                  Dashboard
                </Link>
              </>
            ) : (
              <>
                <Link
                  href="/login"
                  className="px-3 xl:px-5 py-2 rounded-full whitespace-nowrap"
                  style={{
                    fontFamily: 'Plus Jakarta Sans,sans-serif',
                    fontWeight: 500,
                    fontSize: 'clamp(12px,1.2vw,14px)',
                    color: '#8FA898',
                    transition: TRANSITION,
                  }}
                  onMouseEnter={(e) =>
                    ((e.currentTarget as HTMLAnchorElement).style.color = '#FFFFFF')
                  }
                  onMouseLeave={(e) =>
                    ((e.currentTarget as HTMLAnchorElement).style.color = '#8FA898')
                  }
                >
                  Sign In
                </Link>
                <Link
                  href="/register"
                  className="px-4 xl:px-6 py-2.5 rounded-full text-white whitespace-nowrap"
                  style={{
                    fontFamily: 'Plus Jakarta Sans,sans-serif',
                    fontWeight: 500,
                    fontSize: 'clamp(12px,1.2vw,15px)',
                    background: theme.primaryGrad,
                    boxShadow: `0 2px 16px ${theme.primaryShadow}`,
                    transition: TRANSITION,
                  }}
                >
                  Get Started
                </Link>
              </>
            )}
          </div>

          {/* Mobile hamburger */}
          <button
            id="nav-mobile-toggle"
            type="button"
            className="lg:hidden text-white p-2"
            onClick={() => setMobileOpen(!mobileOpen)}
            aria-label="Toggle mobile menu"
            aria-expanded={mobileOpen}
            aria-controls="nav-mobile-menu"
          >
            <span
              style={{
                display: 'block',
                transition: 'transform 0.35s cubic-bezier(0.4,0,0.2,1)',
                transform: mobileOpen ? 'rotate(90deg) scale(1.1)' : 'rotate(0deg) scale(1)',
              }}
            >
              {mobileOpen ? <X size={24} /> : <Menu size={24} />}
            </span>
          </button>
        </div>

        {/* Mobile menu */}
        <div
          id="nav-mobile-menu"
          role="navigation"
          aria-label="Mobile navigation"
          className="lg:hidden overflow-hidden"
          style={{
            maxHeight: mobileOpen ? '500px' : '0px',
            opacity: mobileOpen ? 1 : 0,
            transition: mobileOpen
              ? 'max-height 0.55s cubic-bezier(0.4,0,0.2,1), opacity 0.35s ease'
              : 'max-height 0.45s cubic-bezier(0.4,0,0.2,1), opacity 0.25s ease',
          }}
        >
          <div
            className="border-t flex flex-col px-5 py-4 gap-1"
            style={{
              borderColor: theme.navBorder,
              borderBottomLeftRadius: 24,
              borderBottomRightRadius: 24,
            }}
          >
            {NAV_LINKS.map((link, i) => {
              const isActive = activeSection === link.href;
              return (
                <a
                  key={link.label}
                  href={link.href}
                  className="py-2.5 px-2 rounded-xl"
                  style={{
                    fontFamily: 'Plus Jakarta Sans,sans-serif',
                    fontWeight: 500,
                    color: isActive ? '#FFFFFF' : '#8FA898',
                    background: isActive ? 'rgba(110,200,74,0.08)' : 'transparent',
                    transform: mobileOpen ? 'translateY(0)' : 'translateY(-10px)',
                    opacity: mobileOpen ? 1 : 0,
                    transition: `transform 0.4s cubic-bezier(0.4,0,0.2,1) ${
                      0.08 + i * 0.06
                    }s, opacity 0.35s ease ${0.08 + i * 0.06}s`,
                  }}
                  onClick={(e) => {
                    e.preventDefault();
                    smoothScrollTo(link.href);
                    setMobileOpen(false);
                  }}
                  onMouseEnter={(e) => (e.currentTarget.style.color = '#FFFFFF')}
                  onMouseLeave={(e) => {
                    if (!isActive) e.currentTarget.style.color = '#8FA898';
                  }}
                >
                  {link.label}
                </a>
              );
            })}
            <div
              className="flex gap-2 mt-3 pb-1"
              style={{
                transform: mobileOpen ? 'translateY(0)' : 'translateY(-10px)',
                opacity: mobileOpen ? 1 : 0,
                transition: `transform 0.4s cubic-bezier(0.4,0,0.2,1) ${
                  0.08 + NAV_LINKS.length * 0.06
                }s, opacity 0.35s ease ${0.08 + NAV_LINKS.length * 0.06}s`,
              }}
            >
              {isAuthenticated ? (
                <>
                  <Link
                    href="/onboarding"
                    className="flex-1 px-4 py-3 rounded-full text-center"
                    onClick={() => setMobileOpen(false)}
                    style={{
                      fontFamily: 'Plus Jakarta Sans,sans-serif',
                      fontWeight: 500,
                      color: '#8FA898',
                      border: `1px solid ${theme.navBorder}`,
                      transition: TRANSITION,
                    }}
                  >
                    Explore modules
                  </Link>
                  <Link
                    href="/dashboard"
                    className="flex-1 px-4 py-3 rounded-full text-white text-center"
                    onClick={() => setMobileOpen(false)}
                    style={{
                      background: theme.primaryGrad,
                      fontFamily: 'Plus Jakarta Sans,sans-serif',
                      fontWeight: 500,
                      transition: TRANSITION,
                    }}
                  >
                    Dashboard
                  </Link>
                </>
              ) : (
                <>
                  <Link
                    href="/login"
                    className="flex-1 px-4 py-3 rounded-full text-center"
                    onClick={() => setMobileOpen(false)}
                    style={{
                      fontFamily: 'Plus Jakarta Sans,sans-serif',
                      fontWeight: 500,
                      color: '#8FA898',
                      border: `1px solid ${theme.navBorder}`,
                      transition: TRANSITION,
                    }}
                  >
                    Sign In
                  </Link>
                  <Link
                    href="/register"
                    className="flex-1 px-4 py-3 rounded-full text-white text-center"
                    onClick={() => setMobileOpen(false)}
                    style={{
                      background: theme.primaryGrad,
                      fontFamily: 'Plus Jakarta Sans,sans-serif',
                      fontWeight: 500,
                      transition: TRANSITION,
                    }}
                  >
                    Get Started
                  </Link>
                </>
              )}
            </div>
          </div>
        </div>
      </nav>
    </div>
  );
}
