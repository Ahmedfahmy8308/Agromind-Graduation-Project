/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import type { NextConfig } from 'next';

const nextConfig: NextConfig = {
  // React Compiler adds heavy per-file analysis — only enable in production builds
  reactCompiler: process.env.NODE_ENV === 'production',
  // Remove X-Powered-By header
  poweredByHeader: false,
  // Enable Brotli/gzip compression
  compress: true,
  experimental: {
    // Tell Turbopack which large packages to tree-shake at the import level
    optimizePackageImports: ['framer-motion', 'lucide-react', 'radix-ui'],
  },
  images: {
    // Prefer AVIF then WebP for smaller payloads
    formats: ['image/avif', 'image/webp'],
    // Cache optimised images for 1 year
    minimumCacheTTL: 31_536_000,
    // Limit breakpoints to realistic device widths — fewer cache entries means
    // higher cache-hit probability on first visit, lower LCP on cold cache.
    deviceSizes: [640, 828, 1080, 1200, 1920],
    imageSizes: [16, 32, 48, 64, 96, 128, 256, 384],
  },
};

export default nextConfig;
